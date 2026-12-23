-- 2026-11-16 Silithus: the fourth part of the scripts of mod-zone-silithus as rows (Field Duty for the Horde and the
-- Scarab Gong's opening), for a world where the module is not loaded. With it loaded the rows idle.
-- Krug Skullsplit's menu starts the event: his speech, the Hive'Regal Hunter-Killer's walk and fight, Merok Longstride's
-- and Shadow Priestess Shai's assist and spells, the grunts' watch and yell, the reset, and quest 8732 offered only
-- after a win. The turn-in of quest 8743 at the Scarab Gong counts the ring, and the first ring opens the gates.
-- Needs core bd5e5f2d4 or later.
-- Rows 5501801-5501891 and end rows 8743.
-- Load: run into the world database, then restart the world server.

DELETE FROM `conditions` WHERE `condition_entry` IN (5501854, 5501855, 5501856, 5501857, 5501858, 5501859, 5501860, 5501861, 5501862, 5501863, 5501864, 5501865, 5501866, 5501867, 5501868, 5501869, 5501870, 5501871, 5501872, 5501873, 5501874, 5501875, 5501876, 5501877, 5501878, 5501879, 5501880, 5501881, 5501882, 5501883, 5501884, 5501885, 5501886, 5501887, 5501888, 5501889, 5501890, 5501891);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(5501854, 9, 8731, 1, 0, 0, 0),
(5501855, -1, 5501854, 329152, 0, 0, 0),
(5501856, 20, 15613, 100, 0, 0, 2),
(5501857, 20, 15615, 100, 0, 0, 2),
(5501858, 71, 0, 1, 2, 0, 2),
(5501859, 44, 1, 0, 0, 0, 1),
(5501860, 41, 80, 2, 3, 0, 0),
(5501861, -1, 229561, 531412, 5501860, 0, 0),
(5501862, 1, 15507, 0, 0, 0, 3),
(5501863, -1, 5500918, 5501862, 0, 0, 0),
(5501864, 1, 17146, -1, 0, 0, 1),
(5501865, -1, 5500918, 5501864, 0, 0, 0),
(5501866, 20, 15620, 100, 0, 0, 1),
(5501867, 20, 15620, 100, 1, 0, 1),
(5501868, 20, 15620, 100, 1, 0, 0),
(5501869, -1, 5501866, 5501867, 0, 0, 0),
(5501870, -1, 5501866, 5501868, 229537, 0, 0),
(5501871, -1, 329152, 5501859, 0, 0, 0),
(5501872, -1, 409407, 5501192, 0, 0, 0),
(5501873, 20, 15620, 100, 0, 0, 3),
(5501874, 20, 15620, 100, 1, 0, 2),
(5501875, -1, 531333, 5501873, 5501874, 0, 0),
(5501876, 38, 5, 1, 4, 0, 0),
(5501877, 70, 30053, 0, 0, 1, 0),
(5501878, 21, 176146, 150, 0, 0, 2),
(5501879, 21, 176148, 150, 0, 0, 2),
(5501880, 21, 176147, 150, 0, 0, 2),
(5501881, 21, 180322, 150, 0, 0, 2),
(5501882, -1, 5501878, 5501879, 5501880, 5501881, 0),
(5501883, 20, 15381, 180, 0, 0, 2),
(5501884, 20, 15381, 180, 0, 0, 3),
(5501885, 16, 15612, 0, 0, 0, 2),
(5501886, -1, 5501885, 230000, 0, 0, 0),
(5501887, 80, 5501886, 200, 2, 1, 3),
(5501888, -1, 5501885, 229537, 0, 0, 0),
(5501889, 80, 5501888, 200, 2, 1, 2),
(5501890, -1, 5501854, 5501889, 0, 0, 0),
(5501891, -2, 5501887, 5501890, 0, 0, 0);

-- A condition other migrations write too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(119, 43, 0, 0, 0, 0, 0),
(121, 46, 0, 0, 0, 0, 1),
(229525, 71, 0, 0, 0, 0, 0),
(229537, 71, 0, 2, 0, 0, 0),
(229561, 71, 1, 0, 0, 0, 2),
(329152, 71, 0, 0, 0, 0, 2),
(409407, 71, 0, 1, 0, 0, 2),
(531333, 71, 0, 3, 0, 0, 2),
(531412, 71, 2, 1, 1, 0, 2),
(533295, 71, 3, 1, 0, 0, 0),
(533393, 71, 2, 1, 0, 0, 0),
(800010, 55, 0, 0, 0, 0, 0),
(5500003, 106, 0, 0, 0, 0, 3),
(5500659, 106, 0, 0, 0, 0, 2),
(5500918, 104, 0, 0, 0, 0, 3),
(5501192, 44, 1, 0, 0, 0, 0);

DELETE FROM `broadcast_text` WHERE `entry` IN (5501801, 5501802, 5501803, 5501804, 5501805, 5501806, 5501807, 5501808, 5501809);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(5501801, 'Lok''tar Ogar!', 'Lok''tar Ogar!', 0, 0, 1, 22, 0, 0, 0, 0, 0),
(5501802, 'Get into the ranks! Fighting alongside the Orgrimmar Legion is no easy task. The recruits these elves from the Cenarion Circle keep sending us never last long.', 'Get into the ranks! Fighting alongside the Orgrimmar Legion is no easy task. The recruits these elves from the Cenarion Circle keep sending us never last long.', 0, 0, 1, 0, 0, 0, 0, 0, 0),
(5501803, 'Our scouts have reported that a Silithid attempt to take out this outpost is likely to occur very soon.', 'Our scouts have reported that a Silithid attempt to take out this outpost is likely to occur very soon.', 0, 0, 1, 0, 0, 0, 0, 0, 0),
(5501804, 'Be ready! If I am to sign those papers, you''re gonna have to...', 'Be ready! If I am to sign those papers, you''re gonna have to...', 0, 0, 1, 0, 0, 0, 0, 0, 0),
(5501805, 'Krug suddenly halts, his eyes caught by a motion down in the Hive.', 'Krug suddenly halts, his eyes caught by a motion down in the Hive.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(5501806, 'Look! Something''s coming!', 'Look! Something''s coming!', 0, 0, 1, 5, 0, 0, 0, 0, 0),
(5501807, 'Shai, Merok! To my side!', 'Shai, Merok! To my side!', 0, 0, 1, 22, 0, 0, 0, 0, 0),
(5501808, 'Strength and Honor!', 'Strength and Honor!', 1, 0, 1, 22, 0, 0, 0, 0, 0),
(5501809, 'FOR THE HORDE!', 'FOR THE HORDE!', 1, 0, 1, 0, 0, 0, 0, 0, 0);

DELETE FROM `gossip_scripts` WHERE `id` IN (5501812);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5501812, 0, 0, 32, 329152, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - the event only from its start state (npc_krug_skullsplit.h:91)'),
(5501812, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5501801, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - says text 5501801 (npc_krug_skullsplit.h:93)'),
(5501812, 0, 2, 39, 5501813, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - the speech starts (npc_krug_skullsplit.h:95)'),
(5501812, 0, 3, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - no quest giver (npc_krug_skullsplit.h:118)'),
(5501812, 0, 4, 10, 15620, 450000, 0, 0, 0, 0, 0, 8, 2, 5501815, -1, 4, -7765.0, 536.0, -43.0, 0.8, 0, 'Krug - summons the Hive''Regal Hunter-Killer, 450 s out of a fight, its walk started (npc_krug_skullsplit.h:99-107, defines.h:18)'),
(5501812, 0, 5, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - its data 0 1 (the event started, npc_krug_skullsplit.h:111)'),
(5501812, 0, 6, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - its data 2 0 (Merok not found yet, npc_krug_skullsplit.h:133)'),
(5501812, 0, 7, 114, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5501856, 'Krug - its data 2 1 (Merok alive within 100 yd, npc_krug_skullsplit.h:136)'),
(5501812, 0, 8, 114, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - its data 3 0 (Shai not found yet, npc_krug_skullsplit.h:134)'),
(5501812, 0, 9, 114, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5501857, 'Krug - its data 3 1 (Shai alive within 100 yd, npc_krug_skullsplit.h:139)');

DELETE FROM `gossip_menu` WHERE `entry` IN (5501810, 5501811);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(5501810, 8059, 0, 0),
(5501811, 8059, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (5501810, 5501811);
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(5501810, 0, 0, 'Continue.', 0, 1, 1, 5501811, 0, 0, 0, 0, '', 0, 5501855),
(5501811, 0, 0, 'Very well, let''s go!', 0, 1, 1, -1, 0, 5501812, 0, 0, '', 0, 0);

DELETE FROM `creature_ai_scripts` WHERE `id` IN (5501821, 5501822, 5501823, 5501824, 5501825, 5501826, 5501827, 5501828, 5501829, 5501830, 5501831, 5501832, 5501833, 5501834, 5501835, 5501836, 5501837, 5501838, 5501839, 5501840, 5501841, 5501842, 5501843, 5501844, 5501845, 5501846, 5501847, 5501848, 5501849, 5501850, 5501851, 5501852, 5501853);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5501821, 0, 0, 114, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - the event complete (npc_krug_skullsplit.h:125)'),
(5501821, 0, 1, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501813, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - the speech stops (npc_krug_skullsplit.h:126)'),
(5501821, 0, 2, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - quest giver again (npc_krug_skullsplit.h:128)'),
(5501821, 0, 3, 115, 5501824, 1800000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - the reset in 30 min (npc_krug_skullsplit.h:124)'),
(5501822, 0, 0, 39, 5501814, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - reset (npc_krug_skullsplit.h:168)'),
(5501823, 0, 0, 39, 5501814, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - reset (npc_krug_skullsplit.h:174)'),
(5501824, 0, 0, 39, 5501814, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - reset (npc_krug_skullsplit.h:188)'),
(5501825, 0, 0, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - GCD off (npc_krug_skullsplit.h:58)'),
(5501826, 0, 0, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - GCD off (npc_krug_skullsplit.h:21)'),
(5501827, 0, 0, 15, 16856, 16384, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 229561, 'Krug - casts 16856 on himself (npc_krug_skullsplit.h:283)'),
(5501827, 0, 1, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - GCD on (npc_krug_skullsplit.h:285)'),
(5501827, 0, 2, 115, 5501826, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - GCD 1.5 s (npc_krug_skullsplit.h:285)'),
(5501828, 0, 0, 15, 15548, 16384, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 229561, 'Krug - casts 15548 on himself (npc_krug_skullsplit.h:292)'),
(5501828, 0, 1, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - GCD on (npc_krug_skullsplit.h:294)'),
(5501828, 0, 2, 115, 5501826, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - GCD 1.5 s (npc_krug_skullsplit.h:294)'),
(5501829, 0, 0, 18, 0, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0, 0, 0, 0, 229525, 'Hunter-Killer - despawns (npc_krug_skullsplit.h:261)'),
(5501830, 0, 0, 15, 15588, 16384, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hunter-Killer - casts 15588 on the victim (npc_hiveregal_hunterkiller.h:125)'),
(5501831, 0, 0, 15, 11427, 16384, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hunter-Killer - casts 11427 on the victim (npc_hiveregal_hunterkiller.h:146)'),
(5501832, 0, 0, 15, 25815, 16384, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hunter-Killer - casts 25815 on the victim (npc_hiveregal_hunterkiller.h:155)'),
(5501833, 0, 0, 107, 1, 0, 0, 0, 30, 5, 36, 24, 0, 0, 0, 0, 0, 0, 0, 0, 5501876, 'Hunter-Killer - remembers the player (npc_hiveregal_hunterkiller.h:66-80)'),
(5501833, 0, 1, 15, 25821, 16384, 0, 0, 1, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hunter-Killer - casts 25821 on him (npc_hiveregal_hunterkiller.h:136)'),
(5501834, 0, 0, 115, 5501835, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - the poll armed (npc_merok_longstride.h:33)'),
(5501835, 0, 0, 39, 5501816, 0, 0, 0, 15612, 60, 8, 16, 100, 0, 0, 0, 0, 0, 0, 0, 119, 'Merok - Krug within 60 yd in a fight: his victim (npc_merok_longstride.h:40-47)'),
(5501835, 0, 1, 39, 5501816, 0, 0, 0, 15615, 60, 8, 16, 100, 0, 0, 0, 0, 0, 0, 0, 119, 'Merok - Shai within 60 yd in a fight: her victim (npc_merok_longstride.h:53-60)'),
(5501835, 0, 2, 39, 5501817, 0, 0, 0, 15620, 60, 8, 16, 100, 0, 0, 0, 0, 0, 0, 0, 5501192, 'Merok - the Hunter-Killer within 60 yd, alive and hostile (npc_merok_longstride.h:66-70)'),
(5501836, 0, 0, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD on (npc_merok_longstride.h:27)'),
(5501836, 0, 1, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - Healing Wave not ready (npc_merok_longstride.h:28)'),
(5501837, 0, 0, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD off (npc_merok_longstride.h:14)'),
(5501838, 0, 0, 114, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - Healing Wave ready (npc_merok_longstride.h:17)'),
(5501839, 0, 0, 15, 15982, 16384, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 5501861, 'Merok - Healing Wave on himself under 80 % (npc_merok_longstride.h:105)'),
(5501839, 0, 1, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD on (npc_merok_longstride.h:107)'),
(5501839, 0, 2, 115, 5501837, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD 1.5 s (npc_merok_longstride.h:107)'),
(5501839, 0, 3, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - Healing Wave not ready (npc_merok_longstride.h:108)'),
(5501839, 0, 4, 115, 5501838, 2000, 0, 6000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - Healing Wave in 2-6 s (npc_merok_longstride.h:108)'),
(5501840, 0, 0, 15, 15982, 16384, 0, 0, 15612, 35, 8, 24, 0, 0, 0, 0, 0, 0, 0, 0, 5501861, 'Merok - Healing Wave on Krug within 35 yd under 80 % (npc_merok_longstride.h:121)'),
(5501840, 0, 1, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD on (npc_merok_longstride.h:123)'),
(5501840, 0, 2, 115, 5501837, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD 1.5 s (npc_merok_longstride.h:123)'),
(5501840, 0, 3, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - Healing Wave not ready (npc_merok_longstride.h:124)'),
(5501840, 0, 4, 115, 5501838, 2000, 0, 6000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - Healing Wave in 2-6 s (npc_merok_longstride.h:124)'),
(5501841, 0, 0, 15, 15982, 16384, 0, 0, 15615, 35, 8, 24, 0, 0, 0, 0, 0, 0, 0, 0, 5501861, 'Merok - Healing Wave on Shai within 35 yd under 80 % (npc_merok_longstride.h:138)'),
(5501841, 0, 1, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD on (npc_merok_longstride.h:140)'),
(5501841, 0, 2, 115, 5501837, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD 1.5 s (npc_merok_longstride.h:140)'),
(5501841, 0, 3, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - Healing Wave not ready (npc_merok_longstride.h:141)'),
(5501841, 0, 4, 115, 5501838, 2000, 0, 6000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - Healing Wave in 2-6 s (npc_merok_longstride.h:141)'),
(5501842, 0, 0, 15, 15507, 16384, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 229561, 'Merok - Lightning Shield on himself (npc_merok_longstride.h:151)'),
(5501842, 0, 1, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD on (npc_merok_longstride.h:154)'),
(5501842, 0, 2, 115, 5501837, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD 1.5 s (npc_merok_longstride.h:154)'),
(5501843, 0, 0, 15, 15616, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 229561, 'Merok - Flame Shock on the victim (npc_merok_longstride.h:162)'),
(5501843, 0, 1, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD on (npc_merok_longstride.h:165)'),
(5501843, 0, 2, 115, 5501837, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD 1.5 s (npc_merok_longstride.h:165)'),
(5501844, 0, 0, 15, 15982, 16384, 0, 0, 60, 1, 15, 24, 0, 0, 0, 0, 0, 0, 0, 0, 5501861, 'Merok - Healing Wave on the friend within 60 yd of the lowest health under 80 % (npc_merok_longstride.h:177)'),
(5501844, 0, 1, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD on (npc_merok_longstride.h:179)'),
(5501844, 0, 2, 115, 5501837, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - GCD 1.5 s (npc_merok_longstride.h:179)'),
(5501844, 0, 3, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - Healing Wave not ready (npc_merok_longstride.h:180)'),
(5501844, 0, 4, 115, 5501838, 2000, 0, 6000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Merok - Healing Wave in 2-6 s (npc_merok_longstride.h:180)'),
(5501845, 0, 0, 115, 5501846, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shai - the poll armed (npc_shadow_priestess_shai.h:31)'),
(5501846, 0, 0, 39, 5501817, 0, 0, 0, 15620, 100, 8, 16, 100, 0, 0, 0, 0, 0, 0, 0, 5501192, 'Shai - the Hunter-Killer within 100 yd, alive and hostile (npc_shadow_priestess_shai.h:37-41)'),
(5501847, 0, 0, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shai - GCD on (npc_shadow_priestess_shai.h:27)'),
(5501848, 0, 0, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shai - GCD off (npc_shadow_priestess_shai.h:14)'),
(5501849, 0, 0, 15, 17146, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 229561, 'Shai - casts 17146 on the victim (npc_shadow_priestess_shai.h:69)'),
(5501849, 0, 1, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shai - GCD on (npc_shadow_priestess_shai.h:72)'),
(5501849, 0, 2, 115, 5501848, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shai - GCD 1.5 s (npc_shadow_priestess_shai.h:72)'),
(5501850, 0, 0, 15, 17194, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 229561, 'Shai - casts 17194 on the victim (npc_shadow_priestess_shai.h:80)'),
(5501850, 0, 1, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shai - GCD on (npc_shadow_priestess_shai.h:83)'),
(5501850, 0, 2, 115, 5501848, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shai - GCD 1.5 s (npc_shadow_priestess_shai.h:83)'),
(5501851, 0, 0, 115, 5501852, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'grunt - the poll armed (npc_orgrimmar_legion_grunt.h:34)'),
(5501852, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 5501869, 'grunt - neither alive nor dead within 100 yd: waiting (npc_orgrimmar_legion_grunt.h:36-46)'),
(5501852, 0, 1, 115, 5501853, 0, 0, 0, 0, 0, 0, 4, 0, 0, 3, 0, 0, 0, 0, 0, 5501869, 'grunt - the yell timer reset (npc_orgrimmar_legion_grunt.h:45)'),
(5501852, 0, 2, 1, 30, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 5501870, 'grunt - his corpse while fighting: emote state none (npc_orgrimmar_legion_grunt.h:47-53)'),
(5501852, 0, 3, 115, 5501853, 3000, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 5501870, 'grunt - the yell in 3 s (npc_orgrimmar_legion_grunt.h:21, npc_orgrimmar_legion_grunt.h:58)'),
(5501852, 0, 4, 114, 0, 3, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 5501870, 'grunt - dead (npc_orgrimmar_legion_grunt.h:51)'),
(5501852, 0, 5, 1, 375, 0, 0, 0, 15620, 100, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5501871, 'grunt - alive and friendly while waiting: ready (npc_orgrimmar_legion_grunt.h:69-75)'),
(5501852, 0, 6, 114, 0, 1, 0, 0, 15620, 100, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5501871, 'grunt - seen (npc_orgrimmar_legion_grunt.h:73)'),
(5501852, 0, 7, 39, 5501817, 0, 0, 0, 15620, 100, 8, 16, 100, 0, 0, 0, 0, 0, 0, 0, 5501872, 'grunt - hostile once seen: attacks (npc_orgrimmar_legion_grunt.h:78-84)'),
(5501852, 0, 8, 114, 0, 2, 0, 0, 15620, 100, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5501872, 'grunt - fighting (npc_orgrimmar_legion_grunt.h:82)'),
(5501853, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5501809, 0, 0, 0, 0, 0, 0, 0, 0, 'grunt - yells text 5501809 (npc_orgrimmar_legion_grunt.h:61)'),
(5501853, 0, 1, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'grunt - waiting (npc_orgrimmar_legion_grunt.h:63)');

DELETE FROM `creature_ai_events` WHERE `id` IN (5501821, 5501822, 5501823, 5501824, 5501825, 5501826, 5501827, 5501828, 5501829, 5501830, 5501831, 5501832, 5501833, 5501834, 5501835, 5501836, 5501837, 5501838, 5501839, 5501840, 5501841, 5501842, 5501843, 5501844, 5501845, 5501846, 5501847, 5501848, 5501849, 5501850, 5501851, 5501852, 5501853);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(5501821, 15612, 0, 25, 0, 100, 1, 15620, 0, 0, 0, 5501821, 0, 0, 'Krug - the Hunter-Killer died: the event won (npc_krug_skullsplit.h:156-162)'),
(5501822, 15612, 5501858, 26, 0, 100, 1, 15620, 0, 0, 0, 5501822, 0, 0, 'Krug - the Hunter-Killer gone before a win: the event reset (npc_krug_skullsplit.h:164-170)'),
(5501823, 15612, 0, 6, 0, 100, 0, 0, 0, 0, 0, 5501823, 0, 0, 'Krug - death: the event reset (npc_krug_skullsplit.h:172-175)'),
(5501824, 15612, 0, 38, 0, 100, 128, 0, 0, 0, 0, 5501824, 0, 0, 'Krug - 30 min after the win: the event reset (npc_krug_skullsplit.h:184-192)'),
(5501825, 15612, 0, 4, 0, 100, 0, 0, 0, 0, 0, 5501825, 0, 0, 'Krug - aggro: GCD off, his Reset (npc_krug_skullsplit.h:58)'),
(5501826, 15612, 5500659, 0, 0, 100, 16512, 0, 0, 0, 0, 5501826, 0, 0, 'Krug - GCD over (npc_krug_skullsplit.h:21)'),
(5501827, 15612, 5500659, 0, 0, 100, 16521, 5000, 8000, 5000, 8000, 5501827, 0, 0, 'Krug - spell 16856 with a victim, its timer and the GCD ready (npc_krug_skullsplit.h:22, npc_krug_skullsplit.h:283)'),
(5501828, 15612, 5500659, 0, 0, 100, 16521, 10000, 15000, 10000, 15000, 5501828, 0, 0, 'Krug - spell 15548 with a victim, its timer and the GCD ready (npc_krug_skullsplit.h:23, npc_krug_skullsplit.h:292)'),
(5501829, 15620, 0, 38, 0, 100, 129, 0, 0, 1, 1, 5501829, 0, 0, 'Hunter-Killer - each update: gone when Krug''s event is not on (npc_krug_skullsplit.h:257-264)'),
(5501830, 15620, 5500918, 0, 0, 100, 16517, 17000, 17000, 20000, 20000, 5501830, 0, 0, 'Hunter-Killer - spell 15588 on the victim (npc_hiveregal_hunterkiller.h:59, npc_hiveregal_hunterkiller.h:125-126)'),
(5501831, 15620, 5500918, 0, 0, 100, 16517, 4000, 8000, 5000, 12000, 5501831, 0, 0, 'Hunter-Killer - spell 11427 on the victim (npc_hiveregal_hunterkiller.h:61, npc_hiveregal_hunterkiller.h:146-147)'),
(5501832, 15620, 5500918, 0, 0, 100, 16517, 5000, 10000, 58000, 63000, 5501832, 0, 0, 'Hunter-Killer - spell 25815 on the victim (npc_hiveregal_hunterkiller.h:62, npc_hiveregal_hunterkiller.h:155-156)'),
(5501833, 15620, 5500918, 0, 0, 100, 16525, 15000, 20000, 30000, 35000, 5501833, 0, 0, 'Hunter-Killer - Charge on the first player of his threat list 5-30 yd away (npc_hiveregal_hunterkiller.h:60, npc_hiveregal_hunterkiller.h:134-137)'),
(5501834, 15613, 0, 11, 0, 100, 1, 0, 0, 0, 0, 5501834, 0, 0, 'Merok - spawned: the assist poll (npc_merok_longstride.h:33-71)'),
(5501835, 15613, 5500003, 38, 0, 100, 129, 0, 0, 1, 1, 5501835, 0, 0, 'Merok - each update without a victim: assist (npc_merok_longstride.h:34-71)'),
(5501836, 15613, 0, 4, 0, 100, 0, 0, 0, 0, 0, 5501836, 0, 0, 'Merok - aggro: GCD and Healing Wave as his Reset left them (npc_merok_longstride.h:27-28)'),
(5501837, 15613, 5500918, 0, 0, 100, 16512, 1500, 1500, 0, 0, 5501837, 0, 0, 'Merok - GCD over (npc_merok_longstride.h:14)'),
(5501838, 15613, 5500918, 0, 0, 100, 16512, 2000, 6000, 0, 0, 5501838, 0, 0, 'Merok - Healing Wave ready (npc_merok_longstride.h:17)'),
(5501839, 15613, 5500918, 0, 0, 100, 16525, 0, 0, 1000, 1000, 5501839, 0, 0, 'Merok - Healing Wave on himself under 80 % (npc_merok_longstride.h:101)'),
(5501840, 15613, 5500918, 0, 0, 100, 16525, 0, 0, 1000, 1000, 5501840, 0, 0, 'Merok - Healing Wave on Krug within 35 yd under 80 % (npc_merok_longstride.h:115)'),
(5501841, 15613, 5500918, 0, 0, 100, 16525, 0, 0, 1000, 1000, 5501841, 0, 0, 'Merok - Healing Wave on Shai within 35 yd under 80 % (npc_merok_longstride.h:132)'),
(5501842, 15613, 5501863, 0, 0, 100, 16525, 4000, 8000, 4000, 8000, 5501842, 0, 0, 'Merok - Lightning Shield, its timer ticking without the aura (npc_merok_longstride.h:92-98, npc_merok_longstride.h:149)'),
(5501843, 15613, 5500918, 0, 0, 100, 20621, 3000, 3000, 12000, 15000, 5501843, 0, 0, 'Merok - Flame Shock on the victim (npc_merok_longstride.h:16, npc_merok_longstride.h:160)'),
(5501844, 15613, 5500918, 0, 0, 100, 16525, 0, 0, 1000, 1000, 5501844, 0, 0, 'Merok - Healing Wave on the friend within 60 yd of the lowest health under 80 % (npc_merok_longstride.h:171)'),
(5501845, 15615, 0, 11, 0, 100, 1, 0, 0, 0, 0, 5501845, 0, 0, 'Shai - spawned: the assist poll (npc_shadow_priestess_shai.h:31-43)'),
(5501846, 15615, 5500003, 38, 0, 100, 129, 0, 0, 1, 1, 5501846, 0, 0, 'Shai - each update without a victim: the Hunter-Killer (npc_shadow_priestess_shai.h:32-43)'),
(5501847, 15615, 0, 4, 0, 100, 0, 0, 0, 0, 0, 5501847, 0, 0, 'Shai - aggro: GCD as her Reset left it (npc_shadow_priestess_shai.h:27)'),
(5501848, 15615, 5500918, 0, 0, 100, 16512, 1500, 1500, 0, 0, 5501848, 0, 0, 'Shai - GCD over (npc_shadow_priestess_shai.h:14)'),
(5501849, 15615, 5501865, 0, 0, 100, 20621, 500, 500, 2000, 5000, 5501849, 0, 0, 'Shai - Shadow Word: Pain, its timer ticking while the victim has none (npc_shadow_priestess_shai.h:18, npc_shadow_priestess_shai.h:64)'),
(5501850, 15615, 5500918, 0, 0, 100, 20621, 2000, 2000, 6000, 10000, 5501850, 0, 0, 'Shai - Mind Blast (npc_shadow_priestess_shai.h:16, npc_shadow_priestess_shai.h:78)'),
(5501851, 15616, 0, 11, 0, 100, 1, 0, 0, 0, 0, 5501851, 0, 0, 'grunt - spawned: the poll (npc_orgrimmar_legion_grunt.h:34)'),
(5501852, 15616, 0, 38, 0, 100, 129, 0, 0, 1, 1, 5501852, 0, 0, 'grunt - each update: the Hunter-Killer within 100 yd (npc_orgrimmar_legion_grunt.h:34-86)'),
(5501853, 15616, 5501875, 38, 0, 100, 128, 0, 0, 0, 0, 5501853, 0, 0, 'grunt - 3 s after the kill: the yell (npc_orgrimmar_legion_grunt.h:55-64)');

DELETE FROM `generic_scripts` WHERE `id` IN (5501813, 5501814, 5501815, 5501816, 5501817, 5501818, 5501819, 5501820);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5501813, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 512, 5501802, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - says text 5501802 (npc_krug_skullsplit.h:203)'),
(5501813, 20000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 512, 5501803, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - says text 5501803 (npc_krug_skullsplit.h:209)'),
(5501813, 30000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 512, 5501804, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - says text 5501804 (npc_krug_skullsplit.h:215)'),
(5501813, 40000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 512, 5501805, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - says text 5501805 (npc_krug_skullsplit.h:221)'),
(5501813, 46500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 512, 5501806, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - says text 5501806 (npc_krug_skullsplit.h:227)'),
(5501813, 47500, 0, 3, 0, 0, 0, 3, 46168, 0, 9, 530, 0, 0, 0, 0, -7542.45, 720.155, -15.6801, 0, 533393, 'Krug - Merok to Krug''s side (npc_krug_skullsplit.h:234, defines.h:20)'),
(5501813, 47500, 1, 3, 0, 0, 0, 3, 46170, 0, 9, 530, 0, 0, 0, 0, -7553.46, 720.924, -16.715, 0, 533295, 'Krug - Shai to Krug''s side (npc_krug_skullsplit.h:239, defines.h:22)'),
(5501813, 47500, 2, 0, 0, 0, 0, 0, 0, 0, 0, 512, 5501807, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - says text 5501807 (npc_krug_skullsplit.h:242)'),
(5501813, 53500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 512, 5501808, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - says text 5501808 (npc_krug_skullsplit.h:247)'),
(5501814, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - its data 0 0 (the event not started, npc_krug_skullsplit.h:70)'),
(5501814, 0, 1, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501813, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - the speech stops (npc_krug_skullsplit.h:81)'),
(5501814, 0, 2, 115, 5501824, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Krug - event 5501824 disarmed (the reset timer, npc_krug_skullsplit.h:79)'),
(5501814, 0, 3, 3, 0, 0, 0, 3, 46168, 0, 9, 18, 0, 0, 0, 0, -7537.149902, 731.184021, -16.4181, 0, 533393, 'Krug - Merok back to his spot (npc_krug_skullsplit.h:147, defines.h:19)'),
(5501814, 0, 4, 3, 0, 0, 0, 3, 46170, 0, 9, 18, 0, 0, 0, 0, -7556.600098, 749.007019, -17.5788, 0, 533295, 'Krug - Shai back to her spot (npc_krug_skullsplit.h:152, defines.h:21)'),
(5501814, 0, 5, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Krug - quest giver again (npc_krug_skullsplit.h:86)'),
(5501814, 0, 6, 18, 0, 0, 0, 0, 15620, 200, 29, 18, 0, 0, 0, 0, 0, 0, 0, 0, 121, 'Krug - the Hunter-Killer''s corpse gone (npc_krug_skullsplit.h:73, a live one leaves by its own poll)'),
(5501815, 0, 0, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hunter-Killer - faction 35 (npc_hiveregal_hunterkiller.h:45, npc_krug_skullsplit.h:115)'),
(5501815, 0, 1, 100, 460, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hunter-Killer - respawn delay 460 s (npc_krug_skullsplit.h:110)'),
(5501815, 0, 2, 115, 5501829, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hunter-Killer - event 5501829 due in 1 ms (its summoner''s state each update, npc_krug_skullsplit.h:257-264)'),
(5501815, 0, 3, 3, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, -7769.14, 549.365, -44.1111, 0, 0, 'Hunter-Killer - to point 0 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 932, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7762.88, 564.709, -45.9125, 0, 0, 'Hunter-Killer - to point 1 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 2566, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7749.28, 589.14, -47.1617, 0, 0, 'Hunter-Killer - to point 2 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 5477, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7748.5, 622.853, -45.2946, 0, 0, 'Hunter-Killer - to point 3 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 9604, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7730.37, 643.343, -46.7866, 0, 0, 'Hunter-Killer - to point 4 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 14021, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7694.24, 660.321, -51.0377, 0, 0, 'Hunter-Killer - to point 5 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 19257, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7674.25, 671.264, -50.4592, 0, 0, 'Hunter-Killer - to point 6 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 24215, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7655.01, 671.601, -47.9161, 0, 0, 'Hunter-Killer - to point 7 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 28576, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7634.07, 672.497, -47.8617, 0, 0, 'Hunter-Killer - to point 8 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 32767, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7603.06, 667.321, -48.6429, 0, 0, 'Hunter-Killer - to point 9 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 37482, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7571.59, 665.263, -48.3899, 0, 0, 'Hunter-Killer - to point 10 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 42700, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7562.58, 687.328, -49.9864, 0, 0, 'Hunter-Killer - to point 11 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 47107, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7559.18, 689.958, -40.8654, 0, 0, 'Hunter-Killer - to point 12 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 50323, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7555.3, 692.953, -30.7562, 0, 0, 'Hunter-Killer - to point 13 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 52800, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7548.27, 697.037, -25.6632, 0, 0, 'Hunter-Killer - to point 14 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 55056, 0, 3, 0, 0, 0, 3, 0, 0, 0, 512, 0, 0, 0, 0, -7547.07, 706.949, -17.7001, 0, 0, 'Hunter-Killer - to point 15 (npc_hiveregal_hunterkiller.h:103)'),
(5501815, 57076, 0, 22, 14, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hunter-Killer - faction 14 at the camp (npc_hiveregal_hunterkiller.h:91)'),
(5501815, 57076, 1, 26, 0, 0, 0, 0, 15612, 50, 8, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hunter-Killer - attacks Krug within 50 yd (npc_hiveregal_hunterkiller.h:92-93)'),
(5501815, 57076, 2, 34, 1, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hunter-Killer - home here (npc_hiveregal_hunterkiller.h:96)'),
(5501816, 0, 0, 75, 0, 0, 0, 0, 0, 0, 1, 272, 0, 0, 0, 0, 0, 0, 0, 0, 5500659, 'assist - threat on the victim of the target while it fights another (Creature.cpp:3992)'),
(5501816, 0, 1, 26, 0, 0, 0, 0, 0, 0, 1, 272, 0, 0, 0, 0, 0, 0, 0, 0, 5500003, 'assist - attacks the victim of the target without a victim (Creature.cpp:3989)'),
(5501817, 0, 0, 75, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500659, 'assist - threat on the target while it fights another (Creature.cpp:3992)'),
(5501817, 0, 1, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500003, 'assist - attacks the target without a victim (Creature.cpp:3989)'),
(5501818, 1000, 0, 87, 0, 0, 0, 0, 176147, 150, 11, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the roots reset (silithus.cpp:2340, 2304)'),
(5501818, 1000, 1, 4, 9, 1, 1, 0, 176147, 150, 11, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the roots in use (silithus.cpp:2340, 2305, GameObject.cpp:1544)'),
(5501818, 1000, 2, 80, 0, 0, 0, 0, 176147, 150, 11, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the roots open (silithus.cpp:2340, 2305, GameObject.cpp:1548-1549)'),
(5501818, 1000, 3, 16, 7114, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - sound 7114 (silithus.cpp:2340, 2307)'),
(5501818, 6000, 0, 87, 0, 0, 0, 0, 176148, 150, 11, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the runes reset (silithus.cpp:2346, 2304)'),
(5501818, 6000, 1, 4, 9, 1, 1, 0, 176148, 150, 11, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the runes in use (silithus.cpp:2346, 2305, GameObject.cpp:1544)'),
(5501818, 6000, 2, 80, 0, 0, 0, 0, 176148, 150, 11, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the runes open (silithus.cpp:2346, 2305, GameObject.cpp:1548-1549)'),
(5501818, 6000, 3, 16, 7116, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - sound 7116 (silithus.cpp:2346, 2307)'),
(5501818, 14000, 0, 87, 0, 0, 0, 0, 176146, 150, 11, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the barrier reset (silithus.cpp:2351, 2304)'),
(5501818, 14000, 1, 11, 0, 0, 0, 0, 176146, 150, 11, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the barrier open, a door with no autoclose (silithus.cpp:2351, 2305)'),
(5501818, 14000, 2, 16, 7115, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - sound 7115 (silithus.cpp:2351, 2307)'),
(5501818, 24000, 0, 54, 30052, 0, 2, 2, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the war''s gong time now, the game events at the next tick (silithus.cpp:2362-2364, ObjectMgr.h:624)'),
(5501819, 9000, 0, 87, 0, 0, 0, 0, 176147, 150, 11, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the roots reset (silithus.cpp:2340, 2304)'),
(5501819, 9000, 1, 4, 9, 1, 1, 0, 176147, 150, 11, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the roots in use (silithus.cpp:2340, 2305, GameObject.cpp:1544)'),
(5501819, 9000, 2, 80, 0, 0, 0, 0, 176147, 150, 11, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the roots open (silithus.cpp:2340, 2305, GameObject.cpp:1548-1549)'),
(5501819, 9000, 3, 16, 7114, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - sound 7114 (silithus.cpp:2340, 2307)'),
(5501819, 14000, 0, 87, 0, 0, 0, 0, 176148, 150, 11, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the runes reset (silithus.cpp:2346, 2304)'),
(5501819, 14000, 1, 4, 9, 1, 1, 0, 176148, 150, 11, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the runes in use (silithus.cpp:2346, 2305, GameObject.cpp:1544)'),
(5501819, 14000, 2, 80, 0, 0, 0, 0, 176148, 150, 11, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the runes open (silithus.cpp:2346, 2305, GameObject.cpp:1548-1549)'),
(5501819, 14000, 3, 16, 7116, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - sound 7116 (silithus.cpp:2346, 2307)'),
(5501819, 22000, 0, 87, 0, 0, 0, 0, 176146, 150, 11, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the barrier reset (silithus.cpp:2351, 2304)'),
(5501819, 22000, 1, 11, 0, 0, 0, 0, 176146, 150, 11, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the barrier open, a door with no autoclose (silithus.cpp:2351, 2305)'),
(5501819, 22000, 2, 16, 7115, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - sound 7115 (silithus.cpp:2351, 2307)'),
(5501819, 32000, 0, 54, 30052, 0, 2, 2, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the war''s gong time now, the game events at the next tick (silithus.cpp:2362-2364, ObjectMgr.h:624)'),
(5501820, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501714, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 1, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501715, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 2, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501716, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 3, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501717, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 4, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501718, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 5, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501719, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 6, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501720, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 7, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501721, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 8, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501722, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 9, 68, 5501737, 2, 15423, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15423 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 10, 68, 5501737, 2, 15414, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15414 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 11, 68, 5501737, 2, 15421, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15421 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 12, 68, 5501737, 2, 15422, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15422 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 13, 68, 5501737, 2, 15424, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15424 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 14, 68, 5501737, 2, 15382, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15382 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 15, 68, 5501737, 2, 15378, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15378 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 16, 68, 5501737, 2, 15379, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15379 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 17, 68, 5501737, 2, 15380, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15380 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 18, 87, 0, 0, 0, 0, 176146, 200, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4276001, 'Anachronos - the barrier reset once the gates were found (AQ_CLOSE_QUIETLY, silithus.cpp:1499, 1574-1577)'),
(5501820, 0, 19, 80, 1, 0, 0, 0, 176146, 200, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4276001, 'Anachronos - the barrier closed once the gates were found at the gong (silithus.cpp:1499, 1569-1570)'),
(5501820, 0, 20, 87, 0, 0, 0, 0, 176148, 200, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4276001, 'Anachronos - the runes reset once the gates were found (AQ_CLOSE_QUIETLY, silithus.cpp:1499, 1574-1577)'),
(5501820, 0, 21, 80, 1, 0, 0, 0, 176148, 200, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4276001, 'Anachronos - the runes closed once the gates were found at the gong (silithus.cpp:1499, 1569-1570)'),
(5501820, 0, 22, 87, 0, 0, 0, 0, 176147, 200, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4276001, 'Anachronos - the roots reset once the gates were found (AQ_CLOSE_QUIETLY, silithus.cpp:1499, 1574-1577)'),
(5501820, 0, 23, 80, 1, 0, 0, 0, 176147, 200, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4276001, 'Anachronos - the roots closed once the gates were found at the gong (silithus.cpp:1499, 1569-1570)'),
(5501820, 0, 24, 103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - invisible at the gong (silithus.cpp:1503)'),
(5501820, 0, 25, 18, 900000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - gone for 15 minutes at the gong (silithus.cpp:1504)');

DELETE FROM `quest_end_scripts` WHERE `id` IN (8743);
INSERT INTO `quest_end_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(8743, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - a C++ gong answers the turn-in: stop (silithus.cpp:2614)'),
(8743, 0, 1, 54, 30053, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5501877, 'the gong - rung before: the ring counts (silithus.cpp:2439, 2448, ObjectMgr.h:625)'),
(8743, 0, 2, 32, 5501877, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - rung before: no opening (silithus.cpp:2440)'),
(8743, 0, 3, 32, 5501882, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the barrier, runes, roots and ghost gate within 150 yd, else no opening and no count (silithus.cpp:2375-2380)'),
(8743, 0, 4, 32, 800010, 0, 0, 0, 176146, 150, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the barrier open: no opening and no count (silithus.cpp:2383-2384)'),
(8743, 0, 5, 54, 30053, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the first ring counts (silithus.cpp:2443, 2448)'),
(8743, 0, 6, 39, 5501819, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 5501883, 'the gong - Anachronos within 180 yd: the opening 8 s later (silithus.cpp:2391-2396)'),
(8743, 0, 7, 39, 5501818, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 5501884, 'the gong - the opening (silithus.cpp:2403)'),
(8743, 0, 8, 39, 5501820, 0, 0, 0, 15381, 180, 8, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - Anachronos''s scene aborted (silithus.cpp:2395, 1478-1505)');

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15612 AND `ai_name` IN ('', 'EventAI') AND `script_name` = 'npc_krug_skullsplit';
UPDATE `creature_template` SET `gossip_menu_id` = 5501810 WHERE `entry` = 15612 AND `gossip_menu_id` IN (0, 5501810) AND `script_name` = 'npc_krug_skullsplit';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15613 AND `ai_name` IN ('', 'EventAI') AND `script_name` = 'npc_merok_longstride';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15615 AND `ai_name` IN ('', 'EventAI') AND `script_name` = 'npc_shadow_priestess_shai';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15616 AND `ai_name` IN ('', 'EventAI') AND `script_name` = 'npc_orgrimmar_legion_grunt';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15620 AND `ai_name` IN ('', 'EventAI') AND `script_name` = 'npc_hiveregal_hunterkiller';
UPDATE `quest_template` SET `CompleteScript` = 8743 WHERE `entry` = 8743 AND `CompleteScript` IN (0, 8743);
UPDATE `quest_template` SET `RequiredCondition` = 5501891 WHERE `entry` = 8732 AND `RequiredCondition` IN (0, 5501891);
