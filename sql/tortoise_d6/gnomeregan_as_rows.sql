-- Gnomeregan (map 90), the Matrix Punchographs, Emi, Kernobee, Thermaplugg: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/gnomeregan.py from d6_world; gnomeregan_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-gnomeregan is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-gnomeregan`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- B306 (Claude outputs/b306-gnomeregan-rows-spec.md): the module's other names. Their script_names stay, so mod-gnomeregan is the
-- switch. Emi 7998 (gossip menu 799800, map event 799860, 19 copied path points), Kernobee 7850 (quest 2904 StartScript, map
-- event 785050), Thermaplugg 7800 (EventAI; his dormant 780001-780006 are taken away here and put back by the restore, Q4), the
-- generic store's slots 0 and 1, the six gnome-face buttons. 'G28' is SF_GENERAL_HOLD_WHILE_VICTIM: a step that ends one of
-- Emi's waits holds while she has a victim, as the C++ stood still in a fight; it needs the d6 core with that flag. Her stops
-- are parked and clocked (24).
-- Q defaults taken: Q2 as the C++ (GN2, mod-gnomeregan 2f1607273: the 5-minute timer fails 2904 for the group, the walk's
-- failure), Q3 the rows follow at once when the
-- bomb is gone, Q4 replaced, Q5 accepted (bombs from his home point), Q1 corrected (see 1).
-- What the rows say differently from the C++:
-- (1) Emi's group lost: the C++ also sets slot 0 to FAIL and despawns her (ResetEscort), so the map event's failure script does
-- both, and not only on her death; the spec's Q1 said the slot stayed IN_PROGRESS, which the source does not bear out.
-- Her group test is the escort AI's, read at check time (901354: CONDITION_ESCORT 0x4 at 100 yd, no quest), as
-- ScriptedEscortAI.cpp:231-232 has it at the core line this was built from (8bb8a7b11); a later change there needs a
-- follow-up here. 901354 also carries 0x1 (source dead), as (25, 4, 100, 0, 0, 0) is 4900019's.
-- Her check runs as the escort AI's (ScriptedEscortAI.cpp:308-326): 1 s after the start, then every 5 s, not in a fight
-- and not on the walk back after one. It is her precise out of combat timer 799804 with EFLAG_TIMER_OOC_HOLD, armed by
-- SET_EVENT_TIMER for 1501 ms at the timeline's +9 s step and then for 5001 ms (the C++ fires at more than 1000 / 5000
-- ms, the held timer at 1001 / 5001 or more). Her death ends the map event at once (799805), as her JustDied does in
-- the C++, and the map event's own failure condition is 230130 (she is dead or gone) alone. Her object data 0 = 1
-- (409407) marks a running escort: the start sets it, the success and the failure clear it, and the check and the
-- death end nothing without it.
-- (2) Her passive stretches run from WP9 +26 s to WP13 +10 s and from WP15 +42.5 s to WP17 +10 s, as the source says (the spec
-- had them shorter); she refuses fights by COMBAT_MOVEMENT 0 and MELEE 0 (EventAI ignores SET_REACT_STATE), not by a react state.
-- (3) The steps the C++'s phase timer held while she had a victim are whole seconds (the C++ ran on its update ticks): the
-- WP9 +26 s pack, WP13's +21 s, WP17's +20 s, WP15's steps from +11.5 s on (+11.5, +16.5, +22.5, +28.5, +31.5, +34.5 and
-- pack 4's +42.5 s), the finish's +14.5 s and +22.5 s steps round up to the next whole second. The timeline's +9 s step arms her first move for 3 s (799820, held in a fight and on the
-- walk back), so she moves at +12 s as in the C++ (+9.5 s, then 2.5 s). The waits of her passive stretches, where the
-- phase timer ran with no victim, are map timers to the ms (MAP_TIMER 113, 799876-799879): WP11 and WP16 + 15 s, WP13
-- and WP17 + 10 s.
-- (4) WP15's stop is her chain's: pack 4 comes at +43 s (the C++'s +42.5 s, 8 s after HEAR_2), and the same step starts
-- MAP_TIMER 113 for 1 ms to 799857, which starts her path with CHARGE_3 and the northern cave-in on the next map update
-- (the map timers run before the script queue, Map.cpp:1307-1308), as the C++ ended the pause with pack 4 and the
-- escort moved on its next update (ScriptedEscortAI.cpp:248-300, :329); the copied path keeps the table's 3 s, which no
-- longer ends a stop (24).
-- (5) The charges are the four fixed guids; the C++ sorted the map's 144065s by y, then by the nearer cave-in (inst:112-140), which
-- on the line's spawns gives the same: charge 1 = 3997159, 2 = 3997160 south and 3 = 3997157, 4 = 3997158 north (SHEET D4: equal).
-- (6) A pack's summons come from one script each and walk to a point 2 yd from their cave-in at a random angle (the C++ moved
-- them from the summon's own position); Grubbis says his line as he is summoned, and Chomper joins his group at 3 yd in the
-- angle the C++ computed from the summon spot.
-- (7) Emi's AGGRO line is a 1 in 3 chance once per fight with one of two texts picked at random (the C++ rolled urand(0, 2)).
-- (8) Every summon joins the escort's map event as an extra target whose failure script despawns it, wherever it stands: the
-- C++'s guid list (gn:167, gn:225-232; SHEET D6, equal now). At the failure only the charges spawned and not used yet go off, as
-- the C++'s list of the charges spawned since the last blast (inst:142-146, :172-181).
-- (9) The gossip option shows while slot 0 is NOT_STARTED or FAIL, as the C++ offered it (the module is off, so the generic
-- store keeps the slot); the C++ reset IN_PROGRESS to NOT_STARTED at load, which the slot flag RESET_IN_PROGRESS does too.
-- (10) Faction 113 and no npc flags during the walk; both come back with her respawn, and the failure script puts the flags back.
-- (11) Kernobee: the 0.5 s waiting check, the 0.2 s position check and the 20 s fuse run on a 0.5 s timer and whole seconds; the
-- two spots are rounded to whole numbers (condition 54 takes int32) with 11 yd, the distance the source uses (2 * INTERACTION).
-- (12) The bomb's 'near him' check is FindNearestCreature(7897, 10) alive: condition 20 with 10 yd; Q3 adds 'no bomb at all'.
-- (13) Kernobee's group quest credit is QUEST_EXPLORED with the group flag for the map event's members (GroupEventHappens).
-- (14) The explosion after the end is 2.5 s after his last line and the despawns 0.2 s after it, by map timers (MAP_TIMER
-- 113: 785041, 785042), as the C++. At the 5-minute timer the bomb explodes at once and the walk fails 0.2 s later
-- (785043): its failure script fails 2904 and takes both away, as the C++.
-- (15) The group loss of the walk is the escort AI's group test with quest 2904 (CONDITION_ESCORT 0x4, 100 yd), read at
-- check time, out of a fight. The C++ is FollowerAI: any member within 100 yd keeps the walk whatever his state, only the
-- leader's quest counts, a dead leader hands over to a living member near, and it checks every 0.3 s with no victim.
-- (16) Thermaplugg: the bombs fall to 0.48 * his home point + 0.52 * the face, where the C++ used his aggro point (Q5); the
-- landing point's z is his home z, where the C++ asked the ground under it. A landed bomb follows him 2 s after the summon, whether
-- or not he has a victim (the C++ moved them in his next UpdateAI with a victim).
-- (17) The bomb count (fewer than six within 250 yd) is the summon's unique limit, which counts the summoner's bombs of that entry
-- within 250 yd, as GetCreatureListWithEntryInGrid did.
-- (18) A lit face's bomb timers run from the start of the fight for all six faces and a bomb is made only while its face is lit (a
-- condition on the step); the C++ started a face's timer at 3 s when it was lit, so a face lit later gets its first bomb at 10-25 s.
-- (19) Activate Bomb's random face is a uniform pick of a half, then of a face in it (SF_GENERAL_UNIFORM_PICK): each face 1/6
-- exactly, as urand(0, 5) (SHEET D16, equal now). The yell on one cast in six is 17 % (whole percents; an exact sixth would need
-- scripts that do nothing).
-- (20) Knock Away (phase 1) and the area one (phase 2) are one timer each, re-armed only on a successful cast, as the C++ was; the
-- area timer's first firing is at 1-20 s (the C++ reused the leftover first-phase timer).
-- (21) The Final Chamber door: OPEN_DOOR plus the lock flag removed on DONE or FAIL, the C++'s UseDoorOrButton (loot state
-- activated, In Use; 142207 has no auto-close, so it stays open); locked, then RESET_DOOR_OR_BUTTON at aggro, the C++'s
-- ResetDoorOrButton (SHEET D21, gn-rows-3: SET_GO_STATE's state-only open did not hold on i3 when the home came with the
-- player outside). CLOSE_DOOR would not shut a door OPEN_DOOR opened (its UseDoorOrButton needs loot state ready). The
-- C++'s 'doesn't work here' (inst:195-196) does not hold on this core: in an instance the GO update keeps GO_FLAG_LOCKED
-- (GameObject.cpp:755-759), so the C++ door stays locked too (SHEET D18: equal).
-- (22) A face button darkens its face only while it is lit (condition: the C++ gone AND the face lit), as DoDeactivateBombFace
-- (inst:299-310; SHEET D19, equal now).
-- (23) Slot 1 goes to FAIL when he is back home, as JustReachedHome did; it is not set when he is only reset by a wipe at once.
-- (24) gn-rows-2: at WP4, 9, 11, 13, 15, 16 and 17 (gn-rows-3: and WP19, with no clock) she is parked on arrival (MOVEMENT
-- idle with the stack cleared, her home where she stands), so neither the waypoint generator's in-fight countdown (it counts
-- while it stays on top: combat movement off, no chase) nor the evade's Reset (home expired -> DirectExpire -> Reset ->
-- StartMoveNow drops the wait, WaypointMovementGenerator.h:111-115) moves her on (gn-emi-escort EM12: she left WP11 about 9 s
-- in), and at WP19 no generator reaches the path's end to write WP19 as her home. Her wait at a stop is her precise out of
-- combat timer with EFLAG_TIMER_OOC_HOLD (799821-799826), armed on arrival by SET_EVENT_TIMER for the wait + 1 ms
-- (ScriptedEscortAI.cpp:429, :250): it does not count in a fight or on the walk back after one (CreatureEventAI.cpp:990,
-- IsInEvadeMode is the home walk) and keeps its time through the reset of a reached home (:1138), as the C++'s wait
-- stood still in a fight and while it returned (ScriptedEscortAI.cpp:248). Its action starts the path at the next
-- point and, at WP9 and WP11, opens the southern cave-in and says CHARGE_1 (WaypointStart 10, 12). The chain steps in
-- her passive stretches stay unheld, as the C++'s phase timer ran there with no victim. Her home goes back to her spawn
-- point at the failure and at the success.
-- SHEET (Gnomeregan 1.16) D1-D21 against the numbers above: D1 (1), the escort AI's group test at 100 yd every 5 s; D2 (2); D3 (3), (4), (24); D4 (5), equal;
-- D5 (6); D6 (8), fixed; D7 (9); D8 the map event's success at WP19 where the C++ paused for good; D9 (11); D10 (12); D11 (13),
-- equal; D12 (14); D13 (15); D14 (16); D15 (18); D16 (19), fixed; D17 (20); D18 (21), equal; D19 (22), fixed; D20 HP event 49
-- (R.hp_below(50): it fires below 50 %, as the C++'s < 50); D21 (21), fixed (gn-rows-3).
-- (25) gn-rows-3, the module's GN2 fixes (mod-gnomeregan 2f1607273) the rows follow: the slay yell for a killed player only
-- (EVENT_T_KILL param3, CreatureEventAI.cpp:218; item 10); his death sends the Walking Bombs away as his home does, after the door
-- and the faces (item 12); the door created open once slot 1 is DONE (gameobject_spawn_state, GameObject.cpp:1086-1107: the
-- instance data is read before the grids, so a load with him dead keeps it open; item 13); the 5-minute timer fails 2904 (item
-- 14, Q2).
-- (26) The escort's map event runs with the escort state and no pull (START_MAP_EVENT datalong4 6): after a fight
-- her home is where the fight began, so she runs back there, then waits out her stop or walks on, as the C++
-- escort AI's ReturnToCombatStartPosition (ScriptedEscortAI.cpp:212, :564-587). A stop's own home (24) holds for
-- nothing else. She has no assist flag, so the state helps no player, as in the C++ (CanAssistPlayers).

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 7800;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 7850;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `gossip_menu_id` = 799800 WHERE `entry` = 7998;

DELETE FROM `conditions` WHERE `condition_entry` IN (901301, 901302, 901305, 901306, 901311, 901312, 901315, 901316, 901319, 901320, 901323, 901324, 901330, 901331, 901342, 901354, 901355, 901356, 901360, 901361, 901362, 901363, 901364, 901365, 901366, 901367, 901368, 901369, 901370, 901371, 901382, 10901348);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(901301, 9, 2930, 1, 0, 0, 0),
(901302, 9, 2930, 1, 0, 0, 1),
(901305, 17, 3959, 1, 0, 0, 0),
(901306, -1, 37, 43, 901305, 0, 0),
(901311, 2, 9280, 1, 0, 0, 1),
(901312, -1, 901301, 38, 901311, 0, 0),
(901315, 2, 9282, 1, 0, 0, 1),
(901316, -1, 901301, 39, 901315, 0, 0),
(901319, 2, 9281, 1, 0, 0, 1),
(901320, -1, 901301, 40, 901319, 0, 0),
(901323, 2, 9316, 1, 0, 0, 1),
(901324, -1, 901301, 41, 901323, 0, 0),
(901330, -1, 901324, 901306, 0, 0, 0),
(901331, -1, 901302, 901306, 0, 0, 0),
(901342, 36, 799860, 0, 0, 0, 0),
(10901348, -1, 230121, 43001, 10289330, 0, 0),
(901354, 25, 5, 100, 0, 0, 0),
(901355, -1, 999, 901354, 0, 0, 0),
(901356, -2, 230130, 901355, 0, 0, 0),
(901360, 36, 785050, 0, 0, 0, 0),
(901361, 9, 2904, 1, 0, 0, 1),
(901362, -2, 230126, 901361, 0, 0, 0),
(901363, 25, 4, 100, 2904, 0, 0),
(901364, -1, 999, 901363, 0, 0, 0),
(901365, -2, 230130, 901364, 0, 0, 0),
(901366, 54, -391, 42, -155, 11, 2),
(901367, 54, -331, -3, -153, 11, 2),
(901368, 54, -391, 42, -155, 11, 0),
(901369, 20, 7897, 10, 0, 0, 2),
(901370, 20, 7897, 300, 0, 0, 3),
(901371, -2, 901369, 901370, 0, 0, 0),
(901382, -1, 230000, 800010, 0, 0, 0);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(329002, 34, 0, 0, 0, 0, 0),
(289329, 34, 0, 2, 0, 0, 0),
(10289330, -2, 329002, 289329, 0, 0, 0),
(822002, 34, 0, 1, 0, 0, 0),
(10035004, -1, 43001, 822002, 0, 0, 0),
(800010, 55, 0, 0, 0, 0, 0);

DELETE FROM `broadcast_text` WHERE `entry` IN (799100, 799101, 799102, 799103, 799104, 799105, 799106, 799108, 799109, 799110, 799111, 799112, 799113, 799114, 799115, 799116, 799117, 799118, 799119, 799120, 799121, 799122, 799123, 799124, 799125, 799126, 799127, 799140, 799141, 799142, 799143, 799144, 799150, 799151);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(799100, 'With your help, I can evaluate these tunnels.', 'With your help, I can evaluate these tunnels.', 0, 0, 0, 1, 0, 0, 0, 0, 0),
(799101, 'Let''s see if we can find out where these Troggs are coming from.... and put a stop to the invasion!', 'Let''s see if we can find out where these Troggs are coming from.... and put a stop to the invasion!', 0, 0, 0, 1, 0, 0, 0, 0, 0),
(799102, 'Such devastation... what a horrible mess...', 'Such devastation... what a horrible mess...', 0, 0, 0, 5, 0, 0, 0, 0, 0),
(799103, 'It''s quiet here....', 'It''s quiet here....', 0, 0, 0, 1, 0, 0, 0, 0, 0),
(799104, '...too quiet.', '...too quiet.', 0, 0, 0, 1, 0, 0, 0, 0, 0),
(799105, 'Look! Over there at the tunnel wall!', 'Look! Over there at the tunnel wall!', 0, 0, 0, 25, 0, 0, 0, 0, 0),
(799106, 'Trogg incursion! Defend me while I blast the hole closed!', 'Trogg incursion! Defend me while I blast the hole closed!', 0, 0, 0, 5, 0, 0, 0, 0, 0),
(799108, 'I don''t think one charge is going to cut it. Keep fending them off!', 'I don''t think one charge is going to cut it. Keep fending them off!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(799109, 'The charges are set. Get back before they blow!', 'The charges are set. Get back before they blow!', 0, 0, 0, 5, 0, 0, 0, 0, 0),
(799110, 'Incoming blast in 10 seconds!', 'Incoming blast in 10 seconds!', 1, 0, 0, 5, 0, 0, 0, 0, 0),
(799111, 'Incoming blast in 5 seconds. Clear the tunnel! Stay back!', 'Incoming blast in 5 seconds. Clear the tunnel! Stay back!', 1, 0, 0, 5, 0, 0, 0, 0, 0),
(799112, 'FIRE IN THE HOLE!', 'FIRE IN THE HOLE!', 1, 0, 0, 25, 0, 0, 0, 0, 0),
(799113, 'Well done! Without your help I would have never been able to thwart that wave of troggs.', 'Well done! Without your help I would have never been able to thwart that wave of troggs.', 0, 0, 0, 4, 0, 0, 0, 0, 0),
(799114, 'Did you hear something?', 'Did you hear something?', 0, 0, 0, 6, 0, 0, 0, 0, 0),
(799115, 'I heard something over there.', 'I heard something over there.', 0, 0, 0, 25, 0, 0, 0, 0, 0),
(799116, 'More troggs! Ward them off as I prepare the explosives!', 'More troggs! Ward them off as I prepare the explosives!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(799117, 'The final charge is set. Stand back!', 'The final charge is set. Stand back!', 0, 0, 0, 1, 0, 0, 0, 0, 0),
(799118, '10 seconds to blast! Stand back!!!', '10 seconds to blast! Stand back!!!', 1, 0, 0, 5, 0, 0, 0, 0, 0),
(799119, '5 seconds until detonation!!!!!', '5 seconds until detonation!!!!!', 1, 0, 0, 5, 0, 0, 0, 0, 0),
(799123, 'We come from below! You can never stop us!', 'We come from below! You can never stop us!', 1, 0, 0, 1, 0, 0, 0, 0, 0),
(799150, 'Get this, $n off of me!', 'Get this, $n off of me!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(799151, '$n attacking! Help!', '$n attacking! Help!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(799120, 'Nice work! I''ll set off the charges to prevent any more troggs from making it to the surface.', 'Nice work! I''ll set off the charges to prevent any more troggs from making it to the surface.', 0, 0, 0, 1, 0, 0, 0, 0, 0),
(799121, 'FIRE IN THE HOLE!', 'FIRE IN THE HOLE!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(799122, 'Superb! Because of your help, my people stand a chance of re-taking our beloved city. Three cheers to you!', 'Superb! Because of your help, my people stand a chance of re-taking our beloved city. Three cheers to you!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(799140, 'Get me out of here!', 'Get me out of here!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(799141, 'Self-destruct sequence activated.', 'Self-destruct sequence activated.', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(799142, 'Anti-escape countermeasures activated. Self-destruct in t-minus 20 seconds...', 'Anti-escape countermeasures activated. Self-destruct in t-minus 20 seconds...', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(799143, 'I see the exit! Hurry, hurry!', 'I see the exit! Hurry, hurry!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(799144, 'Thank you for rescuing me! Word of your deed will not go unnoticed. ', 'Thank you for rescuing me! Word of your deed will not go unnoticed. ', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(799124, 'Usurpers! Gnomeregan is mine!', 'Usurpers! Gnomeregan is mine!', 1, 5807, 0, 0, 0, 0, 0, 0, 0),
(799125, 'My machines are the future! They''ll destroy you all! ', 'My machines are the future! They''ll destroy you all! ', 1, 5808, 0, 0, 0, 0, 0, 0, 0),
(799126, 'Explosions! MORE explosions! I''ve got to have more explosions! ', 'Explosions! MORE explosions! I''ve got to have more explosions! ', 1, 5809, 0, 0, 0, 0, 0, 0, 0),
(799127, '...and stay dead! He got served', '...and stay dead! He got served', 1, 5810, 0, 0, 0, 0, 0, 0, 0);

-- Existing rows taken away: the restore puts them back.
DELETE FROM `creature_ai_events` WHERE `id` = 780001;
DELETE FROM `creature_ai_scripts` WHERE `id` = 780001;
DELETE FROM `creature_ai_events` WHERE `id` = 780002;
DELETE FROM `creature_ai_scripts` WHERE `id` = 780002;
DELETE FROM `creature_ai_events` WHERE `id` = 780003;
DELETE FROM `creature_ai_scripts` WHERE `id` = 780003;
DELETE FROM `creature_ai_events` WHERE `id` = 780004;
DELETE FROM `creature_ai_scripts` WHERE `id` = 780004;
DELETE FROM `creature_ai_events` WHERE `id` = 780005;
DELETE FROM `creature_ai_scripts` WHERE `id` = 780005;
DELETE FROM `creature_ai_events` WHERE `id` = 780006;
DELETE FROM `creature_ai_scripts` WHERE `id` = 780006;
DELETE FROM `creature_ai_events` WHERE `id` IN (780007, 780008, 780009, 780010, 780011, 780012, 780013, 780014, 780015, 780016, 780017, 780018, 780019, 780020, 780021, 785001, 785002, 785003, 785004, 785005, 785006, 799801, 799802, 799803, 799804, 799805, 799811, 799812, 799813, 799814, 799815, 799816, 799817, 799818, 799820, 799821, 799822, 799823, 799824, 799825, 799826);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(799811, 7998, 901342, 29, 0, 100, 1, 2, 3, 0, 0, 799811, 0, 0, 'Blastmaster Emi Shortfuse - waypoint 4 reached: its chain (trt B306)'),
(799812, 7998, 901342, 29, 0, 100, 1, 2, 8, 0, 0, 799812, 0, 0, 'Blastmaster Emi Shortfuse - waypoint 9 reached: its chain (trt B306)'),
(799813, 7998, 901342, 29, 0, 100, 1, 2, 10, 0, 0, 799813, 0, 0, 'Blastmaster Emi Shortfuse - waypoint 11 reached: its chain (trt B306)'),
(799814, 7998, 901342, 29, 0, 100, 1, 2, 12, 0, 0, 799814, 0, 0, 'Blastmaster Emi Shortfuse - waypoint 13 reached: its chain (trt B306)'),
(799815, 7998, 901342, 29, 0, 100, 1, 2, 14, 0, 0, 799815, 0, 0, 'Blastmaster Emi Shortfuse - waypoint 15 reached: its chain (trt B306)'),
(799816, 7998, 901342, 29, 0, 100, 1, 2, 15, 0, 0, 799816, 0, 0, 'Blastmaster Emi Shortfuse - waypoint 16 reached: its chain (trt B306)'),
(799817, 7998, 901342, 29, 0, 100, 1, 2, 16, 0, 0, 799817, 0, 0, 'Blastmaster Emi Shortfuse - waypoint 17 reached: its chain (trt B306)'),
(799818, 7998, 901342, 29, 0, 100, 1, 2, 18, 0, 0, 799818, 0, 0, 'Blastmaster Emi Shortfuse - waypoint 19 reached: its chain (trt B306)'),
(799804, 7998, 0, 1, 0, 100, 2176, 0, 0, 0, 0, 799804, 0, 0, 'Blastmaster Emi Shortfuse - the escort check: her player or his group, held in a fight and on the walk back'),
(799805, 7998, 0, 6, 0, 100, 0, 0, 0, 0, 0, 799805, 0, 0, 'Blastmaster Emi Shortfuse - died during the escort: it fails at once'),
(799820, 7998, 0, 1, 0, 100, 2176, 0, 0, 0, 0, 799820, 0, 0, 'Blastmaster Emi Shortfuse - the escort sets off (2.5 s after its start, held in a fight and on the walk back)'),
(799821, 7998, 0, 1, 0, 100, 2176, 0, 0, 0, 0, 799821, 0, 0, 'Blastmaster Emi Shortfuse - leaves waypoint 4 (its wait, held in a fight and on the walk back)'),
(799822, 7998, 0, 1, 0, 100, 2176, 0, 0, 0, 0, 799822, 0, 0, 'Blastmaster Emi Shortfuse - leaves waypoint 9 (its wait, held in a fight and on the walk back)'),
(799823, 7998, 0, 1, 0, 100, 2176, 0, 0, 0, 0, 799823, 0, 0, 'Blastmaster Emi Shortfuse - leaves waypoint 11 (its wait, held in a fight and on the walk back)'),
(799824, 7998, 0, 1, 0, 100, 2176, 0, 0, 0, 0, 799824, 0, 0, 'Blastmaster Emi Shortfuse - leaves waypoint 13 (its wait, held in a fight and on the walk back)'),
(799825, 7998, 0, 1, 0, 100, 2176, 0, 0, 0, 0, 799825, 0, 0, 'Blastmaster Emi Shortfuse - leaves waypoint 16 (its wait, held in a fight and on the walk back)'),
(799826, 7998, 0, 1, 0, 100, 2176, 0, 0, 0, 0, 799826, 0, 0, 'Blastmaster Emi Shortfuse - leaves waypoint 17 (its wait, held in a fight and on the walk back)'),
(799801, 7998, 230121, 11, 0, 100, 1, 0, 0, 0, 0, 799801, 0, 0, 'Blastmaster Emi Shortfuse - spawned: no gossip once Grubbis is down (trt B306)'),
(799802, 7998, 901342, 4, 0, 33, 0, 0, 0, 0, 0, 799802, 0, 0, 'Blastmaster Emi Shortfuse - in a fight: a 1 in 3 chance of a line (trt B306)'),
(799803, 7998, 901342, 25, 0, 100, 1, 7361, 0, 0, 0, 799803, 0, 0, 'Blastmaster Emi Shortfuse - Grubbis is dead: the finish (trt B306)'),
(785001, 7850, 230121, 11, 0, 100, 1, 0, 0, 0, 0, 785001, 0, 0, 'Kernobee - spawned: lies as dead, immune to NPCs (trt B306)'),
(785002, 7850, 901360, 1, 268435453, 100, 1, 500, 500, 500, 500, 785002, 0, 0, 'Kernobee - every half second while he waits: the bomb is near (trt B306)'),
(785003, 7850, 901360, 1, 268435443, 100, 1, 500, 500, 500, 500, 785003, 0, 0, 'Kernobee - every half second: the bomb sees the end (trt B306)'),
(785004, 7850, 901360, 1, 268435435, 100, 1, 500, 500, 500, 500, 785004, 0, 0, 'Kernobee - every half second: he sees the end (trt B306)'),
(785005, 7850, 901360, 1, 268435415, 100, 1, 500, 500, 500, 500, 785005, 0, 0, 'Kernobee - every half second: he is at the end (trt B306)'),
(785006, 7850, 901360, 1, 268435443, 100, 1, 300000, 300000, 300000, 300000, 785006, 0, 0, 'Kernobee - five minutes since the bomb came: it explodes (trt B306)'),
(780007, 7800, 230121, 4, 0, 100, 0, 0, 0, 0, 0, 780007, 0, 0, 'Mekgineer Thermaplugg - aggro: the yell, the slot, the door locked (trt B306)'),
(780008, 7800, 230121, 0, 268435454, 100, 9, 17000, 20000, 17000, 20000, 780008, 0, 0, 'Mekgineer Thermaplugg - Knock Away every 17-20 s (trt B306)'),
(780009, 7800, 230121, 2, 0, 100, 0, 49, 0, 0, 0, 780009, 0, 0, 'Mekgineer Thermaplugg - below 50 %: the second phase (trt B306)'),
(780010, 7800, 230121, 0, 268435453, 100, 9, 1000, 20000, 12000, 12000, 780010, 0, 0, 'Mekgineer Thermaplugg - the area Knock Away every 12 s (second phase) (trt B306)'),
(780011, 7800, 230121, 0, 268435454, 100, 9, 10000, 15000, 12000, 17000, 780011, 0, 0, 'Mekgineer Thermaplugg - Activate Bomb (the first phase) (trt B306)'),
(780012, 7800, 230121, 0, 268435453, 100, 9, 1000, 17000, 6000, 12000, 780012, 0, 0, 'Mekgineer Thermaplugg - Activate Bomb (the second phase) (trt B306)'),
(780016, 7800, 230121, 0, 0, 100, 1, 10000, 25000, 10000, 25000, 780016, 0, 0, 'Mekgineer Thermaplugg - bomb face 0: a bomb every 10-25 s while lit (trt B306)'),
(780017, 7800, 230121, 0, 0, 100, 1, 10000, 25000, 10000, 25000, 780017, 0, 0, 'Mekgineer Thermaplugg - bomb face 1: a bomb every 10-25 s while lit (trt B306)'),
(780018, 7800, 230121, 0, 0, 100, 1, 10000, 25000, 10000, 25000, 780018, 0, 0, 'Mekgineer Thermaplugg - bomb face 2: a bomb every 10-25 s while lit (trt B306)'),
(780019, 7800, 230121, 0, 0, 100, 1, 10000, 25000, 10000, 25000, 780019, 0, 0, 'Mekgineer Thermaplugg - bomb face 3: a bomb every 10-25 s while lit (trt B306)'),
(780020, 7800, 230121, 0, 0, 100, 1, 10000, 25000, 10000, 25000, 780020, 0, 0, 'Mekgineer Thermaplugg - bomb face 4: a bomb every 10-25 s while lit (trt B306)'),
(780021, 7800, 230121, 0, 0, 100, 1, 10000, 25000, 10000, 25000, 780021, 0, 0, 'Mekgineer Thermaplugg - bomb face 5: a bomb every 10-25 s while lit (trt B306)'),
(780013, 7800, 230121, 5, 0, 100, 1, 0, 0, 1, 0, 780013, 0, 0, 'Mekgineer Thermaplugg - a player killed: the yell (trt B306)'),
(780014, 7800, 230121, 6, 0, 100, 0, 0, 0, 0, 0, 780014, 0, 0, 'Mekgineer Thermaplugg - dead: the slot, the door, the faces (trt B306)'),
(780015, 7800, 230121, 21, 0, 100, 0, 0, 0, 0, 0, 780015, 0, 0, 'Mekgineer Thermaplugg - home again: the slot, the door, the faces, the bombs (trt B306)');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (780007, 780008, 780009, 780010, 780011, 780012, 780013, 780014, 780015, 780016, 780017, 780018, 780019, 780020, 780021, 785001, 785002, 785003, 785004, 785005, 785006, 799801, 799802, 799803, 799804, 799805, 799811, 799812, 799813, 799814, 799815, 799816, 799817, 799818, 799820, 799821, 799822, 799823, 799824, 799825, 799826);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(799811, 0, 0, 39, 799841, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'waypoint 4 reached (trt B306)'),
(799812, 0, 0, 39, 799842, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'waypoint 9 reached (trt B306)'),
(799813, 0, 0, 39, 799843, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'waypoint 11 reached (trt B306)'),
(799814, 0, 0, 39, 799844, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'waypoint 13 reached (trt B306)'),
(799815, 0, 0, 39, 799845, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'waypoint 15 reached (trt B306)'),
(799816, 0, 0, 39, 799846, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'waypoint 16 reached (trt B306)'),
(799817, 0, 0, 39, 799847, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'waypoint 17 reached (trt B306)'),
(799818, 0, 0, 39, 799848, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'waypoint 19 reached (trt B306)'),
(799804, 0, 0, 32, 409407, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort is over: no check'),
(799804, 0, 1, 62, 799860, 0, 0, 0, 799860, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901354, 'the escort fails: her player, or every online member of his group, dead or past 100 yd'),
(799804, 0, 2, 115, 799804, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next check in 5 s'),
(799805, 0, 0, 62, 799860, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'the escort fails (its failure script 799850)'),
(799820, 0, 0, 60, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'the escort walks from the first point'),
(799821, 0, 0, 60, 2, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'leaves waypoint 4 for 5'),
(799822, 0, 0, 60, 2, 9, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'leaves waypoint 9 for 10'),
(799822, 0, 1, 80, 0, 0, 0, 0, 17633, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'the southern cave-in opens as she leaves (WaypointStart 10)'),
(799823, 0, 0, 60, 2, 11, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'leaves waypoint 11 for 12'),
(799823, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 799108, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - CHARGE_1 as she leaves (WaypointStart 12)'),
(799824, 0, 0, 60, 2, 13, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'leaves waypoint 13 for 14'),
(799825, 0, 0, 60, 2, 16, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'leaves waypoint 16 for 17'),
(799826, 0, 0, 60, 2, 17, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'leaves waypoint 17 for 18'),
(799801, 0, 0, 4, 147, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10070024, 'no npc flags (Grubbis is down: slot 0 = 3) (trt B306)'),
(799802, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 799150, 799151, 0, 0, 0, 0, 0, 0, 0, 'Blastmaster Emi Shortfuse - one of AGGRO_1, AGGRO_2 at the attacker (trt B306)'),
(799803, 0, 0, 39, 799849, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grubbis died (trt B306)'),
(785001, 0, 0, 28, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dead (the constructor and QuestReset) (trt B306)'),
(785001, 0, 1, 4, 46, 512, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'immune to NPCs (JustRespawned) (trt B306)'),
(785002, 0, 0, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 901371, 'phase 2: he follows (trt B306)'),
(785002, 0, 1, 39, 901342, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 901371, 'the bomb is within 10 yd (or gone): he walks and follows (trt B306)'),
(785003, 0, 0, 44, 2, 1, 0, 0, 30134, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901368, 'the fuse is lit (phase +2) (trt B306)'),
(785003, 0, 1, 39, 901343, 0, 0, 0, 30134, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 901368, 'the bomb is within 11 yd of the spot (trt B306)'),
(785004, 0, 0, 44, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 901366, 'he has seen the end (phase +1) (trt B306)'),
(785004, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 799143, 0, 0, 0, 0, 0, 0, 0, 901366, 'Kernobee - "I can see the end!" (trt B306)'),
(785005, 0, 0, 44, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 901367, 'phase 6: no other rule runs (trt B306)'),
(785005, 0, 1, 39, 901345, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 901367, 'he is within 11 yd of the end (trt B306)'),
(785006, 0, 0, 44, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 6: no other rule runs (trt B306)'),
(785006, 0, 1, 39, 901346, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the bomb explodes (trt B306)'),
(780007, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 799124, 0, 0, 0, 0, 0, 0, 0, 0, 'Mekgineer Thermaplugg - AGGRO (trt B306)'),
(780007, 0, 1, 37, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'in progress (1 = 1) (trt B306)'),
(780007, 0, 2, 4, 9, 2, 1, 0, 6910, 0, 12, 2, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'the Final Chamber door locked (trt B306)'),
(780007, 0, 3, 87, 0, 0, 0, 0, 6910, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'the Final Chamber door shuts if a door use opened it (trt B306)'),
(780007, 0, 4, 80, 0, 0, 0, 0, 11994, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'bomb face 2 lit at once (trt B306)'),
(780007, 0, 5, 39, 901380, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'its first bomb in 3 s (trt B306)'),
(780008, 0, 0, 15, 10101, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Knock Away on the victim (trt B306)'),
(780009, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 799125, 0, 0, 0, 0, 0, 0, 0, 0, 'Mekgineer Thermaplugg - PHASE (trt B306)'),
(780009, 0, 1, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 1: the second phase (trt B306)'),
(780010, 0, 0, 15, 11130, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Knock Away on every enemy near (11130, on himself) (trt B306)'),
(780011, 0, 0, 15, 11511, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Activate Bomb (11511) on himself (trt B306)'),
(780011, 0, 1, 39, 901370, 901371, 0, 0, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a face lit: one of two halves of the six, each as likely (trt B306)'),
(780011, 0, 2, 39, 901378, 0, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 'one cast in six: the yell (trt B306)'),
(780012, 0, 0, 15, 11795, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Activate Bomb (11795) on himself (trt B306)'),
(780012, 0, 1, 39, 901370, 901371, 0, 0, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a face lit: one of two halves of the six, each as likely (trt B306)'),
(780012, 0, 2, 39, 901378, 0, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 'one cast in six: the yell (trt B306)'),
(780016, 0, 0, 10, 7915, 0, 6, 250, 9593, 0, 12, 0, 4, 901390, -1, 5, -550.7668, 695.9783, -316.2625, 0.0, 800010, 'bomb face 0: a Walking Bomb (35/65 between him and the face) (trt B306)'),
(780017, 0, 0, 10, 7915, 0, 6, 250, 9265, 0, 12, 0, 4, 901391, -1, 5, -523.251, 701.5625, -316.2625, 0.0, 800010, 'bomb face 1: a Walking Bomb (35/65 between him and the face) (trt B306)'),
(780018, 0, 0, 10, 7915, 0, 6, 250, 11994, 0, 12, 0, 4, 901392, -1, 5, -501.6834, 683.6218, -316.2625, 0.0, 800010, 'bomb face 2: a Walking Bomb (35/65 between him and the face) (trt B306)'),
(780019, 0, 0, 10, 7915, 0, 6, 250, 6388, 0, 12, 0, 4, 901393, -1, 5, -502.2957, 655.5294, -316.2625, 0.0, 800010, 'bomb face 3: a Walking Bomb (35/65 between him and the face) (trt B306)'),
(780020, 0, 0, 10, 7915, 0, 6, 250, 6755, 0, 12, 0, 4, 901394, -1, 5, -524.6277, 638.5625, -316.2625, 0.0, 800010, 'bomb face 4: a Walking Bomb (35/65 between him and the face) (trt B306)'),
(780021, 0, 0, 10, 7915, 0, 6, 250, 28327, 0, 12, 0, 4, 901395, -1, 5, -551.8881, 645.461, -316.2625, 0.0, 800010, 'bomb face 5: a Walking Bomb (35/65 between him and the face) (trt B306)'),
(780013, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 799127, 0, 0, 0, 0, 0, 0, 0, 0, 'Mekgineer Thermaplugg - SLAY (trt B306)'),
(780014, 0, 0, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'done (1 = 3) (trt B306)'),
(780014, 0, 1, 11, 6910, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dead: the Final Chamber door opens (a door use: it stays open) (trt B306)'),
(780014, 0, 2, 4, 9, 2, 2, 0, 6910, 0, 12, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dead: the door loses its lock (trt B306)'),
(780014, 0, 3, 80, 1, 0, 0, 0, 9593, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dead: bomb face 0 dark (trt B306)'),
(780014, 0, 4, 80, 1, 0, 0, 0, 9265, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dead: bomb face 1 dark (trt B306)'),
(780014, 0, 5, 80, 1, 0, 0, 0, 11994, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dead: bomb face 2 dark (trt B306)'),
(780014, 0, 6, 80, 1, 0, 0, 0, 6388, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dead: bomb face 3 dark (trt B306)'),
(780014, 0, 7, 80, 1, 0, 0, 0, 6755, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dead: bomb face 4 dark (trt B306)'),
(780014, 0, 8, 80, 1, 0, 0, 0, 28327, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dead: bomb face 5 dark (trt B306)'),
(780014, 0, 9, 68, 901379, 2, 7915, 250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the walking bombs go (as at home; GN2 item 12) (trt B306)'),
(780015, 0, 0, 37, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'failed (1 = 2) (trt B306)'),
(780015, 0, 1, 11, 6910, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home: the Final Chamber door opens (a door use: it stays open) (trt B306)'),
(780015, 0, 2, 4, 9, 2, 2, 0, 6910, 0, 12, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home: the door loses its lock (trt B306)'),
(780015, 0, 3, 80, 1, 0, 0, 0, 9593, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home: bomb face 0 dark (trt B306)'),
(780015, 0, 4, 80, 1, 0, 0, 0, 9265, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home: bomb face 1 dark (trt B306)'),
(780015, 0, 5, 80, 1, 0, 0, 0, 11994, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home: bomb face 2 dark (trt B306)'),
(780015, 0, 6, 80, 1, 0, 0, 0, 6388, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home: bomb face 3 dark (trt B306)'),
(780015, 0, 7, 80, 1, 0, 0, 0, 6755, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home: bomb face 4 dark (trt B306)'),
(780015, 0, 8, 80, 1, 0, 0, 0, 28327, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home: bomb face 5 dark (trt B306)'),
(780015, 0, 9, 68, 901379, 2, 7915, 250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the walking bombs go (trt B306)'),
(780015, 0, 10, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0: the first phase again (trt B306)');

DELETE FROM `generic_scripts` WHERE `id` IN (785041, 785042, 785043, 799840, 799841, 799842, 799843, 799844, 799845, 799846, 799847, 799848, 799849, 799850, 799851, 799852, 799853, 799854, 799855, 799856, 799857, 799870, 799871, 799872, 799873, 799874, 799875, 799876, 799877, 799878, 799879, 901340, 901341, 901342, 901343, 901344, 901345, 901346, 901370, 901371, 901372, 901373, 901374, 901375, 901376, 901377, 901378, 901379, 901380, 901390, 901391, 901392, 901393, 901394, 901395);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(799851, 0, 0, 63, 799860, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a group member joins the escort (trt B306)'),
(799840, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799100, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - "Okay, I''ll try to hold them..." (trt B306)'),
(799840, 1, 1, 22, 113, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'faction 113 (escort, neutral, passive), back at her respawn (trt B306)'),
(799840, 1, 2, 4, 147, 1, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'no npc flags while she walks (trt B306)'),
(799840, 1, 3, 25, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'walks (trt B306)'),
(799840, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799101, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - INTRO_1 (trt B306)'),
(799840, 9, 0, 115, 799820, 3000, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'the escort sets off in 3 s, held in a fight and on the walk back (799820)'),
(799840, 9, 1, 115, 799804, 1501, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'the escort check: the first in 1.5 s, then every 5 s (799804)'),
(799841, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 4: stands (idle her only movement, the path dropped) (trt B306)'),
(799841, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 4: home where she stands (an evade walks her back here) (trt B306)'),
(799841, 0, 2, 115, 799821, 5001, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 4: the 5 s wait, held in a fight and on the walk back (799821)'),
(799842, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 9: stands (idle her only movement, the path dropped) (trt B306)'),
(799842, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 9: home where she stands (an evade walks her back here) (trt B306)'),
(799842, 0, 2, 115, 799822, 27001, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 9: the 27 s wait, held in a fight and on the walk back (799822)'),
(799843, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 11: stands (idle her only movement, the path dropped) (trt B306)'),
(799843, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 11: home where she stands (an evade walks her back here) (trt B306)'),
(799843, 0, 2, 115, 799823, 30001, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 11: the 30 s wait, held in a fight and on the walk back (799823)'),
(799844, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 13: stands (idle her only movement, the path dropped) (trt B306)'),
(799844, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 13: home where she stands (an evade walks her back here) (trt B306)'),
(799844, 0, 2, 115, 799824, 25001, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 13: the 25 s wait, held in a fight and on the walk back (799824)'),
(799845, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 15: stands (idle her only movement, the path dropped) (trt B306)'),
(799845, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 15: home where she stands (an evade walks her back here) (trt B306)'),
(799846, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 16: stands (idle her only movement, the path dropped) (trt B306)'),
(799846, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 16: home where she stands (an evade walks her back here) (trt B306)'),
(799846, 0, 2, 115, 799825, 30001, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 16: the 30 s wait, held in a fight and on the walk back (799825)'),
(799847, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 17: stands (idle her only movement, the path dropped) (trt B306)'),
(799847, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 17: home where she stands (an evade walks her back here) (trt B306)'),
(799847, 0, 2, 115, 799826, 23001, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 17: the 23 s wait, held in a fight and on the walk back (799826)'),
(799848, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 19: stands (idle her only movement, the path dropped) (trt B306)'),
(799848, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 19: home where she stands (an evade walks her back here) (trt B306)'),
(799841, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799102, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - INTRO_2 (trt B306)'),
(799842, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799103, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - INTRO_3 (trt B306)'),
(799842, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799104, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - INTRO_4 (trt B306)'),
(799842, 17, 0, 35, 0, 0, 0, 0, 17633, 0, 12, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'faces the cave-in (trt B306)'),
(799842, 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799105, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - LOOK_1 (trt B306)'),
(799842, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799106, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - HEAR_1 (trt B306)'),
(799842, 26, 0, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799853, -1, 7, -566.8114, -111.7036, -151.1891, 5.986479, 901342, 'pack 1: a Ambusher (trt B306)'),
(799842, 26, 1, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799853, -1, 7, -568.5875, -113.7559, -151.1869, 0.06981317, 901342, 'pack 1: a Ambusher (trt B306)'),
(799842, 26, 2, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799853, -1, 7, -570.2333, -116.8126, -151.2272, 0.296706, 901342, 'pack 1: a Ambusher (trt B306)'),
(799842, 26, 3, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799853, -1, 7, -550.6331, -108.7592, -153.965, 0.8901179, 901342, 'pack 1: a Ambusher (trt B306)'),
(799842, 26, 4, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799853, -1, 7, -558.9717, -115.0669, -151.8799, 0.5235988, 901342, 'pack 1: a Ambusher (trt B306)'),
(799842, 26, 5, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799853, -1, 7, -556.6719, -112.0526, -152.8255, 0.4886922, 901342, 'pack 1: a Ambusher (trt B306)'),
(799842, 26, 6, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799853, -1, 7, -552.6419, -113.4385, -153.0727, 0.8028514, 901342, 'pack 1: a Ambusher (trt B306)'),
(799842, 26, 7, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799853, -1, 7, -549.1248, -112.1469, -153.7987, 0.7504916, 901342, 'pack 1: a Ambusher (trt B306)'),
(799842, 26, 8, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799853, -1, 7, -546.7435, -112.3051, -154.2225, 0.9250245, 901342, 'pack 1: a Ambusher (trt B306)'),
(799842, 26, 9, 43, 0, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'passive: no chasing (trt B306)'),
(799842, 26, 10, 42, 0, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'passive: no swing (trt B306)'),
(799843, 0, 3, 1, 69, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'works on the charge (emote 69) (trt B306)'),
(799843, 0, 4, 113, 799876, 15000, 15000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 11: pack 2 and charge 1 in 15 s (799876)'),
(799876, 0, 0, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799853, -1, 7, -571.4071, -108.7721, -150.6547, 5.480334, 901342, 'pack 2: a Ambusher'),
(799876, 0, 1, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799853, -1, 7, -573.797, -106.5265, -150.4106, 5.550147, 901342, 'pack 2: a Ambusher'),
(799876, 0, 2, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799853, -1, 7, -576.3784, -108.0483, -150.4227, 5.585053, 901342, 'pack 2: a Ambusher'),
(799876, 0, 3, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799853, -1, 7, -576.697, -111.7413, -150.6484, 5.759586, 901342, 'pack 2: a Ambusher'),
(799876, 0, 4, 9, 3997159, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'explosive charge 1 appears (an hour)'),
(799876, 0, 5, 1, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'stops working (emote 0)'),
(799844, 0, 3, 1, 69, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'works on the charge (emote 69) (trt B306)'),
(799844, 0, 4, 113, 799877, 10000, 10000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 13: pack 3 and charge 2 in 10 s (799877)'),
(799877, 0, 0, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799853, -1, 7, -571.3161, -114.4412, -151.0931, 6.021386, 901342, 'pack 3: a Ambusher'),
(799877, 0, 1, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799853, -1, 7, -570.3127, -111.7964, -151.04, 2.042035, 901342, 'pack 3: a Ambusher'),
(799877, 0, 2, 9, 3997160, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'explosive charge 2 appears (an hour)'),
(799877, 0, 3, 1, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'stops working (emote 0)'),
(799877, 0, 4, 43, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'fights and chases again'),
(799877, 0, 5, 42, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'swings again'),
(799877, 11, 0, 35, 0, 0, 0, 0, 799860, 0, 21, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'faces the player'),
(799877, 11, 1, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799109, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - CHARGE_2'),
(799845, 0, 2, 35, 0, 0, 0, 0, 17633, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'faces the cave-in (trt B306)'),
(799845, 0, 3, 0, 1, 0, 0, 0, 0, 0, 0, 16, 799110, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - BLOW_1_10 (trt B306)'),
(799845, 5, 0, 0, 1, 0, 0, 0, 0, 0, 0, 144, 799111, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - BLOW_1_5 (trt B306)'),
(799845, 10, 0, 0, 1, 0, 0, 0, 0, 0, 0, 144, 799112, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - BLOW_1 (trt B306)'),
(799845, 11, 0, 15, 12159, 0, 0, 0, 0, 0, 0, 148, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'the southern explosion (12159) (trt B306)'),
(799845, 12, 0, 80, 1, 0, 0, 0, 17633, 0, 12, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'the southern cave-in shuts (trt B306)'),
(799845, 12, 1, 13, 0, 0, 0, 0, 3997159, 0, 12, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'explosive charge 1 goes off (trt B306)'),
(799845, 12, 2, 13, 0, 0, 0, 0, 3997160, 0, 12, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'explosive charge 2 goes off (trt B306)'),
(799845, 17, 0, 1, 4, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'cheers (emote 4) (trt B306)'),
(799845, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799113, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - FINISH_1 (trt B306)'),
(799845, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799114, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - LOOK_2 (trt B306)'),
(799845, 32, 0, 35, 0, 0, 0, 0, 6447, 0, 12, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'faces the cave-in (trt B306)'),
(799845, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799115, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - HEAR_2 (trt B306)'),
(799845, 43, 0, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799854, -1, 7, -474.5954, -104.074, -146.0483, 2.338741, 901342, 'pack 4: a Ambusher (trt B306)'),
(799845, 43, 1, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799854, -1, 7, -477.9396, -108.6563, -145.7394, 1.553343, 901342, 'pack 4: a Ambusher (trt B306)'),
(799845, 43, 2, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799854, -1, 7, -475.6625, -97.12168, -146.5959, 1.291544, 901342, 'pack 4: a Ambusher (trt B306)'),
(799845, 43, 3, 10, 6207, 0, 0, 0, 0, 0, 0, 144, 0, 799854, -1, 7, -480.5233, -88.40702, -146.3772, 3.001966, 901342, 'pack 4: a Ambusher (trt B306)'),
(799845, 43, 4, 43, 0, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'passive: no chasing (trt B306)'),
(799845, 43, 5, 42, 0, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'passive: no swing (trt B306)'),
(799845, 43, 6, 113, 799857, 1, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 15: she leaves on the next update (799857)'),
(799857, 0, 0, 60, 2, 15, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'leaves waypoint 15 for 16'),
(799857, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799116, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - CHARGE_3 as she leaves (WaypointStart 16)'),
(799857, 0, 2, 80, 0, 0, 0, 0, 6447, 0, 12, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'the northern cave-in opens as she leaves (WaypointStart 16)'),
(799846, 0, 3, 1, 69, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'works on the charge (emote 69) (trt B306)'),
(799846, 0, 4, 113, 799878, 15000, 15000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 16: pack 5 and charge 3 in 15 s (799878)'),
(799878, 0, 0, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799854, -1, 7, -474.2943, -105.2212, -145.9747, 2.251475, 901342, 'pack 5: a Ambusher'),
(799878, 0, 1, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799854, -1, 7, -481.1831, -101.4225, -146.377, 2.146755, 901342, 'pack 5: a Ambusher'),
(799878, 0, 2, 10, 6206, 0, 0, 0, 0, 0, 0, 16, 0, 799854, -1, 7, -475.0871, -100.016, -146.4382, 2.303835, 901342, 'pack 5: a Burrower'),
(799878, 0, 3, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799854, -1, 7, -478.8562, -106.9321, -145.8533, 1.658063, 901342, 'pack 5: a Ambusher'),
(799878, 0, 4, 9, 3997157, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'explosive charge 3 appears (an hour)'),
(799878, 0, 5, 1, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'stops working (emote 0)'),
(799847, 0, 3, 1, 69, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'works on the charge (emote 69) (trt B306)'),
(799847, 0, 4, 113, 799879, 10000, 10000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'waypoint 17: pack 6 and charge 4 in 10 s (799879)'),
(799879, 0, 0, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799854, -1, 7, -473.8762, -107.4022, -145.838, 2.024582, 901342, 'pack 6: a Ambusher'),
(799879, 0, 1, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799854, -1, 7, -490.5134, -92.72843, -148.0954, 3.054326, 901342, 'pack 6: a Ambusher'),
(799879, 0, 2, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799854, -1, 7, -491.401, -88.25341, -148.0358, 3.560472, 901342, 'pack 6: a Ambusher'),
(799879, 0, 3, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799854, -1, 7, -479.1431, -106.227, -145.9097, 1.727876, 901342, 'pack 6: a Ambusher'),
(799879, 0, 4, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799854, -1, 7, -475.3185, -101.4804, -146.2717, 2.234021, 901342, 'pack 6: a Ambusher'),
(799879, 0, 5, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799854, -1, 7, -485.1559, -89.57419, -146.9299, 3.071779, 901342, 'pack 6: a Ambusher'),
(799879, 0, 6, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799854, -1, 7, -482.2516, -96.80614, -146.6596, 2.303835, 901342, 'pack 6: a Ambusher'),
(799879, 0, 7, 10, 6207, 0, 0, 0, 0, 0, 0, 16, 0, 799854, -1, 7, -477.9874, -92.82047, -146.6944, 3.124139, 901342, 'pack 6: a Ambusher'),
(799879, 0, 8, 9, 3997158, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'explosive charge 4 appears (an hour)'),
(799879, 0, 9, 1, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'stops working (emote 0)'),
(799879, 0, 10, 43, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'fights and chases again'),
(799879, 0, 11, 42, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'swings again'),
(799879, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799117, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - CHARGE_4'),
(799848, 2, 0, 35, 0, 0, 0, 0, 6447, 0, 12, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'faces the cave-in (trt B306)'),
(799848, 2, 1, 0, 1, 0, 0, 0, 0, 0, 0, 144, 799118, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - BLOW_2_10 (trt B306)'),
(799848, 7, 0, 0, 1, 0, 0, 0, 0, 0, 0, 144, 799119, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - BLOW_2_5 (trt B306)'),
(799848, 8, 0, 10, 7361, 0, 0, 0, 0, 0, 0, 144, 0, 799855, -1, 7, -476.3761, -108.1901, -145.7763, 1.919862, 901342, 'pack 7: Grubbis (trt B306)'),
(799848, 8, 1, 10, 6215, 0, 0, 0, 0, 0, 0, 144, 0, 799856, -1, 7, -473.1326, -103.0901, -146.1155, 2.042035, 901342, 'pack 7: Chomper (trt B306)'),
(799853, 0, 0, 63, 799860, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 799852, 0, 0, 0, 0, 901342, 'joins the escort: despawned at its failure (her guid list) (trt B306)'),
(799853, 0, 1, 3, 2, 0, 1, 3, 17633, 0, 12, 16, 1, 0, 0, 0, 2.0, 0, 0, 0.0, 0, 'walks to a point 2 yd from the southern cave-in (point 1, pathfinding, a random angle) (trt B306)'),
(799854, 0, 0, 63, 799860, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 799852, 0, 0, 0, 0, 901342, 'joins the escort: despawned at its failure (her guid list) (trt B306)'),
(799854, 0, 1, 3, 2, 0, 1, 3, 6447, 0, 12, 16, 1, 0, 0, 0, 2.0, 0, 0, 0.0, 0, 'walks to a point 2 yd from the northern cave-in (point 1, pathfinding, a random angle) (trt B306)'),
(799855, 0, 0, 63, 799860, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 799852, 0, 0, 0, 0, 901342, 'joins the escort: despawned at its failure (her guid list) (trt B306)'),
(799855, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 16, 799123, 0, 0, 0, 0, 0, 0, 0, 0, 'Grubbis - "We come from below! You can never stop us!" as he is summoned (trt B306)'),
(799856, 0, 0, 63, 799860, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 799852, 0, 0, 0, 0, 901342, 'joins the escort: despawned at its failure (her guid list) (trt B306)'),
(799856, 0, 1, 78, 3, 0, 0, 0, 7361, 10, 8, 16, 0, 0, 0, 0, 3.0, 0, 0, 2.4549, 0, 'joins Grubbis'' group at 3 yd (formation move, aggro together) (trt B306)'),
(799852, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the summon goes: the escort failed (trt B306)'),
(799849, 0, 0, 37, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'Grubbis done (0 = 3) (trt B306)'),
(799849, 1, 0, 35, 0, 0, 0, 0, 6447, 0, 12, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'faces the cave-in (trt B306)'),
(799849, 1, 1, 1, 4, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'cheers (emote 4) (trt B306)'),
(799849, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799120, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - BLOW_SOON (trt B306)'),
(799849, 11, 0, 0, 1, 0, 0, 0, 0, 0, 0, 144, 799121, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - BLOW_2 (trt B306)'),
(799849, 13, 0, 1, 25, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'points (emote 25) (trt B306)'),
(799849, 14, 0, 15, 12158, 0, 0, 0, 0, 0, 0, 148, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'the northern explosion (12158) (trt B306)'),
(799849, 15, 0, 80, 1, 0, 0, 0, 6447, 0, 12, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'the northern cave-in shuts (trt B306)'),
(799849, 15, 1, 13, 0, 0, 0, 0, 3997157, 0, 12, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'explosive charge 3 goes off (trt B306)'),
(799849, 15, 2, 13, 0, 0, 0, 0, 3997158, 0, 12, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'explosive charge 4 goes off (trt B306)'),
(799849, 23, 0, 15, 11542, 0, 0, 0, 0, 0, 0, 148, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'fireworks (11542) (trt B306)'),
(799849, 23, 1, 0, 0, 0, 0, 0, 0, 0, 0, 144, 799122, 0, 0, 0, 0, 0, 0, 0, 901342, 'Blastmaster Emi Shortfuse - FINISH_2 (trt B306)'),
(799849, 23, 2, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'home back at her spawn point (WP17 moved it; the core keeps it into a respawn) (trt B306)'),
(799849, 23, 3, 62, 799860, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 901342, 'the escort ends in success (trt B306)'),
(799849, 23, 4, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort is over (her object data 0 = 0)'),
(799850, 0, 0, 37, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10035004, 'Grubbis failed (0 = 2) unless it is done (trt B306)'),
(799850, 0, 1, 80, 1, 0, 0, 0, 17633, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the southern cave-in shuts (trt B306)'),
(799850, 0, 2, 80, 1, 0, 0, 0, 6447, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the northern cave-in shuts (trt B306)'),
(799850, 0, 3, 13, 0, 0, 0, 0, 3997159, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 124, 'explosive charge 1 is used up if it stands unused (trt B306)'),
(799850, 0, 4, 13, 0, 0, 0, 0, 3997160, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 124, 'explosive charge 2 is used up if it stands unused (trt B306)'),
(799850, 0, 5, 13, 0, 0, 0, 0, 3997157, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 124, 'explosive charge 3 is used up if it stands unused (trt B306)'),
(799850, 0, 6, 13, 0, 0, 0, 0, 3997158, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 124, 'explosive charge 4 is used up if it stands unused (trt B306)'),
(799850, 0, 7, 4, 147, 1, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'her npc flags back (a respawn restores them anyway) (trt B306)'),
(799850, 0, 8, 34, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at her spawn point (her stops moved it; the core keeps it into the respawn) (trt B306)'),
(799850, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'disappears if alive (DisappearAndDie; back at her respawn) (trt B306)'),
(799850, 0, 10, 114, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort is over (her object data 0 = 0)'),
(901340, 0, 0, 63, 785050, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a group member joins the walk (trt B306)'),
(901342, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901360, 'walks (speed influences the follower) (trt B306)'),
(901342, 0, 1, 20, 14, 0, 0, 0, 785050, 0, 21, 16, 0, 0, 0, 0, 2.0, 0, 0, 1.5707964, 901360, 'follows the starter (trt B306)'),
(901343, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18, 799142, 0, 0, 0, 0, 0, 0, 0, 0, 'Alarm-a-bomb 2600 - "I can see the end!" -- the bomb (trt B306)'),
(901343, 0, 1, 39, 901344, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the fuse: twenty seconds (trt B306)'),
(901344, 20, 0, 15, 27745, 2, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 0, 901360, 'the bomb explodes (27745) (trt B306)'),
(901344, 20, 1, 48, 100, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 901360, 'the bomb kills Kernobee (trt B306)'),
(901344, 20, 2, 48, 100, 1, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 0, 901360, 'the bomb kills itself (trt B306)'),
(901344, 21, 0, 48, 100, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 901360, 'the bomb kills Kernobee again (trt B306)'),
(901345, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 799144, 0, 0, 0, 0, 0, 0, 0, 0, 'Kernobee - "We''re finally here!" (trt B306)'),
(901345, 0, 1, 7, 2904, 0, 2, 0, 785050, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A Fine Mess - credit for the group (trt B306)'),
(901345, 0, 2, 62, 785050, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the walk ends in success (trt B306)'),
(901345, 0, 3, 113, 785041, 2500, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kernobee - the bomb explodes in 2.5 s (785041)'),
(901346, 0, 0, 113, 785043, 200, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kernobee - the walk fails in 0.2 s (785043)'),
(901346, 0, 1, 15, 27745, 2, 0, 0, 30134, 0, 9, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the bomb explodes (27745) (trt B306)'),
(785041, 0, 0, 15, 27745, 2, 0, 0, 30134, 0, 9, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Alarm-a-bomb 2600 - explodes (27745)'),
(785041, 0, 1, 113, 785042, 200, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kernobee - he and the bomb go in 0.2 s (785042)'),
(785042, 0, 0, 18, 0, 0, 0, 0, 30134, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Alarm-a-bomb 2600 - gone'),
(785042, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kernobee - gone'),
(785043, 0, 0, 62, 785050, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kernobee - the walk fails: its failure script fails 2904 and takes both away'),
(901341, 0, 0, 70, 2904, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A Fine Mess - failed for the group (trt B306)'),
(901341, 0, 1, 18, 0, 0, 0, 0, 30134, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the bomb is gone (DisappearAndDie) (trt B306)'),
(901341, 0, 2, 4, 147, 2, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'his quest flag back (a respawn restores it anyway) (trt B306)'),
(901341, 0, 3, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0 (trt B306)'),
(901341, 0, 4, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'disappears if alive (back at his respawn) (trt B306)'),
(901380, 3, 0, 10, 7915, 0, 6, 250, 11994, 0, 12, 16, 4, 901392, -1, 5, -501.6834, 683.6218, -316.2625, 0.0, 800010, 'bomb face 2: a Walking Bomb (35/65 between him and the face) (trt B306)'),
(901370, 0, 0, 39, 901372, 901373, 901374, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faces 0, 1 or 2, each as likely (trt B306)'),
(901371, 0, 0, 39, 901375, 901376, 901377, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faces 3, 4 or 5, each as likely (trt B306)'),
(901372, 0, 0, 80, 0, 0, 0, 0, 9593, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'bomb face 0 lit (an already lit face stays) (trt B306)'),
(901373, 0, 0, 80, 0, 0, 0, 0, 9265, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'bomb face 1 lit (an already lit face stays) (trt B306)'),
(901374, 0, 0, 80, 0, 0, 0, 0, 11994, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'bomb face 2 lit (an already lit face stays) (trt B306)'),
(901375, 0, 0, 80, 0, 0, 0, 0, 6388, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'bomb face 3 lit (an already lit face stays) (trt B306)'),
(901376, 0, 0, 80, 0, 0, 0, 0, 6755, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'bomb face 4 lit (an already lit face stays) (trt B306)'),
(901377, 0, 0, 80, 0, 0, 0, 0, 28327, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'bomb face 5 lit (an already lit face stays) (trt B306)'),
(901378, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 799126, 0, 0, 0, 0, 0, 0, 0, 0, 'Mekgineer Thermaplugg - BOMB (trt B306)'),
(901390, 0, 0, 3, 0, 0, 32, 2, 0, 0, 0, 16, 1, 0, 0, 0, -546.8782, 690.8144, -325.185, 0, 0, 'bomb face 0: the bomb falls to its landing point (point 1) (trt B306)'),
(901390, 2, 0, 20, 14, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0.0, 0, 0, 0.0, 0, 'bomb face 0: the bomb follows Thermaplugg (trt B306)'),
(901391, 0, 0, 3, 0, 0, 32, 2, 0, 0, 0, 16, 1, 0, 0, 0, -524.8656, 695.2818, -325.185, 0, 0, 'bomb face 1: the bomb falls to its landing point (point 1) (trt B306)'),
(901391, 2, 0, 20, 14, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0.0, 0, 0, 0.0, 0, 'bomb face 1: the bomb follows Thermaplugg (trt B306)'),
(901392, 0, 0, 3, 0, 0, 32, 2, 0, 0, 0, 16, 1, 0, 0, 0, -507.6115, 680.9292, -325.185, 0, 0, 'bomb face 2: the bomb falls to its landing point (point 1) (trt B306)'),
(901392, 2, 0, 20, 14, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0.0, 0, 0, 0.0, 0, 'bomb face 2: the bomb follows Thermaplugg (trt B306)'),
(901393, 0, 0, 3, 0, 0, 32, 2, 0, 0, 0, 16, 1, 0, 0, 0, -508.1013, 658.4554, -325.185, 0, 0, 'bomb face 3: the bomb falls to its landing point (point 1) (trt B306)'),
(901393, 2, 0, 20, 14, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0.0, 0, 0, 0.0, 0, 'bomb face 3: the bomb follows Thermaplugg (trt B306)'),
(901394, 0, 0, 3, 0, 0, 32, 2, 0, 0, 0, 16, 1, 0, 0, 0, -525.967, 644.8818, -325.185, 0, 0, 'bomb face 4: the bomb falls to its landing point (point 1) (trt B306)'),
(901394, 2, 0, 20, 14, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0.0, 0, 0, 0.0, 0, 'bomb face 4: the bomb follows Thermaplugg (trt B306)'),
(901395, 0, 0, 3, 0, 0, 32, 2, 0, 0, 0, 16, 1, 0, 0, 0, -547.7752, 650.4006, -325.185, 0, 0, 'bomb face 5: the bomb falls to its landing point (point 1) (trt B306)'),
(901395, 2, 0, 20, 14, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0.0, 0, 0, 0.0, 0, 'bomb face 5: the bomb follows Thermaplugg (trt B306)'),
(901379, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the bomb goes (ForcedDespawn) (trt B306)');

DELETE FROM `gameobject_scripts` WHERE `id` IN (6582, 6726, 6748, 11977, 14140, 15766);
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(6582, 0, 0, 80, 1, 0, 0, 0, 9593, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901382, 'Gnome face button 0 - face 0 dark if it is lit (trt B306)'),
(6726, 0, 0, 80, 1, 0, 0, 0, 9265, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901382, 'Gnome face button 1 - face 1 dark if it is lit (trt B306)'),
(6748, 0, 0, 80, 1, 0, 0, 0, 11994, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901382, 'Gnome face button 2 - face 2 dark if it is lit (trt B306)'),
(11977, 0, 0, 80, 1, 0, 0, 0, 6388, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901382, 'Gnome face button 3 - face 3 dark if it is lit (trt B306)'),
(14140, 0, 0, 80, 1, 0, 0, 0, 6755, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901382, 'Gnome face button 4 - face 4 dark if it is lit (trt B306)'),
(15766, 0, 0, 80, 1, 0, 0, 0, 28327, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 901382, 'Gnome face button 5 - face 5 dark if it is lit (trt B306)');

DELETE FROM `gossip_scripts` WHERE `id` IN (799800, 1423451, 1424751, 1424761, 1426961, 1426962);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1423451, 0, 0, 15, 11512, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Matrix Punchograph 142345 - the next access card (11512)'),
(1424751, 0, 0, 15, 11525, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Matrix Punchograph 142475 - the next access card (11525)'),
(1424761, 0, 0, 15, 11528, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Matrix Punchograph 142476 - the next access card (11528)'),
(1426961, 0, 0, 15, 11545, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Matrix Punchograph 142696 - the next access card (11545)'),
(1426962, 0, 0, 15, 4031, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Matrix Punchograph 3005-D - Schematic: Discombobulator Ray'),
(799800, 0, 0, 37, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Grubbis in progress (0 = 1) (trt B306)'),
(799800, 0, 1, 61, 799860, 7200, 0, 6, 0, 0, 0, 0, 0, 0, 230130, 799850, 0, 0, 0, 0, 0, 'the escort: 2 h, fails at her death or when she is gone (her check: 799804), her fight start her home (escort state, no pull)'),
(799800, 0, 2, 90, 799851, 0, 0, 0, 0, 0, 0, 1, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and the group joined to the escort (trt B306)'),
(799800, 0, 3, 39, 799840, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the timeline (trt B306)'),
(799800, 0, 4, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort is running (her object data 0 = 1, read by 409407)');

DELETE FROM `quest_start_scripts` WHERE `id` IN (2904);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(2904, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if his C++ runs (trt B306)'),
(2904, 0, 1, 32, 901360, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if he walks already (trt B306)'),
(2904, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 799140, 0, 0, 0, 0, 0, 0, 0, 0, 'Kernobee - "Let''s do it!" to the player (trt B306)'),
(2904, 0, 3, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stands up (trt B306)'),
(2904, 0, 4, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no longer immune to NPCs (trt B306)'),
(2904, 0, 5, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest flag while he walks (trt B306)'),
(2904, 0, 6, 61, 785050, 7200, 0, 0, 0, 0, 0, 0, 0, 0, 901365, 901341, 0, 0, 0, 0, 0, 'the walk: 2 h, fails with him or his group (trt B306)'),
(2904, 0, 7, 90, 901340, 0, 0, 0, 0, 0, 0, 1, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and the group joined to the walk (trt B306)'),
(2904, 0, 8, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'runs (SetWalk(false)) (trt B306)'),
(2904, 0, 9, 20, 14, 0, 0, 0, 30134, 0, 9, 18, 0, 0, 0, 0, 2.0, 0, 0, 1.5707964, 0, 'the Alarm-a-bomb follows him at 2 yd (trt B306)'),
(2904, 0, 10, 0, 1, 0, 0, 0, 30134, 0, 9, 18, 799141, 0, 0, 0, 0, 0, 0, 0, 0, 'Alarm-a-bomb 2600 - "Sorry boss, wait for me!" -- the bomb (trt B306)'),
(2904, 0, 11, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 1: he waits for the bomb (trt B306)');

DELETE FROM `gossip_menu` WHERE `entry` = 1423450 AND `text_id` = 1643;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1423450, 1643, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1423450 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1423450, 0, 0, 'Acquire Higher Level Access Card', 0, 1, 1, -1, 0, 1423451, 0, 0, NULL, 0, 901312);

DELETE FROM `gossip_menu` WHERE `entry` = 1424750 AND `text_id` = 1647;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1424750, 1647, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1424750 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1424750, 0, 0, 'Acquire Higher Level Access Card', 0, 1, 1, -1, 0, 1424751, 0, 0, NULL, 0, 901316);

DELETE FROM `gossip_menu` WHERE `entry` = 1424760 AND `text_id` = 1649;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1424760, 1649, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1424760 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1424760, 0, 0, 'Acquire Higher Level Access Card', 0, 1, 1, -1, 0, 1424761, 0, 0, NULL, 0, 901320);

DELETE FROM `gossip_menu` WHERE `entry` = 1426960 AND `text_id` = 1651;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1426960, 1651, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1426960 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1426960, 0, 0, 'Acquire Higher Level Access Card', 0, 1, 1, -1, 0, 1426961, 0, 0, NULL, 0, 901324);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1426960 AND `id` = 1;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1426960, 1, 0, 'Use engineering to access hidden schematics!', 0, 1, 1, -1, 0, 1426962, 0, 0, NULL, 0, 901330);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1426960 AND `id` = 2;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1426960, 2, 0, 'Use engineering to access hidden schematics!', 0, 1, 1, -1, 0, 1426962, 0, 0, NULL, 0, 901331);

DELETE FROM `gossip_menu` WHERE `entry` = 799800 AND `text_id` = 1693;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(799800, 1693, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 799800 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(799800, 0, 1, 'I am ready to begin.', 0, 1, 1, -1, 0, 799800, 0, 0, NULL, 0, 10901348);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 1;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 1, -510.13, -132.69, -152.5, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 2;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 2, -511.099, -129.74, -153.845, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 3;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 3, -511.79, -127.476, -155.551, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 4;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 4, -512.969, -124.926, -156.115, 100, 5000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 5;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 5, -513.972, -120.236, -156.116, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 6;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 6, -514.388, -115.19, -156.117, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 7;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 7, -514.304, -111.478, -155.52, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 8;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 8, -514.84, -107.663, -154.893, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 9;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 9, -518.994, -101.416, -154.648, 100, 27000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 10;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 10, -526.998, -98.1488, -155.625, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 11;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 11, -534.569, -105.41, -155.989, 100, 30000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 12;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 12, -535.534, -104.695, -155.971, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 13;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 13, -541.63, -98.6583, -155.858, 100, 25000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 14;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 14, -535.092, -99.9175, -155.974, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 15;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 15, -519.01, -101.51, -154.677, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 16;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 16, -504.466, -97.848, -150.955, 100, 30000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 17;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 17, -506.907, -89.1474, -151.083, 100, 23000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 18;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 18, -512.758, -101.902, -153.198, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 7998 AND `point` = 19;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(7998, 19, -519.988, -124.848, -156.128, 100, 86400000, 0, 0);

UPDATE `gameobject_template` SET `data3` = 1423450 WHERE `entry` = 142345;
UPDATE `gameobject_template` SET `data3` = 1424750 WHERE `entry` = 142475;
UPDATE `gameobject_template` SET `data3` = 1424760 WHERE `entry` = 142476;
UPDATE `gameobject_template` SET `data3` = 1426960 WHERE `entry` = 142696;
UPDATE `quest_template` SET `StartScript` = 2904 WHERE `entry` = 2904;
-- A gameobject's state as it spawns (AC3; the table from ac3_gameobject_spawn_state_whole.sql).
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 6910 AND `ord` = 0;
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(6910, 0, 10070025, 0, 0, 0, 0, 0, 'the Final Chamber door: open as it is created once Thermaplugg is dead');

-- The generic store's slots (AC7; the table from ac7_instance_data_slot.sql).
DELETE FROM `instance_data_slot` WHERE `map` = 90 AND `slot` = 0;
DELETE FROM `instance_data_slot` WHERE `map` = 90 AND `slot` = 1;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(90, 0, 3, 'Grubbis'),
(90, 1, 3, 'Thermaplugg');

