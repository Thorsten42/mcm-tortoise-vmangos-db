-- Ashenvale (map 1): the scripts of mod-zone-ashenvale as rows -- the escorts of Feero Ironhand 4484 (quest 976), Torek
-- 12858 (6544), Muglash 12717 (6641) and Ruul Snowhoof 12818 (6482), and the King of the Foulweald event 6721 at the Foulweald
-- Totem Mound. From fork/1181dev ad8d142a7, with the module's fixes of 8bb8a7b11 (the comments of the rows they
-- changed cite ashenvale.cpp at 8bb8a7b11).
--
-- The C++ keeps its script names (npc_feero_ironhand, npc_torek, npc_muglash, npc_ruul_snowhoof, npc_enraged_foulweald,
-- go_naga_brazier, go_foulweald_totem_mound, event_king_of_the_foulweald): mod-zone-ashenvale is the switch, read once as the
-- world starts (mod_zone_ashenvale_loader.cpp:15, mod-zone-ashenvale.Enable). Loaded, a script found by name comes first
-- (CreatureAISelector.cpp:45), so the ai_name and the creature_ai_* rows of the four escorts are never read, the event hook
-- answers 6721 (SpellEffects.cpp:1598) and the start scripts, the brazier's script and the event's rows end at their first
-- step (condition 230121, SCRIPT_LOADED reversed: true only while no script holds the name). Not loaded, the escorts run
-- EventAI and the rows run. Nothing here touches script_name or script_waypoint.
--
-- The C++ (ashenvale.cpp:43-1107):
--   Feero (976): says 1292, faction 10, runs the 33 points of script_waypoint 4484. Point 14: four Dark Strand Assassins
--   3879 30 yd around him, point 20: three Forsaken Scouts 3893 15 yd around him (the second yells 1309), point 29: Balizar
--   3899 (says 1313), Aligar 3898 and Caedakar 3900, each timed or dead 20 s, each attacks Feero (at Balizar's attack
--   Feero says 1499). When the last of a wave dies or despawns alive he says 1294, 1310 or 1315. Point 30: the group
--   credit. Point 32: the end.
--   Torek (6544): says 8284, faction 1174 for him and the raiders 12859 within 40 yd, which follow him 2-4 yd off at
--   his side or behind, runs 23 points. Point 1: 8278, point 8:
--   8282, point 19: Duriel 12860 and two Silverwing defenders (timed or dead 25 s) attack him, point 20: 8280 and the credit,
--   point 21: 8281, point 22: the raiders within 40 yd go, the end. Rend every 20 s, Thunderclap every 30 s in a fight. At his
--   death the raiders go.
--   Muglash (6641): says 8566, the brazier 47873 burns again, faction 33, walks 30 points. Point 0: 8555. Point 24: 8556, the
--   brazier can be used, he waits. A player at the brazier with Muglash within 10 yd: 8410, then three waves (Vorsha 12940
--   last), the first in 10 s, the next 9 s, 9 s and 0 s after the last, 8569 and a cheer, and 2 s later on. Every fight
--   ends in an evade whose Reset sets the wave timer to 10 s (so each wave after a fight, and 8569 after Vorsha's, comes
--   10 s after its evade) and the impatience to 30 s and 0. Waiting at the brazier he grows impatient: 30 s, a line,
--   30 s, a line and the brazier closed, 3 s, the escort fails. Point 25: 8558 and the credit, 26: 8564, 27: 8565, 29: the end.
--   Ruul (6482): the cage opens (the base start script), faction 33, he stands and walks 26 points. Points 13 and 19: three
--   Thistlefur 3921, 3922 and 3926 (timed or dead 60 s) attack him. Point 25: the bear form off, 8265, the credit, 10 s, the
--   end. The bear form 20514 at every reset.
--   Every escort: the player's foe within 40 yd is his, the hostile creature nearest in his aggro range attacks him
--   while he is out of combat, a fight's evade takes him back to where the fight began, the escort fails when he dies or
--   the starter's group is lost (every online member dead, beyond 100 yd or off the quest; alone, the starter dead or
--   100 yd away), checked 1 s after the start and every 5 s while he is out of combat, the quest giver flag comes back
--   at the end.
--   The event 6721 (the mound's spell event): two Enraged Foulwealds 12921 by the mound walk to it, each dead one comes back
--   at a random one of four spots for 170 s, at 180 s Chief Murgut 12918 and a light at Karang's Banner 178205, at 480 s the
--   banner goes. A Foulweald near the banner channels Destroy Karang's Banner on it, and one of the event's hit by the
--   channel within 5 yd of the banner ends the event at once, with or without a run: the banner within 100 yd of the
--   mound goes, and a new run can start.
-- As rows:
--   quest start scripts 976, 6544, 6641 and 6482: the gate, the C++ accept, the escort's map event (an hour, fails when
--   he dies, the starter marked as escorting, the core's escort state on him: the pull, the assist), the path, and the
--   lost check armed at 1001 ms. The lost checks are events 3310180-3310183, a precise held timer every 5 s out of
--   combat, which fail the escort when the starter's group is lost as the C++ reads it (3310188-3310191). Events on
--   MOVEMENT_INFORM (waypoint, inform key = C++ point), only while the map event runs. Generic failure scripts per
--   escort. Feero's summons attack him (TARGET_T_SUMMONER), and their live despawn counts as their death. Torek's
--   raiders follow the Torek who starts the escort by MOVEMENT FOLLOW, 2, 3 or 4 yd off at one of 16 angles from
--   pi/2 to 3 pi/2.
--   Muglash's waves and impatience run on two not repeatable TIMER_ALIVE events (precise, fired only out
--   of combat) set by SET_EVENT_TIMER, by an EVADE event at every evade too (10 s, 30 s), and the map event's data
--   (index 0 the wave, 1 the pause, 2 the impatience). The brazier's gameobject script starts the waves.
--   Ruul's last wait is a clock (one step a second that waits while he has a victim). The event 6721 is a map event on the
--   mound (480 s, failure script 3310099), its data index 0 the phase.
--   The event's Foulwealds carry their mark (their object data 0 = 3310069).
--   creature_movement_template 4484, 12717, 12818 and 12858: the points of script_waypoint as points 1-n, waits as the dump
--   has them.
-- Known differences from the C++ are in the README.
--
-- Ids: 3310001-3310194 (map events 3310010, 3310050, 3310070, 3310030 and 3310090): free in the line's sql/, modules/ and src/. Quest
-- start scripts are the quests' numbers, the gameobject script the brazier's guid 47873.
-- Load: run into the world database, then restart the world server (the templates, the quests and the rule tables are
-- read at start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is
-- inserted, so it is safe to run twice. ashenvale_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 4484 AND `ai_name` = '' AND `script_name` = 'npc_feero_ironhand';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12717 AND `ai_name` = '' AND `script_name` = 'npc_muglash';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12818 AND `ai_name` = '' AND `script_name` = 'npc_ruul_snowhoof';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12858 AND `ai_name` = '' AND `script_name` = 'npc_torek';

UPDATE `quest_template` SET `StartScript` = 976 WHERE `entry` = 976 AND `StartScript` IN (0, 976);
UPDATE `quest_template` SET `StartScript` = 6544 WHERE `entry` = 6544 AND `StartScript` IN (0, 6544);
UPDATE `quest_template` SET `StartScript` = 6641 WHERE `entry` = 6641 AND `StartScript` IN (0, 6641);

DELETE FROM `broadcast_text` WHERE `entry` IN (3310004, 3310005);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(3310004, 'Vorsha must fall. Are you going to douse the flame or not?', 'Vorsha must fall. Are you going to douse the flame or not?', 0, 0, 1, 0, 0, 0, 0, 0, 0),
(3310005, 'You have tested my patience. I will return to the Outpost to find someone worthy of the task.', 'You have tested my patience. I will return to the Outpost to find someone worthy of the task.', 0, 0, 1, 0, 0, 0, 0, 0, 0);

DELETE FROM `conditions` WHERE `condition_entry` IN (3310001, 3310002, 3310003, 3310011, 3310012, 3310013, 3310014, 3310031, 3310040, 3310041, 3310042, 3310043, 3310044, 3310045, 3310046, 3310047, 3310051, 3310067, 3310068, 3310071, 3310072, 3310073, 3310087, 3310088, 3310089, 3310091, 3310092, 3310093, 3310094, 3310095, 3310096, 3310097, 3310100, 3310184, 3310185, 3310186, 3310187, 3310188, 3310189, 3310190, 3310191, 3310192, 3310193, 3310194);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(3310011, 36, 3310010, 0, 0, 0, 0),
(3310012, 35, 3310010, 0, 0, 0, 0),
(3310013, 35, 3310010, 0, 1, 0, 0),
(3310014, 35, 3310010, 0, 1, 0, 1),
(3310031, 36, 3310030, 0, 0, 0, 0),
(3310040, 35, 3310070, 0, 1, 0, 0),
(3310041, 35, 3310070, 0, 2, 0, 0),
(3310042, 35, 3310070, 0, 3, 0, 0),
(3310043, 35, 3310070, 0, 4, 0, 0),
(3310044, 35, 3310070, 0, 5, 0, 0),
(3310045, 35, 3310070, 2, 1, 0, 0),
(3310046, 35, 3310070, 2, 2, 0, 0),
(3310047, 35, 3310070, 2, 3, 1, 0),
(3310051, 36, 3310050, 0, 0, 0, 0),
(3310067, 20, 12717, 10, 0, 0, 0),
(3310068, 21, 178205, 100, 0, 0, 3),
(3310071, 36, 3310070, 0, 0, 0, 0),
(3310072, 35, 3310070, 1, 1, 0, 0),
(3310073, 35, 3310070, 1, 2, 0, 0),
(3310087, 35, 3310070, 1, 1, 1, 0),
(3310088, -1, 3310073, 999, 0, 0, 0),
(3310089, -1, 3310072, 999, 0, 0, 0),
(3310091, 36, 3310090, 0, 0, 0, 0),
(3310092, 35, 3310090, 0, 0, 0, 0),
(3310093, 35, 3310090, 0, 1, 0, 0),
(3310094, 21, 178205, 100, 0, 0, 2),
(3310095, 21, 178205, 0, 150, 0, 2),
(3310096, 21, 178205, 5, 0, 0, 2),
(3310100, -1, 116, 3310011, 0, 0, 0),
(3310184, 25, 4, 100, 976, 0, 0),
(3310185, 25, 4, 100, 6482, 0, 0),
(3310186, 25, 4, 100, 6544, 0, 0),
(3310187, 25, 4, 100, 6641, 0, 0),
(3310188, -1, 3310184, 999, 3310011, 0, 0),
(3310189, -1, 3310185, 999, 3310031, 0, 0),
(3310190, -1, 3310186, 999, 3310051, 0, 0),
(3310191, -1, 3310187, 999, 3310071, 0, 0),
(3310192, 71, 0, 3310069, 0, 0, 2),
(3310193, -1, 3310096, 3310192, 0, 0, 0),
(3310194, 36, 3310090, 0, 0, 0, 1);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3),
(230126, 25, 2, 100, 0, 0, 0),
(230130, 25, 1, 0, 0, 0, 0);

DELETE FROM `quest_start_scripts` WHERE `id` IN (976, 6544, 6641);
-- 6482 keeps its base row that opens the cage
DELETE FROM `quest_start_scripts` WHERE `id` = 6482 AND NOT (`delay` = 0 AND `priority` = 0 AND `command` = 11 AND `datalong` = 48166);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(976, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_feero_ironhand: its C++ runs the escort (ashenvale.cpp:728-741)'),
(976, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1292, 0, 0, 0, 0, 0, 0, 0, 0, 'Feero - text 1292 to the player (ashenvale.cpp:732)'),
(976, 0, 2, 22, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 10 until he respawns (ashenvale.cpp:733, ScriptedEscortAI.cpp:190)'),
(976, 0, 3, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no longer immune to NPCs (ashenvale.cpp:735)'),
(976, 0, 4, 32, 3310011, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort already runs (the C++ Start is refused while it escorts, ScriptedEscortAI.cpp:476)'),
(976, 0, 5, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while he is in combat (the C++ Start is refused then, ScriptedEscortAI.cpp:470)'),
(976, 0, 6, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag while he walks (ScriptedEscortAI.cpp:513)'),
(976, 0, 7, 61, 3310010, 3600, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 3310015, 0, 0, 0, 0, 0, 'the escort: one hour, ends at the last point, fails when he dies, the lost check is event 3310180, the starter marked as escorting (ScriptedEscortAI.cpp:524), in the escort state: the pull, the assist, home at the fight start'),
(976, 0, 8, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'runs (ashenvale.cpp:738 Start(true), ScriptedEscortAI.cpp:519)'),
(976, 0, 9, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks the path of his entry from point 1, the first wait 2.5 s (ScriptedEscortAI.cpp:30)'),
(976, 0, 10, 115, 3310180, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first lost check 1 s after the start (ScriptedEscortAI.cpp:28)'),
(6544, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_torek: its C++ runs the escort (ashenvale.cpp:529-549)'),
(6544, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8284, 0, 0, 0, 0, 0, 0, 0, 0, 'Torek - text 8284 to the player (ashenvale.cpp:535)'),
(6544, 0, 2, 22, 1174, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 1174 until he respawns (ashenvale.cpp:538)'),
(6544, 0, 3, 68, 3310053, 2, 12859, 40, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'every Splintertree Raider 12859 within 40 yd: faction 1174 until its respawn, and it follows this Torek (ashenvale.cpp:553-561)'),
(6544, 0, 4, 32, 3310051, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort already runs (the C++ Start is refused while it escorts, ScriptedEscortAI.cpp:476)'),
(6544, 0, 5, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while he is in combat (the C++ Start is refused then, ScriptedEscortAI.cpp:470)'),
(6544, 0, 6, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag while he walks (ScriptedEscortAI.cpp:513)'),
(6544, 0, 7, 61, 3310050, 3600, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 3310052, 0, 0, 0, 0, 0, 'the escort: one hour, ends at the last point, fails when he dies, the lost check is event 3310182, the starter marked as escorting (ScriptedEscortAI.cpp:524), in the escort state: the pull, the assist, home at the fight start'),
(6544, 0, 8, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'runs (ashenvale.cpp:545 Start(true), ScriptedEscortAI.cpp:519)'),
(6544, 0, 9, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks the path of his entry from point 1, the first wait 2.5 s (ScriptedEscortAI.cpp:30)'),
(6544, 0, 10, 115, 3310182, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first lost check 1 s after the start (ScriptedEscortAI.cpp:28)'),
(6641, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_muglash: its C++ runs the escort (ashenvale.cpp:284-305)'),
(6641, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8566, 0, 0, 0, 0, 0, 0, 0, 0, 'Muglash - text 8566 (ashenvale.cpp:290)'),
(6641, 0, 2, 87, 0, 0, 0, 0, 47873, 0, 12, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Naga Brazier 47873 back to its ready state (ashenvale.cpp:298-300)'),
(6641, 0, 3, 80, 1, 0, 0, 0, 47873, 0, 12, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the brazier burns (ashenvale.cpp:301)'),
(6641, 0, 4, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no longer immune to NPCs (ashenvale.cpp:291)'),
(6641, 0, 5, 22, 33, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 33 until he respawns (ashenvale.cpp:292, ScriptedEscortAI.cpp:190)'),
(6641, 0, 6, 32, 3310071, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort already runs (the C++ Start is refused while it escorts, ScriptedEscortAI.cpp:476)'),
(6641, 0, 7, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while he is in combat (the C++ Start is refused then, ScriptedEscortAI.cpp:470)'),
(6641, 0, 8, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag while he walks (ScriptedEscortAI.cpp:513)'),
(6641, 0, 9, 61, 3310070, 3600, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 3310074, 0, 0, 0, 0, 0, 'the escort: one hour, ends at the last point, fails when he dies, the lost check is event 3310183, the starter marked as escorting (ScriptedEscortAI.cpp:524), in the escort state: the pull, the assist, home at the fight start'),
(6641, 0, 10, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (ashenvale.cpp:294 Start(false), ScriptedEscortAI.cpp:519)'),
(6641, 0, 11, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks the path of his entry from point 1, the first wait 2.5 s (ScriptedEscortAI.cpp:30)'),
(6641, 0, 12, 115, 3310183, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first lost check 1 s after the start (ScriptedEscortAI.cpp:28)'),
(6482, 0, 1, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_ruul_snowhoof: its C++ runs the escort (ashenvale.cpp:391-402)'),
(6482, 0, 2, 22, 33, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 33 until he respawns (ashenvale.cpp:395, ScriptedEscortAI.cpp:190)'),
(6482, 0, 3, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he stands up (ashenvale.cpp:396)'),
(6482, 0, 4, 32, 3310031, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort already runs (the C++ Start is refused while it escorts, ScriptedEscortAI.cpp:476)'),
(6482, 0, 5, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while he is in combat (the C++ Start is refused then, ScriptedEscortAI.cpp:470)'),
(6482, 0, 6, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag while he walks (ScriptedEscortAI.cpp:513)'),
(6482, 0, 7, 61, 3310030, 3600, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 3310032, 0, 0, 0, 0, 0, 'the escort: one hour, ends at the last point, fails when he dies, the lost check is event 3310181, the starter marked as escorting (ScriptedEscortAI.cpp:524), in the escort state: the pull, the assist, home at the fight start'),
(6482, 0, 8, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (ashenvale.cpp:399 Start(false), ScriptedEscortAI.cpp:519)'),
(6482, 0, 9, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks the path of his entry from point 1, the first wait 2.5 s (ScriptedEscortAI.cpp:30)'),
(6482, 0, 10, 115, 3310181, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first lost check 1 s after the start (ScriptedEscortAI.cpp:28)');

DELETE FROM `gameobject_scripts` WHERE `id` = 47873;
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(47873, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name go_naga_brazier on the brazier: its C++ answers (ashenvale.cpp:313-326)'),
(47873, 0, 1, 32, 3310067, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over with no living Muglash within 10 yd of the brazier (ashenvale.cpp:315)'),
(47873, 0, 2, 0, 0, 0, 0, 0, 12717, 10, 8, 274, 8410, 0, 0, 0, 0, 0, 0, 0, 0, 'Muglash - text 8410 to the player (ashenvale.cpp:319)'),
(47873, 0, 3, 115, 3310076, 10000, 0, 0, 12717, 10, 8, 274, 0, 0, 0, 0, 0, 0, 0, 0, 3310072, 'the first wave in 10 s (ashenvale.cpp:107, :221-223)'),
(47873, 0, 4, 65, 3310070, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310072, 'the brazier is out, last: the timer is set first (ashenvale.cpp:321)');

-- the 18 summons of the world without the module give way to the module's event as rows
DELETE FROM `event_scripts` WHERE `id` = 6721;
INSERT INTO `event_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(6721, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name go_foulweald_totem_mound on the mound: its C++ runs the event (ashenvale.cpp:1046-1054)'),
(6721, 0, 1, 32, 3310091, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while the event runs (ashenvale.cpp:797-798)'),
(6721, 0, 2, 61, 3310090, 480, 0, 0, 0, 0, 0, 1, 0, 0, 0, 3310099, 0, 0, 0, 0, 0, 'the event on the mound, 480 s, its end takes the banner (ashenvale.cpp:825-833)'),
(6721, 0, 3, 10, 12921, 120000, 0, 0, 0, 0, 0, 1, 0, 3310069, -1, 1, 2237.48, -1524.45, 89.7827, 0, 0, 'Enraged Foulweald 1 by the mound at spot 0, timed or dead 120 s (ashenvale.cpp:804-818)'),
(6721, 0, 4, 10, 12921, 120000, 0, 0, 0, 0, 0, 1, 0, 3310069, -1, 1, 2202.16, -1544.48, 87.796, 0, 0, 'Enraged Foulweald 2 by the mound at spot 1, timed or dead 120 s (ashenvale.cpp:804-818)'),
(6721, 170, 0, 65, 3310090, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310092, 'phase 2 at 170 s: no more new Foulwealds (ashenvale.cpp:876-885)'),
(6721, 180, 0, 10, 12918, 300000, 0, 0, 0, 0, 0, 1, 0, 3310098, -1, 1, 2260.9, -1547.91, 89.1733, 0, 3310093, 'phase 3 at 180 s: Chief Murgut by the mound at spot 3, timed or dead 300 s (ashenvale.cpp:887-897)'),
(6721, 180, 1, 76, 178207, 120, 4, 0, 178205, 100, 11, 19, 0, 0, 0, 0, 0, 0, 0, 0, 3310093, 'the light 178207 at the banner within 100 yd of the mound for 120 s (ashenvale.cpp:899-903)');

DELETE FROM `creature_ai_events` WHERE `id` IN (3310020, 3310021, 3310022, 3310023, 3310024, 3310019, 3310025, 3310026, 3310027, 3310028, 3310029, 3310101, 3310102, 3310103, 3310104, 3310105, 3310056, 3310057, 3310058, 3310059, 3310060, 3310061, 3310055, 3310062, 3310063, 3310064, 3310080, 3310081, 3310082, 3310083, 3310084, 3310085, 3310075, 3310076, 3310077, 3310078, 3310079, 3310086, 3310035, 3310036, 3310037, 3310034, 3310038, 3310039, 3310048, 3310049, 3310065, 3310066, 3310180, 3310181, 3310182, 3310183);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(3310020, 4484, 3310011, 29, 0, 100, 1, 2, 14, 0, 0, 3310020, 0, 0, 'Feero - point 14: the first ambush'),
(3310021, 4484, 3310011, 29, 0, 100, 1, 2, 20, 0, 0, 3310021, 0, 0, 'Feero - point 20: the second ambush'),
(3310022, 4484, 3310011, 29, 0, 100, 1, 2, 29, 0, 0, 3310022, 0, 0, 'Feero - point 29: the final ambush'),
(3310023, 4484, 3310011, 29, 0, 100, 1, 2, 30, 0, 0, 3310023, 0, 0, 'Feero - point 30: the credit'),
(3310024, 4484, 3310011, 29, 0, 100, 1, 2, 32, 0, 0, 3310024, 0, 0, 'Feero - point 32: the end'),
(3310025, 4484, 3310011, 25, 0, 100, 1, 3879, 0, 0, 0, 3310025, 0, 0, 'Feero - his summon 3879 died: the count one down'),
(3310026, 4484, 3310011, 25, 0, 100, 1, 3893, 0, 0, 0, 3310026, 0, 0, 'Feero - his summon 3893 died: the count one down'),
(3310027, 4484, 3310011, 25, 0, 100, 1, 3898, 0, 0, 0, 3310027, 0, 0, 'Feero - his summon 3898 died: the count one down'),
(3310028, 4484, 3310011, 25, 0, 100, 1, 3899, 0, 0, 0, 3310028, 0, 0, 'Feero - his summon 3899 died: the count one down'),
(3310029, 4484, 3310011, 25, 0, 100, 1, 3900, 0, 0, 0, 3310029, 0, 0, 'Feero - his summon 3900 died: the count one down'),
(3310101, 4484, 3310100, 26, 0, 100, 1, 3879, 0, 0, 0, 3310025, 0, 0, 'Feero - his summon 3879 despawned alive: the count one down'),
(3310102, 4484, 3310100, 26, 0, 100, 1, 3893, 0, 0, 0, 3310026, 0, 0, 'Feero - his summon 3893 despawned alive: the count one down'),
(3310103, 4484, 3310100, 26, 0, 100, 1, 3898, 0, 0, 0, 3310027, 0, 0, 'Feero - his summon 3898 despawned alive: the count one down'),
(3310104, 4484, 3310100, 26, 0, 100, 1, 3899, 0, 0, 0, 3310028, 0, 0, 'Feero - his summon 3899 despawned alive: the count one down'),
(3310105, 4484, 3310100, 26, 0, 100, 1, 3900, 0, 0, 0, 3310029, 0, 0, 'Feero - his summon 3900 despawned alive: the count one down'),
(3310056, 12858, 3310051, 29, 0, 100, 1, 2, 1, 0, 0, 3310056, 0, 0, 'Torek - point 1'),
(3310057, 12858, 3310051, 29, 0, 100, 1, 2, 8, 0, 0, 3310057, 0, 0, 'Torek - point 8'),
(3310058, 12858, 3310051, 29, 0, 100, 1, 2, 19, 0, 0, 3310058, 0, 0, 'Torek - point 19: the defenders'),
(3310059, 12858, 3310051, 29, 0, 100, 1, 2, 20, 0, 0, 3310059, 0, 0, 'Torek - point 20: the credit'),
(3310060, 12858, 3310051, 29, 0, 100, 1, 2, 21, 0, 0, 3310060, 0, 0, 'Torek - point 21'),
(3310061, 12858, 3310051, 29, 0, 100, 1, 2, 22, 0, 0, 3310061, 0, 0, 'Torek - point 22: the end'),
(3310062, 12858, 0, 6, 0, 100, 0, 0, 0, 0, 0, 3310062, 0, 0, 'Torek - died: his raiders go'),
(3310063, 12858, 0, 0, 0, 100, 1, 5000, 5000, 20000, 20000, 3310063, 0, 0, 'Torek - Rend at 5 s, then every 20 s'),
(3310064, 12858, 0, 0, 0, 100, 1, 8000, 8000, 30000, 30000, 3310064, 0, 0, 'Torek - Thunderclap at 8 s, then every 30 s'),
(3310080, 12717, 3310071, 29, 0, 100, 1, 2, 0, 0, 0, 3310080, 0, 0, 'Muglash - point 0'),
(3310081, 12717, 3310071, 29, 0, 100, 1, 2, 24, 0, 0, 3310081, 0, 0, 'Muglash - point 24: the brazier'),
(3310082, 12717, 3310071, 29, 0, 100, 1, 2, 25, 0, 0, 3310082, 0, 0, 'Muglash - point 25: the credit'),
(3310083, 12717, 3310071, 29, 0, 100, 1, 2, 26, 0, 0, 3310083, 0, 0, 'Muglash - point 26'),
(3310084, 12717, 3310071, 29, 0, 100, 1, 2, 27, 0, 0, 3310084, 0, 0, 'Muglash - point 27'),
(3310085, 12717, 3310071, 29, 0, 100, 1, 2, 29, 0, 0, 3310085, 0, 0, 'Muglash - point 29: the end'),
(3310076, 12717, 3310088, 38, 0, 100, 128, 0, 0, 0, 0, 3310076, 0, 0, 'Muglash - the brazier is out: the waves (a timer while alive, fired out of combat)'),
(3310077, 12717, 3310089, 38, 0, 100, 128, 0, 0, 0, 0, 3310077, 0, 0, 'Muglash - waits at the brazier: his impatience (a timer while alive, fired out of combat)'),
(3310078, 12717, 3310071, 7, 0, 100, 1024, 0, 0, 0, 0, 3310078, 0, 0, 'Muglash - every evade: the next wave in 10 s, his patience 30 s, his impatience back to 0'),
(3310079, 12717, 3310087, 4, 0, 50, 0, 0, 0, 0, 0, 3310079, 0, 0, 'Muglash - attacked while paused: text 8412 half the time'),
(3310086, 12717, 0, 11, 0, 100, 1, 2, 0, 0, 0, 3310086, 0, 0, 'Muglash - respawned: immune to NPCs again'),
(3310035, 12818, 3310031, 29, 0, 100, 1, 2, 13, 0, 0, 3310035, 0, 0, 'Ruul - point 13: the first ambush'),
(3310036, 12818, 3310031, 29, 0, 100, 1, 2, 19, 0, 0, 3310036, 0, 0, 'Ruul - point 19: the second ambush'),
(3310037, 12818, 3310031, 29, 0, 100, 1, 2, 25, 0, 0, 3310037, 0, 0, 'Ruul - point 25: the credit, the wait'),
(3310038, 12818, 0, 11, 0, 100, 1, 0, 0, 0, 0, 3310038, 0, 0, 'Ruul - spawned: the bear form'),
(3310039, 12818, 0, 7, 0, 100, 0, 0, 0, 0, 0, 3310039, 0, 0, 'Ruul - evaded: the bear form'),
(3310048, 12921, 3310092, 6, 0, 100, 0, 0, 0, 0, 0, 3310048, 0, 0, 'Enraged Foulweald - died in phase 1: a new one'),
(3310049, 12921, 3310094, 1, 0, 100, 5, 0, 0, 10000, 10000, 3310049, 0, 0, 'Enraged Foulweald - out of combat, not channelling, a banner within 100 yd: at it or to it'),
(3310065, 12921, 3310095, 29, 0, 100, 5, 8, 2, 0, 0, 3310065, 0, 0, 'Enraged Foulweald - at the banner: the channel'),
(3310066, 12921, 3310193, 8, 0, 100, 1, 20783, -1, 0, 0, 3310066, 0, 0, 'Enraged Foulweald - one of the event''s, hit by Destroy Karang''s Banner within 5 yd of the banner: the event is over'),
(3310180, 4484, 3310011, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 3310180, 0, 0, 'Feero - the escort''s lost check: 1 s after the start, then every 5 s, out of combat only (ScriptedEscortAI.cpp:28, :308-327)'),
(3310181, 12818, 3310031, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 3310181, 0, 0, 'Ruul - the escort''s lost check: 1 s after the start, then every 5 s, out of combat only (ScriptedEscortAI.cpp:28, :308-327)'),
(3310182, 12858, 3310051, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 3310182, 0, 0, 'Torek - the escort''s lost check: 1 s after the start, then every 5 s, out of combat only (ScriptedEscortAI.cpp:28, :308-327)'),
(3310183, 12717, 3310071, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 3310183, 0, 0, 'Muglash - the escort''s lost check: 1 s after the start, then every 5 s, out of combat only (ScriptedEscortAI.cpp:28, :308-327)');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (3310020, 3310021, 3310022, 3310023, 3310024, 3310019, 3310025, 3310026, 3310027, 3310028, 3310029, 3310056, 3310057, 3310058, 3310059, 3310060, 3310061, 3310055, 3310062, 3310063, 3310064, 3310080, 3310081, 3310082, 3310083, 3310084, 3310085, 3310075, 3310076, 3310077, 3310078, 3310079, 3310086, 3310035, 3310036, 3310037, 3310034, 3310038, 3310039, 3310048, 3310049, 3310065, 3310066, 3310180, 3310181, 3310182, 3310183);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3310020, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1372, 0, 0, 0, 0, 0, 0, 0, 0, 'Feero - text 1372 (ashenvale.cpp:628)'),
(3310020, 0, 1, 10, 3879, 20000, 0, 0, 0, 0, 0, 0, 327680, 3310016, -1, 1, 30, 0, 0, 1.26675, 0, 'Dark Strand Assassin 1 30 yd off at 1.25 - 0 pi/4, timed or dead 20 s (ashenvale.cpp:629-630, :674-679)'),
(3310020, 0, 2, 65, 3310010, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310011, 'the count of his summons one up (ashenvale.cpp:716)'),
(3310020, 0, 3, 10, 3879, 20000, 0, 0, 0, 0, 0, 0, 327680, 3310016, -1, 1, 30, 0, 0, 0.481352, 0, 'Dark Strand Assassin 2 30 yd off at 1.25 - 1 pi/4, timed or dead 20 s (ashenvale.cpp:629-630, :674-679)'),
(3310020, 0, 4, 65, 3310010, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310011, 'the count of his summons one up (ashenvale.cpp:716)'),
(3310020, 0, 5, 10, 3879, 20000, 0, 0, 0, 0, 0, 0, 327680, 3310016, -1, 1, 30, 0, 0, 5.979139, 0, 'Dark Strand Assassin 3 30 yd off at 1.25 - 2 pi/4, timed or dead 20 s (ashenvale.cpp:629-630, :674-679)'),
(3310020, 0, 6, 65, 3310010, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310011, 'the count of his summons one up (ashenvale.cpp:716)'),
(3310020, 0, 7, 10, 3879, 20000, 0, 0, 0, 0, 0, 0, 327680, 3310016, -1, 1, 30, 0, 0, 5.193741, 0, 'Dark Strand Assassin 4 30 yd off at 1.25 - 3 pi/4, timed or dead 20 s (ashenvale.cpp:629-630, :674-679)'),
(3310020, 0, 8, 65, 3310010, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310011, 'the count of his summons one up (ashenvale.cpp:716)'),
(3310021, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1373, 0, 0, 0, 0, 0, 0, 0, 0, 'Feero - text 1373 (ashenvale.cpp:636)'),
(3310021, 0, 1, 10, 3893, 20000, 0, 0, 0, 0, 0, 0, 327680, 3310017, -1, 1, 15, 0, 0, 1.488269, 3310013, 'Forsaken Scout 1 15 yd off at 0.95 - 0 pi/3, the one summoned at count 1 yells (ashenvale.cpp:637-638, :707-711)'),
(3310021, 0, 2, 10, 3893, 20000, 0, 0, 0, 0, 0, 0, 327680, 3310016, -1, 1, 15, 0, 0, 1.488269, 3310014, 'Forsaken Scout 1, at any other count only the attack (ashenvale.cpp:637-638, :716-719)'),
(3310021, 0, 3, 65, 3310010, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310011, 'the count of his summons one up (ashenvale.cpp:716)'),
(3310021, 0, 4, 10, 3893, 20000, 0, 0, 0, 0, 0, 0, 327680, 3310017, -1, 1, 15, 0, 0, 0.441072, 3310013, 'Forsaken Scout 2 15 yd off at 0.95 - 1 pi/3, the one summoned at count 1 yells (ashenvale.cpp:637-638, :707-711)'),
(3310021, 0, 5, 10, 3893, 20000, 0, 0, 0, 0, 0, 0, 327680, 3310016, -1, 1, 15, 0, 0, 0.441072, 3310014, 'Forsaken Scout 2, at any other count only the attack (ashenvale.cpp:637-638, :716-719)'),
(3310021, 0, 6, 65, 3310010, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310011, 'the count of his summons one up (ashenvale.cpp:716)'),
(3310021, 0, 7, 10, 3893, 20000, 0, 0, 0, 0, 0, 0, 327680, 3310017, -1, 1, 15, 0, 0, 5.67706, 3310013, 'Forsaken Scout 3 15 yd off at 0.95 - 2 pi/3, the one summoned at count 1 yells (ashenvale.cpp:637-638, :707-711)'),
(3310021, 0, 8, 10, 3893, 20000, 0, 0, 0, 0, 0, 0, 327680, 3310016, -1, 1, 15, 0, 0, 5.67706, 3310014, 'Forsaken Scout 3, at any other count only the attack (ashenvale.cpp:637-638, :716-719)'),
(3310021, 0, 9, 65, 3310010, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310011, 'the count of his summons one up (ashenvale.cpp:716)'),
(3310022, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1374, 0, 0, 0, 0, 0, 0, 0, 0, 'Feero - text 1374 (ashenvale.cpp:644)'),
(3310022, 0, 1, 10, 3899, 20000, 0, 0, 0, 0, 0, 0, 0, 3310018, -1, 1, 4243.12, 108.22, 38.12, 3.62, 0, 'Balizar the Umbrage 3899, timed or dead 20 s (ashenvale.cpp:645-647)'),
(3310022, 0, 2, 65, 3310010, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310011, 'the count of his summons one up (ashenvale.cpp:716)'),
(3310022, 0, 3, 10, 3898, 20000, 0, 0, 0, 0, 0, 0, 0, 3310016, -1, 1, 4240.95, 114.04, 38.35, 3.56, 0, 'Aligar the Tormentor 3898, timed or dead 20 s (ashenvale.cpp:645-647)'),
(3310022, 0, 4, 65, 3310010, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310011, 'the count of his summons one up (ashenvale.cpp:716)'),
(3310022, 0, 5, 10, 3900, 20000, 0, 0, 0, 0, 0, 0, 0, 3310016, -1, 1, 4235.78, 118.09, 38.08, 4.12, 0, 'Caedakar the Vicious 3900, timed or dead 20 s (ashenvale.cpp:645-647)'),
(3310022, 0, 6, 65, 3310010, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310011, 'the count of his summons one up (ashenvale.cpp:716)'),
(3310023, 0, 0, 7, 976, 0, 2, 0, 3310010, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'GroupEventHappens for the starter and the group at reward distance of him (ashenvale.cpp:653-654)'),
(3310024, 0, 0, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(3310024, 0, 1, 62, 3310010, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310011, 'the escort ends in success'),
(3310024, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn)'),
(3310024, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he disappears and comes back at his respawn (ScriptedEscortAI.cpp:275)'),
(3310025, 0, 0, 32, 3310012, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over at count 0 (the C++ uint8 would wrap, ashenvale.cpp:684)'),
(3310025, 0, 1, 65, 3310010, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the count one down (ashenvale.cpp:684)'),
(3310025, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1294, 0, 0, 0, 0, 0, 0, 0, 3310012, 'Feero - text 1294 when the last of them died (ashenvale.cpp:686-699)'),
(3310026, 0, 0, 32, 3310012, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over at count 0 (the C++ uint8 would wrap, ashenvale.cpp:684)'),
(3310026, 0, 1, 65, 3310010, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the count one down (ashenvale.cpp:684)'),
(3310026, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1310, 0, 0, 0, 0, 0, 0, 0, 3310012, 'Feero - text 1310 when the last of them died (ashenvale.cpp:686-699)'),
(3310027, 0, 0, 32, 3310012, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over at count 0 (the C++ uint8 would wrap, ashenvale.cpp:684)'),
(3310027, 0, 1, 65, 3310010, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the count one down (ashenvale.cpp:684)'),
(3310027, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1315, 0, 0, 0, 0, 0, 0, 0, 3310012, 'Feero - text 1315 when the last of them died (ashenvale.cpp:686-699)'),
(3310028, 0, 0, 32, 3310012, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over at count 0 (the C++ uint8 would wrap, ashenvale.cpp:684)'),
(3310028, 0, 1, 65, 3310010, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the count one down (ashenvale.cpp:684)'),
(3310028, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1315, 0, 0, 0, 0, 0, 0, 0, 3310012, 'Feero - text 1315 when the last of them died (ashenvale.cpp:686-699)'),
(3310029, 0, 0, 32, 3310012, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over at count 0 (the C++ uint8 would wrap, ashenvale.cpp:684)'),
(3310029, 0, 1, 65, 3310010, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the count one down (ashenvale.cpp:684)'),
(3310029, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1315, 0, 0, 0, 0, 0, 0, 0, 3310012, 'Feero - text 1315 when the last of them died (ashenvale.cpp:686-699)'),
(3310056, 0, 0, 0, 0, 0, 0, 0, 3310050, 0, 21, 16, 8278, 0, 0, 0, 0, 0, 0, 0, 0, 'Torek - text 8278 to the player (ashenvale.cpp:472-473)'),
(3310057, 0, 0, 0, 0, 0, 0, 0, 3310050, 0, 21, 16, 8282, 0, 0, 0, 0, 0, 0, 0, 0, 'Torek - text 8282 to the player (ashenvale.cpp:475-476)'),
(3310058, 0, 0, 10, 12860, 25000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 1776.73, -2049.06, 109.83, 1.54, 0, 'Duriel Moonfire 12860, timed or dead 25 s, it attacks Torek (ashenvale.cpp:478-482, :500-502)'),
(3310058, 0, 1, 10, 12896, 25000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 1774.64, -2049.41, 109.83, 1.4, 0, 'Silverwing Sentinel 12896, timed or dead 25 s, it attacks Torek (ashenvale.cpp:478-482, :500-502)'),
(3310058, 0, 2, 10, 12897, 25000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 1778.73, -2049.5, 109.83, 1.67, 0, 'Silverwing Warrior 12897, timed or dead 25 s, it attacks Torek (ashenvale.cpp:478-482, :500-502)'),
(3310059, 0, 0, 0, 0, 0, 0, 0, 3310050, 0, 21, 16, 8280, 0, 0, 0, 0, 0, 0, 0, 0, 'Torek - text 8280 to the player (ashenvale.cpp:484-485)'),
(3310059, 0, 1, 7, 6544, 0, 2, 0, 3310050, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'GroupEventHappens for the starter and the group at reward distance of him (ashenvale.cpp:486)'),
(3310060, 0, 0, 0, 0, 0, 0, 0, 3310050, 0, 21, 16, 8281, 0, 0, 0, 0, 0, 0, 0, 0, 'Torek - text 8281 to the player (ashenvale.cpp:488-489)'),
(3310061, 0, 0, 68, 3310054, 2, 12859, 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'every Splintertree Raider within 40 yd disappears (ashenvale.cpp:491-495)'),
(3310061, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(3310061, 0, 2, 62, 3310050, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310051, 'the escort ends in success'),
(3310061, 0, 3, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn)'),
(3310061, 0, 4, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he disappears and comes back at his respawn (ScriptedEscortAI.cpp:275)'),
(3310062, 0, 0, 68, 3310054, 2, 12859, 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'at his death every Splintertree Raider within 40 yd disappears (ashenvale.cpp:451-460)'),
(3310063, 0, 0, 15, 11977, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rend 11977 on his victim (ashenvale.cpp:510-513)'),
(3310064, 0, 0, 15, 8078, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thunderclap 8078 (ashenvale.cpp:518-521)'),
(3310080, 0, 0, 0, 0, 0, 0, 0, 3310070, 0, 21, 16, 8555, 0, 0, 0, 0, 0, 0, 0, 0, 'Muglash - text 8555 to the player (ashenvale.cpp:139-141)'),
(3310081, 0, 0, 0, 0, 0, 0, 0, 3310070, 0, 21, 16, 8556, 0, 0, 0, 0, 0, 0, 0, 0, 'Muglash - text 8556 to the player (ashenvale.cpp:144-145)'),
(3310081, 0, 1, 80, 1, 0, 0, 0, 47873, 0, 12, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the brazier by its guid burns (ashenvale.cpp:147-150)'),
(3310081, 0, 2, 4, 9, 16, 2, 0, 47873, 0, 12, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'and can be used (ashenvale.cpp:151)'),
(3310081, 0, 3, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he waits at the brazier, the path dropped (ashenvale.cpp:152, SetEscortPaused)'),
(3310081, 0, 4, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot: a fight here ends with him back at the brazier'),
(3310081, 0, 5, 115, 3310077, 30000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'his patience: 30 s (ashenvale.cpp:108)'),
(3310081, 0, 6, 65, 3310070, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'paused at the brazier, last: the timer is set first'),
(3310082, 0, 0, 0, 0, 0, 0, 0, 3310070, 0, 21, 16, 8558, 0, 0, 0, 0, 0, 0, 0, 0, 'Muglash - text 8558 to the player (ashenvale.cpp:156-158)'),
(3310082, 0, 1, 7, 6641, 0, 2, 0, 3310070, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'GroupEventHappens for the starter and the group at reward distance of him (ashenvale.cpp:159)'),
(3310083, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8564, 0, 0, 0, 0, 0, 0, 0, 0, 'Muglash - text 8564 (ashenvale.cpp:162-163)'),
(3310084, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8565, 0, 0, 0, 0, 0, 0, 0, 0, 'Muglash - text 8565 (ashenvale.cpp:165-166)'),
(3310085, 0, 0, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(3310085, 0, 1, 62, 3310070, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310071, 'the escort ends in success'),
(3310085, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn)'),
(3310085, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he disappears and comes back at his respawn (ScriptedEscortAI.cpp:275)'),
(3310076, 0, 0, 65, 3310070, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next wave (ashenvale.cpp:225)'),
(3310076, 0, 1, 10, 3713, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3603.50415, 1122.631104, 1.635, 0, 3310040, 'wave 1: Wrath Rider 3713, timed or dead 60 s, it attacks Muglash (ashenvale.cpp:175-191, :210-212)'),
(3310076, 0, 2, 10, 3717, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3589.293945, 1148.664063, 5.565, 0, 3310040, 'wave 1: Wrath Sorceress 3717, timed or dead 60 s, it attacks Muglash (ashenvale.cpp:175-191, :210-212)'),
(3310076, 0, 3, 10, 3712, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3609.925537, 1168.759521, -1.168, 0, 3310040, 'wave 1: Wrath Razortail 3712, timed or dead 60 s, it attacks Muglash (ashenvale.cpp:175-191, :210-212)'),
(3310076, 0, 4, 115, 3310076, 9000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310040, 'the next wave in 9000 ms (ashenvale.cpp:228-237)'),
(3310076, 0, 5, 10, 3944, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3609.925537, 1168.759521, -1.168, 0, 3310041, 'wave 2: Wrath Priestess 3944, timed or dead 60 s, it attacks Muglash (ashenvale.cpp:175-191, :210-212)'),
(3310076, 0, 6, 10, 3711, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3645.6521, 1139.425415, 1.322, 0, 3310041, 'wave 2: Wrath Myrmidon 3711, timed or dead 60 s, it attacks Muglash (ashenvale.cpp:175-191, :210-212)'),
(3310076, 0, 7, 10, 3715, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3583.602051, 1128.405762, 2.347, 0, 3310041, 'wave 2: Wrath Seawitch 3715, timed or dead 60 s, it attacks Muglash (ashenvale.cpp:175-191, :210-212)'),
(3310076, 0, 8, 115, 3310076, 9000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310041, 'the next wave in 9000 ms (ashenvale.cpp:228-237)'),
(3310076, 0, 9, 10, 12940, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3633.056885, 1172.924072, -5.388, 0, 3310042, 'wave 3: Vorsha the Lasher 12940, timed or dead 60 s, it attacks Muglash (ashenvale.cpp:175-191, :210-212)'),
(3310076, 0, 10, 115, 3310076, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310042, 'the next wave in 0 ms (ashenvale.cpp:228-237)'),
(3310076, 0, 11, 0, 0, 0, 0, 0, 3310070, 0, 21, 16, 8569, 0, 0, 0, 0, 0, 0, 0, 3310043, 'wave 4: Muglash - text 8569 to the player (ashenvale.cpp:194-197)'),
(3310076, 0, 12, 1, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310043, 'wave 4: he cheers (ashenvale.cpp:199)'),
(3310076, 0, 13, 115, 3310076, 2000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310043, 'the next step in 2000 ms (ashenvale.cpp:233-234)'),
(3310076, 0, 14, 60, 2, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310044, 'wave 5: on again toward point 25 (ashenvale.cpp:202-204, SetEscortPaused(false))'),
(3310076, 0, 15, 65, 3310070, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310044, 'no longer paused'),
(3310077, 0, 0, 65, 3310070, 2, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'his impatience one up (ashenvale.cpp:247)'),
(3310077, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310004, 0, 0, 0, 0, 0, 0, 0, 3310045, 'Muglash - Vorsha must fall (ashenvale.cpp:249-251)'),
(3310077, 0, 2, 115, 3310077, 30000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310045, 'again in 30 s (ashenvale.cpp:252)'),
(3310077, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310005, 0, 0, 0, 0, 0, 0, 0, 3310046, 'Muglash - you have tested my patience (ashenvale.cpp:254-256)'),
(3310077, 0, 4, 4, 9, 16, 1, 0, 47873, 0, 12, 18, 0, 0, 0, 0, 0, 0, 0, 0, 3310046, 'the brazier by its guid cannot be used again (ashenvale.cpp:258-260)'),
(3310077, 0, 5, 115, 3310077, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310046, 'the end in 3 s (ashenvale.cpp:262)'),
(3310077, 0, 6, 62, 3310070, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310047, 'the escort fails: its failure script fails the quest, he goes (ashenvale.cpp:264-268)'),
(3310078, 0, 0, 65, 3310070, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'at the evade: his impatience back to 0 (ashenvale.cpp:109)'),
(3310078, 0, 1, 115, 3310076, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'at the evade: the next wave in 10 s, counted from now (ashenvale.cpp:107)'),
(3310078, 0, 2, 115, 3310077, 30000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'at the evade: his patience 30 s, counted from now (ashenvale.cpp:108)'),
(3310079, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8412, 0, 0, 0, 0, 0, 0, 0, 0, 'Muglash - text 8412 (ashenvale.cpp:118-125)'),
(3310086, 0, 0, 4, 46, 512, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'immune to NPCs again (ashenvale.cpp:129-132)'),
(3310035, 0, 0, 10, 3922, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3449.218018, -587.825073, 174.978867, 4.714445, 0, 'Thistlefur Totemic 3922, timed or dead 60 s, it attacks Ruul (ashenvale.cpp:360-364, :385-387)'),
(3310035, 0, 1, 10, 3921, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3446.384521, -587.830872, 175.186279, 4.714445, 0, 'Thistlefur Ursa 3921, timed or dead 60 s, it attacks Ruul (ashenvale.cpp:360-364, :385-387)'),
(3310035, 0, 2, 10, 3926, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3444.218994, -587.835327, 175.3806, 4.714445, 0, 'Thistlefur Pathfinder 3926, timed or dead 60 s, it attacks Ruul (ashenvale.cpp:360-364, :385-387)'),
(3310036, 0, 0, 10, 3922, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3508.344482, -492.024261, 186.929031, 4.145029, 0, 'Thistlefur Totemic 3922, timed or dead 60 s, it attacks Ruul (ashenvale.cpp:369-371, :385-387)'),
(3310036, 0, 1, 10, 3921, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3506.265625, -490.531006, 186.740128, 4.239277, 0, 'Thistlefur Ursa 3921, timed or dead 60 s, it attacks Ruul (ashenvale.cpp:369-371, :385-387)'),
(3310036, 0, 2, 10, 3926, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 3503.682373, -489.393799, 186.629684, 4.349232, 0, 'Thistlefur Pathfinder 3926, timed or dead 60 s, it attacks Ruul (ashenvale.cpp:369-371, :385-387)'),
(3310037, 0, 0, 14, 20514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the bear form 20514 off (ashenvale.cpp:376)'),
(3310037, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8265, 0, 0, 0, 0, 0, 0, 0, 0, 'Ruul - text 8265 (ashenvale.cpp:377)'),
(3310037, 0, 2, 7, 6482, 0, 2, 0, 3310030, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'GroupEventHappens for the starter and the group at reward distance of him (ashenvale.cpp:378-379)'),
(3310037, 0, 3, 39, 3310033, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 10 s wait of point 25 out of combat, then the end (ScriptedEscortAI.cpp:248)'),
(3310038, 0, 0, 74, 20514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the bear form 20514 (ashenvale.cpp:351-353, at every Reset)'),
(3310039, 0, 0, 74, 20514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the bear form 20514 again after a fight (ashenvale.cpp:351-353, ScriptedAI.cpp:88)'),
(3310048, 0, 0, 39, 3310006, 3310007, 3310008, 3310009, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Foulweald died in phase 1: one new one at one of the four spots (ashenvale.cpp:837-866)'),
(3310049, 0, 0, 15, 20786, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 3310095, 'at the banner: Destroy Karang''s Banner 20786 (ashenvale.cpp:973-978)'),
(3310049, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8398, 0, 0, 0, 0, 0, 0, 0, 3310095, 'the Foulweald - text 8398 (ashenvale.cpp:980)'),
(3310049, 0, 2, 32, 3310095, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when at the banner (ashenvale.cpp:982-984)'),
(3310049, 0, 3, 3, 2, 0, 1, 2, 178205, 100, 11, 16, 2, 0, 0, 0, 1, 0, 0, -1, 0, 'else to the banner within 100 yd, point 2 (ashenvale.cpp:1001-1006)'),
(3310065, 0, 0, 15, 20786, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'at the banner: Destroy Karang''s Banner 20786 (ashenvale.cpp:955-960, :973-978)'),
(3310065, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8398, 0, 0, 0, 0, 0, 0, 0, 0, 'the Foulweald - text 8398 (ashenvale.cpp:980)'),
(3310065, 0, 2, 115, 3310049, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next try in 10 s (ashenvale.cpp:982)'),
(3310066, 0, 0, 68, 3310099, 0, 178206, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310194, 'no run: the banner within 100 yd of the mound goes (ashenvale.cpp:860-869)'),
(3310066, 0, 1, 62, 3310090, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310091, 'a run: the event is over now, its failure script takes the banner (ashenvale.cpp:860-869)'),
(3310180, 0, 0, 62, 3310010, 0, 0, 0, 3310010, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3310188, 'Feero - the starter or his group lost: the escort fails (ScriptedEscortAI.cpp:311-321)'),
(3310180, 0, 1, 115, 3310180, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310011, 'Feero - the next lost check in 5 s (ScriptedEscortAI.cpp:323)'),
(3310181, 0, 0, 62, 3310030, 0, 0, 0, 3310030, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3310189, 'Ruul - the starter or his group lost: the escort fails (ScriptedEscortAI.cpp:311-321)'),
(3310181, 0, 1, 115, 3310181, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310031, 'Ruul - the next lost check in 5 s (ScriptedEscortAI.cpp:323)'),
(3310182, 0, 0, 68, 3310054, 2, 12859, 40, 3310050, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3310190, 'Torek - lost: every Splintertree Raider within 40 yd disappears first, as his JustDied (ashenvale.cpp:459-468)'),
(3310182, 0, 1, 62, 3310050, 0, 0, 0, 3310050, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3310190, 'Torek - the starter or his group lost: the escort fails (ScriptedEscortAI.cpp:311-321)'),
(3310182, 0, 2, 115, 3310182, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310051, 'Torek - the next lost check in 5 s (ScriptedEscortAI.cpp:323)'),
(3310183, 0, 0, 62, 3310070, 0, 0, 0, 3310070, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3310191, 'Muglash - the starter or his group lost: the escort fails (ScriptedEscortAI.cpp:311-321)'),
(3310183, 0, 1, 115, 3310183, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3310071, 'Muglash - the next lost check in 5 s (ScriptedEscortAI.cpp:323)');

DELETE FROM `generic_scripts` WHERE `id` IN (3310006, 3310007, 3310008, 3310009, 3310015, 3310016, 3310017, 3310018, 3310032, 3310033, 3310052, 3310053, 3310054, 3310069, 3310074, 3310098, 3310099, 3310110, 3310111, 3310112, 3310120, 3310121, 3310122, 3310123, 3310124, 3310125, 3310126, 3310127, 3310128, 3310129, 3310130, 3310131, 3310132, 3310133, 3310134, 3310135, 3310136, 3310137, 3310138, 3310139, 3310140, 3310141, 3310142, 3310143, 3310144, 3310145, 3310146, 3310147, 3310148, 3310149, 3310150, 3310151, 3310152, 3310153, 3310154, 3310155, 3310156, 3310157, 3310158, 3310159, 3310160, 3310161, 3310162, 3310163, 3310164, 3310165, 3310166, 3310167, 3310168, 3310169, 3310170, 3310171, 3310172, 3310173, 3310174, 3310175, 3310176, 3310177, 3310178, 3310179);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3310015, 0, 0, 70, 976, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and his group fail the quest (ScriptedEscortAI.cpp:168-178)'),
(3310015, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(3310015, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn)'),
(3310015, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'he disappears if alive and comes back at his respawn (ScriptedEscortAI.cpp:332-347)'),
(3310016, 0, 0, 26, 0, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the summon attacks Feero, its summoner (ashenvale.cpp:753-754)'),
(3310017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1309, 0, 0, 0, 0, 0, 0, 0, 0, 'the Forsaken Scout - text 1309 (ashenvale.cpp:707-711)'),
(3310017, 0, 1, 26, 0, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the summon attacks Feero, its summoner (ashenvale.cpp:753-754)'),
(3310018, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1313, 0, 0, 0, 0, 0, 0, 0, 0, 'Balizar - text 1313 (ashenvale.cpp:713-714)'),
(3310018, 0, 1, 26, 0, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the summon attacks Feero, its summoner (ashenvale.cpp:753-754)'),
(3310018, 0, 2, 0, 0, 0, 0, 0, 0, 0, 32, 18, 1499, 0, 0, 0, 0, 0, 0, 0, 0, 'Feero - text 1499 at the attack of Balizar, once an escort (ashenvale.cpp:679-690)'),
(3310052, 0, 0, 70, 6544, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and his group fail the quest (ScriptedEscortAI.cpp:168-178)'),
(3310052, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(3310052, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn)'),
(3310052, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'he disappears if alive and comes back at his respawn (ScriptedEscortAI.cpp:332-347)'),
(3310053, 0, 0, 22, 1174, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider: faction 1174 until its respawn (ashenvale.cpp:541-542)'),
(3310053, 0, 1, 39, 3310110, 3310111, 3310112, 0, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider follows Torek 2, 3 or 4 yd off, each as likely (ashenvale.cpp:559-560)'),
(3310110, 0, 0, 39, 3310120, 3310121, 3310122, 3310123, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 2 yd off Torek, at one of four angles, each as likely (ashenvale.cpp:560)'),
(3310111, 0, 0, 39, 3310124, 3310125, 3310126, 3310127, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 3 yd off Torek, at one of four angles, each as likely (ashenvale.cpp:560)'),
(3310112, 0, 0, 39, 3310128, 3310129, 3310130, 3310131, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 4 yd off Torek, at one of four angles, each as likely (ashenvale.cpp:560)'),
(3310120, 0, 0, 39, 3310132, 3310133, 3310134, 3310135, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 2 yd off Torek, at one of four angles from 16/32 to 24/32 pi, each as likely (ashenvale.cpp:560)'),
(3310121, 0, 0, 39, 3310136, 3310137, 3310138, 3310139, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 2 yd off Torek, at one of four angles from 24/32 to 32/32 pi, each as likely (ashenvale.cpp:560)'),
(3310122, 0, 0, 39, 3310140, 3310141, 3310142, 3310143, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 2 yd off Torek, at one of four angles from 32/32 to 40/32 pi, each as likely (ashenvale.cpp:560)'),
(3310123, 0, 0, 39, 3310144, 3310145, 3310146, 3310147, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 2 yd off Torek, at one of four angles from 40/32 to 48/32 pi, each as likely (ashenvale.cpp:560)'),
(3310124, 0, 0, 39, 3310148, 3310149, 3310150, 3310151, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 3 yd off Torek, at one of four angles from 16/32 to 24/32 pi, each as likely (ashenvale.cpp:560)'),
(3310125, 0, 0, 39, 3310152, 3310153, 3310154, 3310155, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 3 yd off Torek, at one of four angles from 24/32 to 32/32 pi, each as likely (ashenvale.cpp:560)'),
(3310126, 0, 0, 39, 3310156, 3310157, 3310158, 3310159, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 3 yd off Torek, at one of four angles from 32/32 to 40/32 pi, each as likely (ashenvale.cpp:560)'),
(3310127, 0, 0, 39, 3310160, 3310161, 3310162, 3310163, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 3 yd off Torek, at one of four angles from 40/32 to 48/32 pi, each as likely (ashenvale.cpp:560)'),
(3310128, 0, 0, 39, 3310164, 3310165, 3310166, 3310167, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 4 yd off Torek, at one of four angles from 16/32 to 24/32 pi, each as likely (ashenvale.cpp:560)'),
(3310129, 0, 0, 39, 3310168, 3310169, 3310170, 3310171, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 4 yd off Torek, at one of four angles from 24/32 to 32/32 pi, each as likely (ashenvale.cpp:560)'),
(3310130, 0, 0, 39, 3310172, 3310173, 3310174, 3310175, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 4 yd off Torek, at one of four angles from 32/32 to 40/32 pi, each as likely (ashenvale.cpp:560)'),
(3310131, 0, 0, 39, 3310176, 3310177, 3310178, 3310179, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider 4 yd off Torek, at one of four angles from 40/32 to 48/32 pi, each as likely (ashenvale.cpp:560)'),
(3310132, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 1.668971, 0, 'the raider follows Torek (the target), 2 yd off at 17/32 pi (ashenvale.cpp:560)'),
(3310133, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 1.865321, 0, 'the raider follows Torek (the target), 2 yd off at 19/32 pi (ashenvale.cpp:560)'),
(3310134, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 2.06167, 0, 'the raider follows Torek (the target), 2 yd off at 21/32 pi (ashenvale.cpp:560)'),
(3310135, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 2.25802, 0, 'the raider follows Torek (the target), 2 yd off at 23/32 pi (ashenvale.cpp:560)'),
(3310136, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 2.454369, 0, 'the raider follows Torek (the target), 2 yd off at 25/32 pi (ashenvale.cpp:560)'),
(3310137, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 2.650719, 0, 'the raider follows Torek (the target), 2 yd off at 27/32 pi (ashenvale.cpp:560)'),
(3310138, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 2.847068, 0, 'the raider follows Torek (the target), 2 yd off at 29/32 pi (ashenvale.cpp:560)'),
(3310139, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 3.043418, 0, 'the raider follows Torek (the target), 2 yd off at 31/32 pi (ashenvale.cpp:560)'),
(3310140, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 3.239767, 0, 'the raider follows Torek (the target), 2 yd off at 33/32 pi (ashenvale.cpp:560)'),
(3310141, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 3.436117, 0, 'the raider follows Torek (the target), 2 yd off at 35/32 pi (ashenvale.cpp:560)'),
(3310142, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 3.632467, 0, 'the raider follows Torek (the target), 2 yd off at 37/32 pi (ashenvale.cpp:560)'),
(3310143, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 3.828816, 0, 'the raider follows Torek (the target), 2 yd off at 39/32 pi (ashenvale.cpp:560)'),
(3310144, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 4.025166, 0, 'the raider follows Torek (the target), 2 yd off at 41/32 pi (ashenvale.cpp:560)'),
(3310145, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 4.221515, 0, 'the raider follows Torek (the target), 2 yd off at 43/32 pi (ashenvale.cpp:560)'),
(3310146, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 4.417865, 0, 'the raider follows Torek (the target), 2 yd off at 45/32 pi (ashenvale.cpp:560)'),
(3310147, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2, 0, 0, 4.614214, 0, 'the raider follows Torek (the target), 2 yd off at 47/32 pi (ashenvale.cpp:560)'),
(3310148, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 1.668971, 0, 'the raider follows Torek (the target), 3 yd off at 17/32 pi (ashenvale.cpp:560)'),
(3310149, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 1.865321, 0, 'the raider follows Torek (the target), 3 yd off at 19/32 pi (ashenvale.cpp:560)'),
(3310150, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 2.06167, 0, 'the raider follows Torek (the target), 3 yd off at 21/32 pi (ashenvale.cpp:560)'),
(3310151, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 2.25802, 0, 'the raider follows Torek (the target), 3 yd off at 23/32 pi (ashenvale.cpp:560)'),
(3310152, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 2.454369, 0, 'the raider follows Torek (the target), 3 yd off at 25/32 pi (ashenvale.cpp:560)'),
(3310153, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 2.650719, 0, 'the raider follows Torek (the target), 3 yd off at 27/32 pi (ashenvale.cpp:560)'),
(3310154, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 2.847068, 0, 'the raider follows Torek (the target), 3 yd off at 29/32 pi (ashenvale.cpp:560)'),
(3310155, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 3.043418, 0, 'the raider follows Torek (the target), 3 yd off at 31/32 pi (ashenvale.cpp:560)'),
(3310156, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 3.239767, 0, 'the raider follows Torek (the target), 3 yd off at 33/32 pi (ashenvale.cpp:560)'),
(3310157, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 3.436117, 0, 'the raider follows Torek (the target), 3 yd off at 35/32 pi (ashenvale.cpp:560)'),
(3310158, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 3.632467, 0, 'the raider follows Torek (the target), 3 yd off at 37/32 pi (ashenvale.cpp:560)'),
(3310159, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 3.828816, 0, 'the raider follows Torek (the target), 3 yd off at 39/32 pi (ashenvale.cpp:560)'),
(3310160, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 4.025166, 0, 'the raider follows Torek (the target), 3 yd off at 41/32 pi (ashenvale.cpp:560)'),
(3310161, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 4.221515, 0, 'the raider follows Torek (the target), 3 yd off at 43/32 pi (ashenvale.cpp:560)'),
(3310162, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 4.417865, 0, 'the raider follows Torek (the target), 3 yd off at 45/32 pi (ashenvale.cpp:560)'),
(3310163, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 4.614214, 0, 'the raider follows Torek (the target), 3 yd off at 47/32 pi (ashenvale.cpp:560)'),
(3310164, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 1.668971, 0, 'the raider follows Torek (the target), 4 yd off at 17/32 pi (ashenvale.cpp:560)'),
(3310165, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 1.865321, 0, 'the raider follows Torek (the target), 4 yd off at 19/32 pi (ashenvale.cpp:560)'),
(3310166, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 2.06167, 0, 'the raider follows Torek (the target), 4 yd off at 21/32 pi (ashenvale.cpp:560)'),
(3310167, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 2.25802, 0, 'the raider follows Torek (the target), 4 yd off at 23/32 pi (ashenvale.cpp:560)'),
(3310168, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 2.454369, 0, 'the raider follows Torek (the target), 4 yd off at 25/32 pi (ashenvale.cpp:560)'),
(3310169, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 2.650719, 0, 'the raider follows Torek (the target), 4 yd off at 27/32 pi (ashenvale.cpp:560)'),
(3310170, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 2.847068, 0, 'the raider follows Torek (the target), 4 yd off at 29/32 pi (ashenvale.cpp:560)'),
(3310171, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 3.043418, 0, 'the raider follows Torek (the target), 4 yd off at 31/32 pi (ashenvale.cpp:560)'),
(3310172, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 3.239767, 0, 'the raider follows Torek (the target), 4 yd off at 33/32 pi (ashenvale.cpp:560)'),
(3310173, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 3.436117, 0, 'the raider follows Torek (the target), 4 yd off at 35/32 pi (ashenvale.cpp:560)'),
(3310174, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 3.632467, 0, 'the raider follows Torek (the target), 4 yd off at 37/32 pi (ashenvale.cpp:560)'),
(3310175, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 3.828816, 0, 'the raider follows Torek (the target), 4 yd off at 39/32 pi (ashenvale.cpp:560)'),
(3310176, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 4.025166, 0, 'the raider follows Torek (the target), 4 yd off at 41/32 pi (ashenvale.cpp:560)'),
(3310177, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 4.221515, 0, 'the raider follows Torek (the target), 4 yd off at 43/32 pi (ashenvale.cpp:560)'),
(3310178, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 4.417865, 0, 'the raider follows Torek (the target), 4 yd off at 45/32 pi (ashenvale.cpp:560)'),
(3310179, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4, 0, 0, 4.614214, 0, 'the raider follows Torek (the target), 4 yd off at 47/32 pi (ashenvale.cpp:560)'),
(3310054, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the raider disappears and comes back at its respawn (ashenvale.cpp:458, :495)'),
(3310074, 0, 0, 70, 6641, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and his group fail the quest (ScriptedEscortAI.cpp:168-178)'),
(3310074, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(3310074, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn)'),
(3310074, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'he disappears if alive and comes back at his respawn (ScriptedEscortAI.cpp:332-347)'),
(3310032, 0, 0, 70, 6482, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and his group fail the quest (ScriptedEscortAI.cpp:168-178)'),
(3310032, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(3310032, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn)'),
(3310032, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'he disappears if alive and comes back at his respawn (ScriptedEscortAI.cpp:332-347)'),
(3310033, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3310031, 'stands at the point: idle, the path dropped, so no evade walks him on (ScriptedEscortAI.cpp:248)'),
(3310033, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3310031, 'home on the spot: a fight here ends with him back at the point (ScriptedEscortAI.cpp:211)'),
(3310033, 1, 0, 32, 3310031, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 10, counted only while he has no victim (over with the escort)'),
(3310033, 2, 0, 32, 3310031, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 10, counted only while he has no victim (over with the escort)'),
(3310033, 3, 0, 32, 3310031, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 10, counted only while he has no victim (over with the escort)'),
(3310033, 4, 0, 32, 3310031, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 10, counted only while he has no victim (over with the escort)'),
(3310033, 5, 0, 32, 3310031, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 10, counted only while he has no victim (over with the escort)'),
(3310033, 6, 0, 32, 3310031, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 6 of 10, counted only while he has no victim (over with the escort)'),
(3310033, 7, 0, 32, 3310031, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 7 of 10, counted only while he has no victim (over with the escort)'),
(3310033, 8, 0, 32, 3310031, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 8 of 10, counted only while he has no victim (over with the escort)'),
(3310033, 9, 0, 32, 3310031, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 9 of 10, counted only while he has no victim (over with the escort)'),
(3310033, 10, 0, 4, 147, 2, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(3310033, 10, 1, 62, 3310030, 1, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 3310031, 'the escort ends in success'),
(3310033, 10, 2, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn)'),
(3310033, 10, 3, 18, 0, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he disappears and comes back at his respawn (ScriptedEscortAI.cpp:275)'),
(3310098, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2232.68, -1550.47, 90, 0, 0, 'Murgut: home at the mound and the walk there (ashenvale.cpp:891-895)'),
(3310098, 0, 1, 3, 0, 0, 1, 2, 0, 0, 0, 0, 1, 0, 0, 0, 2232.68, -1550.47, 90, 0, 0, 'Murgut walks to the mound (ashenvale.cpp:894)'),
(3310069, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2232.68, -1550.47, 90, 0, 0, 'the Foulweald: home at the mound and the walk there (ashenvale.cpp:810-814)'),
(3310069, 0, 1, 3, 0, 0, 1, 2, 0, 0, 0, 0, 1, 0, 0, 0, 2232.68, -1550.47, 90, 0, 3310068, 'walks to the mound when no banner stands within 100 yd (ashenvale.cpp:813, the banner walk comes first otherwise)'),
(3310069, 0, 2, 114, 0, 3310069, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Foulweald marked as the event''s, as DefineFoulwealdMound (ashenvale.cpp:853, :900)'),
(3310099, 0, 0, 41, 0, 0, 0, 0, 178205, 100, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the banner within 100 yd of the mound goes (ashenvale.cpp:827-829)'),
(3310006, 0, 0, 10, 12921, 120000, 0, 0, 3310090, 0, 20, 18, 0, 3310069, -1, 1, 2237.48, -1524.45, 89.7827, 0, 0, 'a new Enraged Foulweald by the mound at spot 0, timed or dead 120 s (ashenvale.cpp:849-865)'),
(3310007, 0, 0, 10, 12921, 120000, 0, 0, 3310090, 0, 20, 18, 0, 3310069, -1, 1, 2202.16, -1544.48, 87.796, 0, 0, 'a new Enraged Foulweald by the mound at spot 1, timed or dead 120 s (ashenvale.cpp:849-865)'),
(3310008, 0, 0, 10, 12921, 120000, 0, 0, 3310090, 0, 20, 18, 0, 3310069, -1, 1, 2235.44, -1578.43, 86.4944, 0, 0, 'a new Enraged Foulweald by the mound at spot 2, timed or dead 120 s (ashenvale.cpp:849-865)'),
(3310009, 0, 0, 10, 12921, 120000, 0, 0, 3310090, 0, 20, 18, 0, 3310069, -1, 1, 2260.9, -1547.91, 89.1733, 0, 0, 'a new Enraged Foulweald by the mound at spot 3, timed or dead 120 s (ashenvale.cpp:849-865)');

DELETE FROM `creature_movement_template` WHERE `entry` IN (4484, 12717, 12818, 12858);
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(4484, 1, 3178.57, 188.52, 4.27, 100, 0, 0, 0),
(4484, 2, 3189.82, 198.56, 5.62, 100, 0, 0, 0),
(4484, 3, 3215.21, 185.78, 6.43, 100, 0, 0, 0),
(4484, 4, 3224.05, 183.08, 6.74, 100, 0, 0, 0),
(4484, 5, 3228.11, 194.97, 7.51, 100, 0, 0, 0),
(4484, 6, 3225.33, 201.78, 7.25, 100, 0, 0, 0),
(4484, 7, 3233.33, 226.88, 10.18, 100, 0, 0, 0),
(4484, 8, 3274.12, 225.83, 10.72, 100, 0, 0, 0),
(4484, 9, 3321.63, 209.82, 12.36, 100, 0, 0, 0),
(4484, 10, 3369.66, 226.21, 11.69, 100, 0, 0, 0),
(4484, 11, 3402.35, 227.2, 9.48, 100, 0, 0, 0),
(4484, 12, 3441.92, 224.75, 10.85, 100, 0, 0, 0),
(4484, 13, 3453.87, 220.31, 12.52, 100, 0, 0, 0),
(4484, 14, 3472.51, 213.68, 13.26, 100, 0, 0, 0),
(4484, 15, 3515.49, 212.96, 9.76, 100, 5000, 0, 0),
(4484, 16, 3516.21, 212.84, 9.52, 100, 20000, 0, 0),
(4484, 17, 3548.22, 217.12, 7.34, 100, 0, 0, 0),
(4484, 18, 3567.57, 219.43, 5.22, 100, 0, 0, 0),
(4484, 19, 3659.85, 209.68, 2.27, 100, 0, 0, 0),
(4484, 20, 3734.9, 177.64, 6.75, 100, 0, 0, 0),
(4484, 21, 3760.24, 162.51, 7.49, 100, 5000, 0, 0),
(4484, 22, 3761.58, 161.14, 7.37, 100, 20000, 0, 0),
(4484, 23, 3801.17, 129.87, 9.38, 100, 0, 0, 0),
(4484, 24, 3815.53, 118.53, 10.14, 100, 0, 0, 0),
(4484, 25, 3894.58, 44.88, 15.49, 100, 0, 0, 0),
(4484, 26, 3972.83, 0.42, 17.34, 100, 0, 0, 0),
(4484, 27, 4026.41, -7.63, 16.77, 100, 0, 0, 0),
(4484, 28, 4086.24, 12.32, 16.12, 100, 0, 0, 0),
(4484, 29, 4158.79, 50.67, 25.86, 100, 0, 0, 0),
(4484, 30, 4223.48, 99.52, 35.47, 100, 5000, 0, 0),
(4484, 31, 4224.28, 100.02, 35.49, 100, 10000, 0, 0),
(4484, 32, 4243.45, 117.44, 38.83, 100, 0, 0, 0),
(4484, 33, 4264.18, 134.22, 42.96, 100, 0, 0, 0),
(12717, 1, 3346.25, 1007.88, 3.59, 100, 0, 0, 0),
(12717, 2, 3367.39, 1011.51, 3.72, 100, 0, 0, 0),
(12717, 3, 3418.64, 1013.96, 2.905, 100, 0, 0, 0),
(12717, 4, 3426.84, 1015.1, 3.449, 100, 0, 0, 0),
(12717, 5, 3437.03, 1020.79, 2.742, 100, 0, 0, 0),
(12717, 6, 3460.56, 1024.26, 1.353, 100, 0, 0, 0),
(12717, 7, 3479.87, 1037.96, 1.023, 100, 0, 0, 0),
(12717, 8, 3490.53, 1043.35, 3.338, 100, 0, 0, 0),
(12717, 9, 3504.28, 1047.77, 8.205, 100, 0, 0, 0),
(12717, 10, 3510.73, 1049.79, 12.143, 100, 0, 0, 0),
(12717, 11, 3514.41, 1051.17, 13.235, 100, 0, 0, 0),
(12717, 12, 3516.94, 1052.91, 12.918, 100, 0, 0, 0),
(12717, 13, 3523.64, 1056.3, 7.563, 100, 0, 0, 0),
(12717, 14, 3531.94, 1059.86, 6.175, 100, 0, 0, 0),
(12717, 15, 3535.48, 1069.96, 1.697, 100, 0, 0, 0),
(12717, 16, 3546.98, 1093.49, 0.68, 100, 0, 0, 0),
(12717, 17, 3549.73, 1101.88, -1.123, 100, 0, 0, 0),
(12717, 18, 3555.14, 1116.99, -4.326, 100, 0, 0, 0),
(12717, 19, 3571.94, 1132.18, -0.634, 100, 0, 0, 0),
(12717, 20, 3574.28, 1137.58, 3.684, 100, 0, 0, 0),
(12717, 21, 3579.31, 1137.25, 8.205, 100, 0, 0, 0),
(12717, 22, 3590.22, 1143.65, 8.291, 100, 0, 0, 0),
(12717, 23, 3595.97, 1145.83, 6.773, 100, 0, 0, 0),
(12717, 24, 3603.65, 1146.92, 9.763, 100, 0, 0, 0),
(12717, 25, 3607.08, 1146.01, 10.692, 100, 5000, 0, 0),
(12717, 26, 3614.52, 1142.63, 10.248, 100, 0, 0, 0),
(12717, 27, 3616.66, 1140.84, 10.682, 100, 3000, 0, 0),
(12717, 28, 3621.08, 1138.11, 10.369, 100, 0, 0, 0),
(12717, 29, 3615.48, 1145.53, 9.614, 100, 0, 0, 0),
(12717, 30, 3607.19, 1152.72, 8.871, 100, 0, 0, 0),
(12818, 1, 3347.25, -694.701, 159.926, 100, 0, 0, 0),
(12818, 2, 3341.53, -694.726, 161.125, 100, 4000, 0, 0),
(12818, 3, 3338.35, -686.088, 163.444, 100, 0, 0, 0),
(12818, 4, 3352.74, -677.722, 162.316, 100, 0, 0, 0),
(12818, 5, 3370.29, -669.367, 160.751, 100, 0, 0, 0),
(12818, 6, 3381.48, -659.449, 162.545, 100, 0, 0, 0),
(12818, 7, 3389.55, -648.5, 163.652, 100, 0, 0, 0),
(12818, 8, 3396.65, -641.509, 164.216, 100, 0, 0, 0),
(12818, 9, 3410.5, -634.3, 165.773, 100, 0, 0, 0),
(12818, 10, 3418.46, -631.792, 166.478, 100, 0, 0, 0),
(12818, 11, 3429.5, -631.589, 166.921, 100, 0, 0, 0),
(12818, 12, 3434.95, -629.245, 168.334, 100, 0, 0, 0),
(12818, 13, 3438.93, -618.503, 171.503, 100, 0, 0, 0),
(12818, 14, 3444.22, -609.294, 173.078, 100, 1000, 0, 0),
(12818, 15, 3460.51, -593.794, 174.342, 100, 0, 0, 0),
(12818, 16, 3480.28, -578.21, 176.652, 100, 0, 0, 0),
(12818, 17, 3492.91, -562.335, 181.396, 100, 0, 0, 0),
(12818, 18, 3495.23, -550.978, 184.652, 100, 0, 0, 0),
(12818, 19, 3496.25, -529.194, 188.172, 100, 0, 0, 0),
(12818, 20, 3497.62, -510.411, 188.345, 100, 1000, 0, 0),
(12818, 21, 3498.5, -497.788, 185.806, 100, 0, 0, 0),
(12818, 22, 3484.22, -489.718, 182.39, 100, 4000, 0, 0),
(12818, 23, 3388.87, -436.21, 151.419, 100, 0, 0, 0),
(12818, 24, 3330.16, -451.637, 151.683, 100, 0, 0, 0),
(12818, 25, 3284.42, -517.906, 154.202, 100, 0, 0, 0),
(12818, 26, 3232.97, -518.482, 147.866, 100, 10000, 0, 0),
(12858, 1, 1782.63, -2241.11, 109.73, 100, 5000, 0, 0),
(12858, 2, 1788.88, -2240.17, 111.71, 100, 0, 0, 0),
(12858, 3, 1797.49, -2238.11, 112.31, 100, 0, 0, 0),
(12858, 4, 1803.83, -2232.77, 111.22, 100, 0, 0, 0),
(12858, 5, 1806.65, -2217.83, 107.36, 100, 0, 0, 0),
(12858, 6, 1811.81, -2208.01, 107.45, 100, 0, 0, 0),
(12858, 7, 1820.85, -2190.82, 100.49, 100, 0, 0, 0),
(12858, 8, 1829.6, -2177.49, 96.44, 100, 0, 0, 0),
(12858, 9, 1837.98, -2164.19, 96.71, 100, 0, 0, 0),
(12858, 10, 1839.99, -2149.29, 96.78, 100, 0, 0, 0),
(12858, 11, 1835.14, -2134.98, 96.8, 100, 0, 0, 0),
(12858, 12, 1823.57, -2118.27, 97.43, 100, 0, 0, 0),
(12858, 13, 1814.99, -2110.35, 98.38, 100, 0, 0, 0),
(12858, 14, 1806.6, -2103.09, 99.19, 100, 0, 0, 0),
(12858, 15, 1798.27, -2095.77, 100.04, 100, 0, 0, 0),
(12858, 16, 1783.59, -2079.92, 100.81, 100, 0, 0, 0),
(12858, 17, 1776.79, -2069.48, 101.77, 100, 0, 0, 0),
(12858, 18, 1776.82, -2054.59, 109.82, 100, 0, 0, 0),
(12858, 19, 1776.88, -2047.56, 109.83, 100, 0, 0, 0),
(12858, 20, 1776.86, -2036.55, 109.83, 100, 0, 0, 0),
(12858, 21, 1776.9, -2024.56, 109.83, 100, 0, 0, 0),
(12858, 22, 1776.87, -2028.31, 109.83, 100, 60000, 0, 0),
(12858, 23, 1776.9, -2028.3, 109.83, 100, 0, 0, 0);
