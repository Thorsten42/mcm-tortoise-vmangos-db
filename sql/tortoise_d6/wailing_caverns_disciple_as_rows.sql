-- Wailing Caverns (map 43), the Disciple of Naralex escort and the awakening: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/wailing_caverns_disciple.py from d6_world; wailing_caverns_disciple_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-wailing-caverns is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-wailing-caverns`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- The gossip option (a36, menu 201) starts the event through gossip script 202 -> the EVENT_T_SCRIPT rule; the rows run only with
-- the C++ gone (condition 62 reversed, swapped on the rules, unswapped on the Mutanus step whose target is the Disciple). The path,
-- the ritual and the flight live with the escort's map event (367801, the starter and the group).
-- The start asks slot 4 = SPECIAL in its first step, and AWAKENED asks slot 4 = IN_PROGRESS, as steps (TERMINATE_CONDITION): an AND
-- with the C++ condition would name a part above its own id and move ten million up.
-- The Sleep and the potion follow the C++ (Sleep not on the cast points, the potion in every phase), not the spec's 'phase 0 only'.
-- The failure (the C++ escort had none) resets slot 4 to SPECIAL only if the ritual was under way, gives back the gossip flag and
-- despawns him alive for a minute (not the DB week).
-- The flight is chained by MOVEMENT_INFORM (point motion, 33-38) rules, one hop each, timed distance / 35: generic delays are whole
-- seconds and the hops last less than one.
-- The first raptor wave is summoned 6 s after the first line, as the C++ timer did; the TIMER_OOC rule is a fallback for two raptors
-- dying in one tick. Summons stay till they die (DEAD_DESPAWN); the raptors and vipers attack him at once, the moccasins, the
-- ectoplasms and Mutanus walk to him and attack there; his living summons go when he dies or the escort fails (wc-rows D3).
-- Cannot be said in rows: a summon's walk sent again after it evades (the C++ sends any idle one), the pause on every aggro and the resume
-- on evade (a12's SET_HOME at each pause), the flight at speed 35 as a speed (MOVE_TO is timed).

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 3678;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 5762;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 5763;

DELETE FROM `conditions` WHERE `condition_entry` IN (43045, 43047);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(43045, 71, 0, 3678, 0, 0, 0),
(43047, -1, 116, 43045, 0, 0, 0);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(43029, 36, 367801, 0, 0, 0, 0),
(230130, 25, 1, 0, 0, 0, 0),
(230126, 25, 2, 100, 0, 0, 0),
(43032, 47, 367801, 230126, 0, 0, 0),
(230121, 62, 0, 0, 0, 0, 3),
(230000, 62, 0, 0, 0, 0, 1),
(43033, -1, 999, 43032, 0, 0, 0),
(10043034, -2, 230130, 43033, 0, 0, 0);

DELETE FROM `broadcast_text` WHERE `entry` IN (367901, 367902, 367903, 367904, 367905, 367906, 367908, 367909, 367910, 367911, 367912, 367913, 367914, 367915, 367916, 367917);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(367917, 'I must take the necessary preparations before the awakening ritual can begin. You must protect me!', 'I must take the necessary preparations before the awakening ritual can begin. You must protect me!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(367916, 'These caverns were once a temple of promise for regrowth in the Barrens. Now, they are the halls of nightmares.', 'These caverns were once a temple of promise for regrowth in the Barrens. Now, they are the halls of nightmares.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(367915, 'Come. We must continue. There is much to be done before we can pull Naralex from his nightmare.', 'Come. We must continue. There is much to be done before we can pull Naralex from his nightmare.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(367914, 'Within this circle of fire I must cast the spell to banish the spirits of slain Fanglords.', 'Within this circle of fire I must cast the spell to banish the spirits of slain Fanglords.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(367913, 'The caverns have been purified. To Naralex''s chamber we go!', 'The caverns have been purified. To Naralex''s chamber we go!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(367912, 'Beyond this corridor, Naralex lies in fitful sleep. Let us go awaken him before it is too late.', 'Beyond this corridor, Naralex lies in fitful sleep. Let us go awaken him before it is too late.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(367911, 'Protect me brave souls as I delve into the Emerald Dream to rescue Naralex and put an end to this corruption!', 'Protect me brave souls as I delve into the Emerald Dream to rescue Naralex and put an end to this corruption!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(367910, '%s begins to perform the awakening ritual on Naralex.', '%s begins to perform the awakening ritual on Naralex.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(367909, '%s tosses fitfully in troubled sleep.', '%s tosses fitfully in troubled sleep.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(367906, '%s writhes in agony. The Disciple seems to be breaking through.', '%s writhes in agony. The Disciple seems to be breaking through.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(367905, 'This Mutanus the Devourer is a minion from Naralex''s nightmare no doubt!', 'This Mutanus the Devourer is a minion from Naralex''s nightmare no doubt!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(367904, 'I AM AWAKE, AT LAST!', 'I AM AWAKE, AT LAST!', 1, 5789, 0, 0, 0, 0, 0, 0, 0),
(367903, 'At last! Naralex awakes from the nightmare.', 'At last! Naralex awakes from the nightmare.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(367902, 'Ah, to be pulled from the dreaded nightmare! I thank you, my loyal Disciple, along with your brave companions.', 'Ah, to be pulled from the dreaded nightmare! I thank you, my loyal Disciple, along with your brave companions.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(367901, 'We must go and gather with the other Disciples. There is much work to be done before I can make another attempt to restore the Barrens. Farewell, brave souls!', 'We must go and gather with the other Disciples. There is much work to be done before I can make another attempt to restore the Barrens. Farewell, brave souls!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(367908, 'Attacked! Help get this $N off of me!', 'Attacked! Help get this $N off of me!', 1, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `creature_ai_events` WHERE `id` IN (367801, 367802, 367803, 367804, 367805, 367806, 367807, 367808, 367809, 367810, 367811, 367812, 367813, 367814, 367815, 367816, 367817, 367818, 367819, 367820, 367821, 367822);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(367801, 3678, 230121, 31, 0, 100, 1, 0, 0, 0, 0, 367801, 0, 0, 'Disciple of Naralex - the gossip option "Let the event begin!": faction 250, the map event, walks (trt B253)'),
(367802, 3678, 43029, 29, 0, 100, 1, 2, 0, 0, 0, 367802, 0, 0, 'Disciple of Naralex - waypoint 0 reached: the mark line, stands, Mark of the Wild on the players near in 5 s (trt B253)'),
(367803, 3678, 43029, 29, 0, 100, 1, 2, 7, 0, 0, 367803, 0, 0, 'Disciple of Naralex - waypoint 7 reached: the first line, stands; 6 s on turns and two raptors attack (trt B253)'),
(367807, 3678, 43029, 25, 123, 100, 1, 3636, 0, 0, 0, 367807, 0, 0, 'Disciple of Naralex - a raptor dead (the first) (trt B253)'),
(367808, 3678, 43029, 25, 119, 100, 1, 3636, 0, 0, 0, 367808, 0, 0, 'Disciple of Naralex - a raptor dead (the second) (trt B253)'),
(367809, 3678, 43029, 1, 115, 100, 1, 5000, 5000, 3000, 3000, 367809, 0, 0, 'Disciple of Naralex - the raptors out of combat in phase 2 or 3: they are dead or gone (trt B253)'),
(367804, 3678, 43029, 29, 0, 100, 1, 2, 15, 0, 0, 367804, 0, 0, 'Disciple of Naralex - waypoint 15 reached: stands, the cleansing (trt B253)'),
(367810, 3678, 43029, 1, 95, 100, 1, 2000, 2000, 2000, 2000, 367810, 0, 0, 'Disciple of Naralex - after the cleansing, out of combat with the starter calm: the line, on in 2 s (trt B253)'),
(367805, 3678, 43029, 29, 0, 100, 1, 2, 26, 0, 0, 367805, 0, 0, 'Disciple of Naralex - waypoint 26 reached: turns, the chamber line, on in 3 s (trt B253)'),
(367806, 3678, 43029, 29, 0, 100, 1, 2, 30, 0, 0, 367806, 0, 0, 'Disciple of Naralex - waypoint 30 reached: faces Naralex, slot 4 = 1, the ritual (trt B253)'),
(367820, 5762, 230121, 29, 0, 100, 1, 8, 43, 0, 0, 367820, 0, 0, 'Deviate Moccasin - at the Disciple: attacks him (trt B253, wc-rows D3)'),
(367821, 5763, 230121, 29, 0, 100, 1, 8, 43, 0, 0, 367821, 0, 0, 'Nightmare Ectoplasm - at the Disciple: attacks him (trt B253, wc-rows D3)'),
(367822, 3654, 230121, 29, 0, 100, 1, 8, 43, 0, 0, 367822, 0, 0, 'Mutanus the Devourer - at the Disciple: attacks him (trt B253, wc-rows D3)'),
(367811, 3678, 43029, 29, 0, 100, 1, 8, 33, 0, 0, 367811, 0, 0, 'Disciple of Naralex - flight point 33 reached: on to 34 (trt B253)'),
(367812, 3678, 43029, 29, 0, 100, 1, 8, 34, 0, 0, 367812, 0, 0, 'Disciple of Naralex - flight point 34 reached: on to 35 (trt B253)'),
(367813, 3678, 43029, 29, 0, 100, 1, 8, 35, 0, 0, 367813, 0, 0, 'Disciple of Naralex - flight point 35 reached: on to 36 (trt B253)'),
(367814, 3678, 43029, 29, 0, 100, 1, 8, 36, 0, 0, 367814, 0, 0, 'Disciple of Naralex - flight point 36 reached: on to 37 (trt B253)'),
(367815, 3678, 43029, 29, 0, 100, 1, 8, 37, 0, 0, 367815, 0, 0, 'Disciple of Naralex - flight point 37 reached: on to 38 (trt B253)'),
(367816, 3678, 43029, 29, 0, 100, 1, 8, 38, 0, 0, 367816, 0, 0, 'Disciple of Naralex - flight point 38 reached: both gone for 12 h, the escort ends (trt B253)'),
(367817, 3678, 230121, 4, 64, 100, 0, 0, 0, 0, 0, 367817, 0, 0, 'Disciple of Naralex - hit: "Attacked! Help get this $N off of me!" (never in the ritual) (trt B253)'),
(367818, 3678, 230121, 0, 80, 100, 1, 5000, 5000, 30000, 30000, 367818, 0, 0, 'Disciple of Naralex - Sleep on a random attacker every 30 s (first after 5 s; not on a cast point) (trt B253)'),
(367819, 3678, 230121, 2, 0, 100, 1, 79, 0, 45000, 45000, 367819, 0, 0, 'Disciple of Naralex - Druid''s Potion under 80 % health, every 45 s (trt B253)');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (367801, 367802, 367803, 367804, 367805, 367806, 367807, 367808, 367809, 367810, 367811, 367812, 367813, 367814, 367815, 367816, 367817, 367818, 367819, 367820, 367821, 367822);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(367801, 0, 0, 32, 3678, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless the event is offered (slot 4 = SPECIAL, the C++ asked it too) (trt B253)'),
(367801, 0, 1, 32, 43029, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if he walks already (trt B253)'),
(367801, 0, 2, 22, 250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 250 (escort, neutral, active) (trt B253)'),
(367801, 0, 3, 4, 147, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no gossip while he walks (the C++ Start cleared his flags) (trt B253)'),
(367801, 0, 4, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (trt B253)'),
(367801, 0, 5, 61, 367801, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 10043034, 367865, 0, 0, 0, 0, 0, 'the escort: one hour, no end by itself, fails with him or his group (trt B253)'),
(367801, 0, 6, 90, 367856, 0, 0, 0, 0, 0, 0, 1, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and the group joined to the escort (trt B253)'),
(367801, 0, 7, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (the template of his entry, from the start, 2.5 s on) (trt B253)'),
(367802, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stops (trt B253)'),
(367802, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot (an evade comes back here) (trt B253)'),
(367802, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 367917, 0, 0, 0, 0, 0, 0, 0, 0, 'Disciple - "I must take the necessary preparations..." (trt B253)'),
(367802, 0, 3, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'talks (trt B253)'),
(367802, 0, 4, 39, 367854, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the mark in 5 s, then on (trt B253)'),
(367803, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stops (trt B253)'),
(367803, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot (an evade comes back here) (trt B253)'),
(367803, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 367916, 0, 0, 0, 0, 0, 0, 0, 0, 'Disciple - "These caverns were once a temple of promise..." (trt B253)'),
(367803, 0, 3, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'talks (trt B253)'),
(367803, 0, 4, 39, 367857, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the raptors in 6 s (trt B253)'),
(367807, 0, 0, 39, 367858, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 3: one raptor dead (trt B253)'),
(367808, 0, 0, 39, 367859, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the after-trash line, on in 5 s (trt B253)'),
(367809, 0, 0, 39, 367859, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the after-trash line, on in 5 s (trt B253)'),
(367804, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stops (trt B253)'),
(367804, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot (an evade comes back here) (trt B253)'),
(367804, 0, 2, 39, 367860, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the cleansing (the C++ phases 0-5) (trt B253)'),
(367810, 0, 0, 0, 0, 0, 0, 0, 367801, 0, 21, 8, 367913, 0, 0, 0, 0, 0, 0, 0, 117, 'Disciple of Naralex - "The caverns have been purified..." to the starter (trt B253)'),
(367810, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'talks (trt B253)'),
(367810, 0, 2, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0 (trt B253)'),
(367810, 0, 3, 39, 367861, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'on in 2 s (trt B253)'),
(367805, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stops (trt B253)'),
(367805, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot (an evade comes back here) (trt B253)'),
(367805, 0, 2, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.24, 0, 'turns to 6.24 (trt B253)'),
(367805, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 367912, 0, 0, 0, 0, 0, 0, 0, 0, 'Disciple - "Beyond this corridor, Naralex lies..." (trt B253)'),
(367805, 0, 4, 1, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'points (trt B253)'),
(367805, 0, 5, 39, 367862, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'on in 3 s (trt B253)'),
(367806, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stops (trt B253)'),
(367806, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot (an evade comes back here) (trt B253)'),
(367806, 0, 2, 35, 0, 0, 0, 0, 33973, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faces Naralex (trt B253)'),
(367806, 0, 3, 37, 4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wailing Caverns - the Disciple under way (4 = 1) (trt B253)'),
(367806, 0, 4, 44, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 6: the ritual (no Sleep, no "Attacked!") (trt B253)'),
(367806, 0, 5, 39, 367863, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the ritual (the C++ phases 0-7) (trt B253)'),
(367820, 0, 0, 26, 0, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Deviate Moccasin - attacks the Disciple, its summoner, while he lives (trt B253)'),
(367821, 0, 0, 26, 0, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Nightmare Ectoplasm - attacks the Disciple, its summoner, while he lives (trt B253)'),
(367822, 0, 0, 26, 0, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Mutanus the Devourer - attacks the Disciple, its summoner, while he lives (trt B253)'),
(367811, 0, 0, 3, 0, 314, 8, 3, 0, 0, 0, 0, 34, 0, 0, 0, 91.9, 233.6, -88.7, 3.8, 0, 'flies to point 34 (trt B253)'),
(367811, 0, 1, 3, 0, 343, 8, 3, 33973, 0, 9, 18, 34, 0, 0, 0, 91.9, 233.6, -85.2, 3.8, 0, 'Naralex flies to point 34 (trt B253)'),
(367812, 0, 0, 3, 0, 501, 8, 3, 0, 0, 0, 0, 35, 0, 0, 0, 84.4, 218.1, -85.3, 4.2, 0, 'flies to point 35 (trt B253)'),
(367812, 0, 1, 3, 0, 508, 8, 3, 33973, 0, 9, 18, 35, 0, 0, 0, 84.4, 218.1, -80.8, 4.2, 0, 'Naralex flies to point 35 (trt B253)'),
(367813, 0, 0, 3, 0, 352, 8, 3, 0, 0, 0, 0, 36, 0, 0, 0, 77.4, 208.2, -83.1, 3.9, 0, 'flies to point 36 (trt B253)'),
(367813, 0, 1, 3, 0, 358, 8, 3, 33973, 0, 9, 18, 36, 0, 0, 0, 77.4, 208.2, -77.6, 3.9, 0, 'Naralex flies to point 36 (trt B253)'),
(367814, 0, 0, 3, 0, 421, 8, 3, 0, 0, 0, 0, 37, 0, 0, 0, 63.3, 205.4, -79.9, 3.3, 0, 'flies to point 37 (trt B253)'),
(367814, 0, 1, 3, 0, 421, 8, 3, 33973, 0, 9, 18, 37, 0, 0, 0, 63.3, 205.4, -74.4, 3.3, 0, 'Naralex flies to point 37 (trt B253)'),
(367815, 0, 0, 3, 0, 907, 8, 3, 0, 0, 0, 0, 38, 0, 0, 0, 33.3, 201.4, -70.3, 3.3, 0, 'flies to point 38 (trt B253)'),
(367815, 0, 1, 3, 0, 899, 8, 3, 33973, 0, 9, 18, 38, 0, 0, 0, 33.3, 201.4, -65.8, 3.3, 0, 'Naralex flies to point 38 (trt B253)'),
(367816, 0, 0, 62, 367801, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort ends in success (trt B253)'),
(367816, 0, 1, 18, 0, 43200, 0, 0, 33973, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Naralex is gone for 12 h (trt B253)'),
(367816, 0, 2, 18, 0, 43200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he is gone for 12 h (trt B253)'),
(367817, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 367908, 0, 0, 0, 0, 0, 0, 0, 0, 'Disciple of Naralex - "Attacked!..." to the attacker (trt B253)'),
(367818, 0, 0, 15, 1090, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sleep on a random attacker (trt B253)'),
(367819, 0, 0, 15, 8141, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Druid''s Potion on himself (trt B253)');

DELETE FROM `generic_scripts` WHERE `id` IN (367854, 367855, 367856, 367857, 367858, 367859, 367860, 367861, 367862, 367863, 367864, 367865, 367866, 367867, 367868);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(367856, 0, 0, 63, 367801, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a group member joins the escort (trt B253)'),
(367854, 5, 0, 68, 367855, 3, 0, 30, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'every player within 30 yd of him runs the mark (trt B253)'),
(367854, 5, 1, 60, 2, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'walks on from waypoint 1 (the mark is cast) (trt B253)'),
(367855, 0, 0, 15, 5232, 4, 0, 0, 18675, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Mark of the Wild from the Disciple on that player (trt B253)'),
(367857, 6, 0, 35, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 5.86, 43029, 'turns to 5.86 (trt B253)'),
(367857, 6, 1, 10, 3636, 0, 0, 0, 0, 0, 0, 16, 0, 367866, 6, 7, -67.851196, 214.383102, -93.499001, 0, 43029, 'a Deviate Raptor, sent at him (trt B253)'),
(367857, 6, 2, 10, 3636, 0, 0, 0, 0, 0, 0, 16, 0, 367866, 6, 7, -69.769707, 211.342804, -93.450737, 0, 43029, 'a Deviate Raptor, sent at him (trt B253)'),
(367857, 6, 3, 44, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'phase 2: the raptors are out (trt B253)'),
(367858, 0, 0, 44, 3, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'phase 3 (trt B253)'),
(367859, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'phase 0 (trt B253)'),
(367859, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 367915, 0, 0, 0, 0, 0, 0, 0, 43029, 'Disciple - "Come. We must continue..." (trt B253)'),
(367859, 0, 2, 1, 25, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'points (trt B253)'),
(367859, 5, 0, 60, 2, 8, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'walks on from waypoint 8 (the raptors are dead) (trt B253)'),
(367860, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 367914, 0, 0, 0, 0, 0, 0, 0, 43029, 'Disciple - "Within this circle of fire..." (trt B253)'),
(367860, 2, 1, 1, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'talks (trt B253)'),
(367860, 4, 0, 15, 6270, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'Serpentine Cleansing on himself (trt B253)'),
(367860, 4, 1, 74, 17507, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'rooted (the C++ UNIT_STAT_ROOT while the cast runs) (trt B253)'),
(367860, 4, 2, 44, 4, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'phase 4: the cast (no Sleep) (trt B253)'),
(367860, 19, 0, 10, 5755, 0, 0, 0, 0, 0, 0, 16, 0, 367866, 6, 7, -52.9, 269.8, -92.8, 0, 43029, 'a Deviate Viper at position 0, sent at him (trt B253)'),
(367860, 19, 1, 10, 5755, 0, 0, 0, 0, 0, 0, 16, 0, 367866, 6, 7, -58.5, 279.8, -92.8, 0, 43029, 'a Deviate Viper at position 1, sent at him (trt B253)'),
(367860, 19, 2, 10, 5755, 0, 0, 0, 0, 0, 0, 16, 0, 367866, 6, 7, -49.6, 278.2, -92.8, 0, 43029, 'a Deviate Viper at position 2, sent at him (trt B253)'),
(367860, 20, 0, 14, 17507, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'the root off (the cast is over) (trt B253)'),
(367860, 20, 1, 44, 5, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'phase 5: waits for a calm (trt B253)'),
(367861, 2, 0, 60, 2, 16, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'walks on from waypoint 16 (the cleansing is over) (trt B253)'),
(367862, 3, 0, 60, 2, 27, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'walks on from waypoint 27 (the chamber line is said (WP26''s 3 s wait)) (trt B253)'),
(367863, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 367911, 0, 0, 0, 0, 0, 0, 0, 43029, 'Disciple - "Protect me brave souls..." (trt B253)'),
(367863, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'talks (trt B253)'),
(367863, 3, 0, 15, 6271, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'Naralex''s Awakening on himself (a stun) (trt B253)'),
(367863, 3, 1, 0, 2, 0, 0, 0, 0, 0, 0, 16, 367910, 0, 0, 0, 0, 0, 0, 0, 43029, 'Disciple - begins to perform the awakening ritual (trt B253)'),
(367863, 3, 2, 1, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'talks (trt B253)'),
(367863, 7, 0, 0, 2, 0, 0, 0, 33973, 0, 9, 18, 367909, 0, 0, 0, 0, 0, 0, 0, 43029, 'Naralex - Naralex tosses fitfully (trt B253)'),
(367863, 7, 1, 1, 1, 0, 0, 0, 33973, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'Naralex talks (trt B253)'),
(367863, 12, 0, 10, 5762, 0, 0, 0, 0, 0, 0, 16, 0, 367867, -1, 7, 123.8, 271.9, -102.4, 0, 43029, 'a Deviate Moccasin at position 7, walks to him (trt B253)'),
(367863, 12, 1, 10, 5762, 0, 0, 0, 0, 0, 0, 16, 0, 367867, -1, 7, 151.9, 234.3, -102.5, 0, 43029, 'a Deviate Moccasin at position 8, walks to him (trt B253)'),
(367863, 12, 2, 10, 5762, 0, 0, 0, 0, 0, 0, 16, 0, 367867, -1, 7, 127.6, 200.8, -101.8, 0, 43029, 'a Deviate Moccasin at position 9, walks to him (trt B253)'),
(367863, 52, 0, 10, 5763, 0, 0, 0, 0, 0, 0, 16, 0, 367867, -1, 7, 142.7, 254.0, -102.2, 0, 43029, 'a Nightmare Ectoplasm at position 3, walks to him (trt B253)'),
(367863, 52, 1, 10, 5763, 0, 0, 0, 0, 0, 0, 16, 0, 367867, -1, 7, 140.5, 219.8, -102.4, 0, 43029, 'a Nightmare Ectoplasm at position 4, walks to him (trt B253)'),
(367863, 52, 2, 10, 5763, 0, 0, 0, 0, 0, 0, 16, 0, 367867, -1, 7, 92.2, 261.9, -101.5, 0, 43029, 'a Nightmare Ectoplasm at position 5, walks to him (trt B253)'),
(367863, 52, 3, 10, 5763, 0, 0, 0, 0, 0, 0, 16, 0, 367867, -1, 7, 100.3, 268.6, -102.2, 0, 43029, 'a Nightmare Ectoplasm at position 6, walks to him (trt B253)'),
(367863, 52, 4, 10, 5763, 0, 0, 0, 0, 0, 0, 16, 0, 367867, -1, 7, 123.8, 271.9, -102.4, 0, 43029, 'a Nightmare Ectoplasm at position 7, walks to him (trt B253)'),
(367863, 52, 5, 10, 5763, 0, 0, 0, 0, 0, 0, 16, 0, 367867, -1, 7, 151.9, 234.3, -102.5, 0, 43029, 'a Nightmare Ectoplasm at position 8, walks to him (trt B253)'),
(367863, 52, 6, 10, 5763, 0, 0, 0, 0, 0, 0, 16, 0, 367867, -1, 7, 127.6, 200.8, -101.8, 0, 43029, 'a Nightmare Ectoplasm at position 9, walks to him (trt B253)'),
(367863, 92, 0, 0, 2, 0, 0, 0, 33973, 0, 9, 18, 367906, 0, 0, 0, 0, 0, 0, 0, 43029, 'Naralex - Naralex writhes in agony (trt B253)'),
(367863, 92, 1, 1, 1, 0, 0, 0, 33973, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'Naralex talks (trt B253)'),
(367863, 92, 2, 0, 0, 0, 0, 0, 0, 0, 0, 16, 367905, 0, 0, 0, 0, 0, 0, 0, 43029, 'Disciple - "This Mutanus the Devourer is a minion..." (trt B253)'),
(367863, 92, 3, 1, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43029, 'talks (trt B253)'),
(367863, 102, 0, 10, 3654, 0, 0, 0, 0, 0, 0, 16, 0, 367867, -1, 7, 142.7, 254.0, -102.2, 0, 43029, 'Mutanus the Devourer at position 3, walks to him (trt B253)'),
(367866, 0, 0, 114, 0, 3678, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a raptor or viper - marked as the Disciple''s summon (data 0 = 3678) (trt B253)'),
(367867, 0, 0, 114, 0, 3678, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a walker - marked as the Disciple''s summon (data 0 = 3678) (trt B253)'),
(367867, 0, 1, 3, 2, 0, 3, 2, 0, 0, 32, 16, 43, 0, 0, 0, 4.0, 0, 0, -1, 0, 'a walker - walks to 4 yd of him (pathfinding) (trt B253)'),
(367868, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'one of the Disciple''s summons - gone with him (trt B253)'),
(367864, 0, 0, 32, 298, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless the ritual is under way (slot 4 = 1) (trt B253)'),
(367864, 0, 1, 28, 1, 0, 0, 0, 33973, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Naralex sits (trt B253)'),
(367864, 0, 2, 0, 1, 0, 0, 0, 33973, 0, 9, 18, 367904, 0, 0, 0, 0, 0, 0, 0, 0, 'Naralex - "I AM AWAKE, AT LAST!" (trt B253)'),
(367864, 0, 3, 1, 1, 0, 0, 0, 33973, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Naralex talks (trt B253)'),
(367864, 0, 4, 14, 6271, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Naralex''s Awakening off (trt B253)'),
(367864, 0, 5, 37, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wailing Caverns - the Disciple done (4 = 3) (trt B253)'),
(367864, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 367903, 0, 0, 0, 0, 0, 0, 0, 999, 'Disciple - "At last! Naralex awakes from the nightmare." (out of combat) (trt B253)'),
(367864, 2, 1, 1, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 999, 'talks (trt B253)'),
(367864, 7, 0, 0, 0, 0, 0, 0, 33973, 0, 9, 18, 367902, 0, 0, 0, 0, 0, 0, 0, 0, 'Naralex - "Ah, to be pulled from the dreaded nightmare!..." (trt B253)'),
(367864, 7, 1, 1, 1, 0, 0, 0, 33973, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Naralex talks (trt B253)'),
(367864, 7, 2, 28, 0, 0, 0, 0, 33973, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Naralex stands (trt B253)'),
(367864, 15, 0, 0, 0, 0, 0, 0, 33973, 0, 9, 18, 367901, 0, 0, 0, 0, 0, 0, 0, 0, 'Naralex - "We must go and gather with the other Disciples..." (trt B253)'),
(367864, 15, 1, 1, 1, 0, 0, 0, 33973, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Naralex talks (trt B253)'),
(367864, 15, 2, 15, 8153, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Owl Form on himself (trt B253)'),
(367864, 15, 3, 15, 8153, 2, 0, 0, 33973, 0, 9, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Owl Form on Naralex (trt B253)'),
(367864, 23, 0, 77, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'flies (trt B253)'),
(367864, 23, 1, 77, 1, 0, 0, 0, 33973, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Naralex flies (trt B253)'),
(367864, 23, 2, 3, 0, 417, 8, 3, 0, 0, 0, 16, 33, 0, 0, 0, 101.0, 239.2, -91.2, 3.5, 0, 'flies to point 33 (trt B253)'),
(367864, 23, 3, 3, 0, 423, 8, 3, 33973, 0, 9, 18, 33, 0, 0, 0, 101.0, 239.2, -90.7, 3.5, 0, 'Naralex flies to point 33 (trt B253)'),
(367865, 0, 0, 37, 4, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 298, 'Wailing Caverns - the event offered again if it was under way (4 = 4) (trt B253)'),
(367865, 0, 1, 4, 147, 1, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gossip again (trt B253)'),
(367865, 0, 2, 14, 17507, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'the root off (trt B253)'),
(367865, 0, 3, 14, 6271, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Naralex''s Awakening off (trt B253)'),
(367865, 0, 4, 68, 367868, 2, 0, 150, 0, 0, 0, 16, 43047, 0, 0, 0, 0, 0, 0, 0, 0, 'his living summons go (the C++ JustDied; wc-rows D3) (trt B253)'),
(367865, 0, 5, 18, 0, 60, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'disappears if alive, back in a minute (trt B253)');

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 1;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 1, -134.9, 125.4, -78.1, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 2;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 2, -125.6, 132.9, -78.4, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 3;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 3, -113.8, 139.2, -80.9, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 4;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 4, -109.8, 157.5, -80.2, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 5;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 5, -108.6, 175.2, -79.7, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 6;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 6, -108.6, 195.4, -80.6, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 7;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 7, -111, 219, -86.5, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 8;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 8, -102.4, 232.8, -91.5, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 9;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 9, -82.4, 224.8, -93.5, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 10;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 10, -73.4, 214.7, -93.2, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 11;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 11, -67.7, 208, -93.3, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 12;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 12, -43.3, 205.2, -96.3, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 13;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 13, -34.6, 221.3, -95.8, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 14;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 14, -32.5, 238.5, -93.5, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 15;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 15, -42.1, 258.6, -92.8, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 16;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 16, -54, 276.2, -92.8, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 17;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 17, -48.6, 287.5, -92.4, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 18;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 18, -47.2, 296, -90.8, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 19;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 19, -35.6, 309, -89.7, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 20;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 20, -23.5, 311.3, -88.6, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 21;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 21, -8.6, 302.3, -87.4, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 22;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 22, -1.2, 293.2, -85.5, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 23;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 23, 10.3, 279.2, -85.8, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 24;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 24, 23.1, 264.6, -86.6, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 25;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 25, 31.9, 251.4, -87.6, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 26;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 26, 43.3, 233, -87.6, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 27;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 27, 52.2, 208.7, -89.5, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 28;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 28, 78.7, 208.8, -92.8, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 29;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 29, 88.3, 225.2, -94.4, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 30;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 30, 98.7, 239, -95.8, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 31;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 31, 114.6, 236.9, -96, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 3678 AND `point` = 32;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(3678, 32, 114.6, 236.9, -96, 100, 0, 0, 0);

-- Steps added to scripts the migration does not own: each found by id, command, comments.
DELETE FROM `creature_ai_scripts` WHERE `id` = 1720976 AND `command` = 39 AND `comments` = 'Mutanus the Devourer - dead: the Disciple awakes Naralex, if the C++ is gone (trt B253)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1720976, 0, 2, 39, 367864, 0, 0, 0, 18675, 0, 9, 22, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Mutanus the Devourer - dead: the Disciple awakes Naralex, if the C++ is gone (trt B253)');

