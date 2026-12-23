-- Scholomance (map 289), Gandling and his rooms, six bosses and the corpses: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/scholomance.py from d6_world; scholomance_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-scholomance is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-scholomance`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- B286 box 2: the instance as rows, in the generic store (instance_data_slot, map 289: 54 slots), for the days the C++
-- instance is gone. The room gates and Kirtonos's gate are SET_GO_STATE, not OPEN_DOOR/CLOSE_DOOR: after a
-- CLOSE_DOOR the object's lootState is ACTIVATED and a later OPEN_DOOR is refused by the core (the C++'s
-- DoUseDoorOrButton reset it first). All eight gates have autoCloseTime 0. Kirtonos's fail branch is real: the base
-- row 1050602 writes 7 = 2 on his evade. Kormok stays what he is: AddSC_boss_kormok is called by nobody.
-- Vectus: the two aura checks of his first look are UNIT_FIELD_FLAGS bits (feign death, not attackable) on the
-- player; IS_PLAYER also admits a player's pet. Marduk and Vectus leave their group when the last student dies:
-- the check is CREATURE_GROUP_MEMBER of 48805, the group holding exactly those two. 48949 is despawned and
-- respawned in its own HIT_BY_SPELL rule.
-- Second pass: the Brazier of the Herald and the Viewing Room door stand back while their C++ is loaded
-- (CONDITION_SCRIPT_LOADED reversed: their gameobject_scripts run before it). Lord Blackwood walks his round as
-- waypoints (after a fight, back to where he left it), and his Multi-Shot goes at a victim 5-30 yd away (the
-- C++: one he cannot reach in melee).
-- Nothing of Scholomance stays in the core (AM2): the instance (with the brazier, the Viewing Room door and Lord
-- Blackwood), Jandice Barov, Vectus and the students are mod-scholomance's C++, and these rows carry them while
-- it is unloaded. Gandling's Risen Guards go at the player through the summon's attack (the C++ also gave them
-- 100000 threat on the player).
-- so-rows (2026-11-07, after SO2 on 677e44c29): Kirtonos's death writes 7 = 3, saved (the C++ SetData DONE).
-- Jandice hides unselectable and unseen (SET_VISIBILITY with its hold, under the invisible model) and stays hostile
-- (the C++ turned her friendly, which EventAI would have read as no target); her health is marked at her return,
-- and her illusions go once more than 1 % of her max health is lost since (CONDITION_HEALTH_BELOW_MARK, read
-- after the hit; the C++: more than 500 damage in all, 1 % is 404 of her 40388). Gandling's portals come 22-37 s
-- apart (the C++ timer restarts 2 s after the cast), his room is one of six at 1/6 each (SF_GENERAL_UNIFORM_PICK
-- at both levels), and he wears 15732 while Winter Veil (game event 2) runs. A portal whose player is gone (the
-- C++ the same since SO2) or dead by the port (the C++ IsAlive) sends nobody, and the next one comes.
-- The Reanimated Corpse lies dead at 1 hp (the C++: at a lethal blow it was spared), once per fight: its evade puts
-- it up whole with its floor again (the C++ Reset).
-- so-rows-r1 (2026-11-07, after SO2 round 1 on 96d542234): a cast these rows wait for is retried, as the C++
-- re-arms its timer only on CAST_OK. Malicia's three Flash Heals come 5 s apart, each from the start of the one
-- before, then 30 s from the third (three precise timers, the second and third chained, each tried again on the
-- next update while her Healing Touch or Corruption casts). Ras Frostwhisper's Fear, due at 45 s while his Freeze
-- casts, comes as the Freeze ends instead of 30 s later.
-- so-rows-r2 (2026-11-07, after SO2 round 2 on 830e5344d): Malicia's Call of the Grave, Corruption and
-- Healing Touch count on every update as the C++ timers do (precise), so a Flash Heal due before their tick no
-- longer takes their cast. Her Renew stays on the tick: precise, it would tie her Healing Touch at 25 s and take
-- the cast (the C++ timer fires an update after it runs out). Ras Frostwhisper's Ice Armor at home comes once,
-- from his template aura as the core reloads it (the C++ casts it once, in Reset). Jandice's illusions go at 1 %
-- lost: the C++ counts 500 damage, the condition takes whole percents only, and 1 % (404) is the nearest.
-- The Spectral Projection's own 6 s despawn (1126301), dead under the C++, is taken away.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 1853;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10432;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10475;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10480;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10481;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10502;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10503;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10504;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10505;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10507;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10508;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10901;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11261;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11263;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `school_immune_mask` = 126 WHERE `entry` = 11439;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14695;

DELETE FROM `conditions` WHERE `condition_entry` IN (289002, 289000, 289305, 289306, 289307, 289308, 289309, 289310, 289311, 289312, 289313, 289314, 289315, 289316, 289317, 289318, 289319, 289331, 289334, 289335, 289337, 289339, 289340, 289341, 289342, 289343, 289344, 289345, 289346, 289347, 289348, 289349, 289350, 289351, 289352, 289353, 289354, 289355, 289356, 289357, 289358, 289359, 289360, 289361, 289362, 289363, 289364, 289365, 289366, 289367, 289368, 289369, 289370, 289371, 289378, 289379, 289380, 289381, 289382, 289383, 289384, 289385, 289386, 289387, 289389, 289391, 289393, 289394, 289395, 289397, 289398, 289399, 289400, 289401, 289402, 289403, 289405, 289406, 289407, 289408, 289409, 289410, 289411, 289412, 289413, 289414, 289415, 289416, 289417, 289418, 289419, 289420, 289421, 289422, 289423, 289424, 289425, 289426, 289427, 289428, 289429, 289431, 289433, 289434, 289435, 289436, 289437, 10289301, 10289324, 10289327, 10289332, 10289338, 10289373, 10289375, 10289377);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(289002, 1, 15790, 0, 0, 0, 2),
(289000, 41, 4, 1, 0, 0, 2),
(10289301, -2, 818013, 230050, 0, 0, 0),
(289305, -1, 230000, 43001, 0, 0, 0),
(289306, 34, 15, 3, 1, 0, 0),
(289307, -1, 43001, 289306, 0, 0, 0),
(289308, 34, 16, 4, 1, 0, 0),
(289309, -1, 43001, 289308, 0, 0, 0),
(289310, 34, 17, 3, 1, 0, 0),
(289311, -1, 43001, 289310, 0, 0, 0),
(289312, 34, 18, 3, 1, 0, 0),
(289313, -1, 43001, 289312, 0, 0, 0),
(289314, 34, 19, 4, 1, 0, 0),
(289315, -1, 43001, 289314, 0, 0, 0),
(289316, 34, 20, 3, 1, 0, 0),
(289317, -1, 43001, 289316, 0, 0, 0),
(289318, 34, 14, 3, 0, 0, 0),
(289319, -1, 43001, 289318, 0, 0, 0),
(10289324, -1, 532001, 3704, 532003, 33003, 0),
(10289327, -1, 10289324, 33004, 230040, 0, 0),
(289331, 20, 1853, 100, 0, 0, 3),
(10289332, -1, 43001, 10289327, 10289330, 289331, 0),
(289334, 31, 46, 536936448, 0, 0, 3),
(289335, -1, 85, 289334, 0, 0, 0),
(289337, 21, 177304, 100, 0, 0, 2),
(10289338, -1, 429096, 289337, 0, 0, 0),
(289339, 20, 10475, 100, 0, 1, 3),
(289340, 52, 48459, 0, 0, 0, 0),
(289341, 52, 48460, 0, 0, 0, 0),
(289342, 52, 48461, 0, 0, 0, 0),
(289343, 52, 48462, 0, 0, 0, 0),
(289344, 52, 48463, 0, 0, 0, 0),
(289345, 52, 48464, 0, 0, 0, 0),
(289346, 52, 48465, 0, 0, 0, 0),
(289347, 52, 48466, 0, 0, 0, 0),
(289348, 52, 48467, 0, 0, 0, 0),
(289349, 52, 48468, 0, 0, 0, 0),
(289350, 52, 48948, 0, 0, 0, 0),
(289351, 52, 48949, 0, 0, 0, 0),
(289352, 52, 48950, 0, 0, 0, 0),
(289353, 52, 48951, 0, 0, 0, 0),
(289354, 52, 48952, 0, 0, 0, 0),
(289355, 52, 48953, 0, 0, 0, 0),
(289356, 52, 48954, 0, 0, 0, 0),
(289357, 52, 48955, 0, 0, 0, 0),
(289358, 52, 48956, 0, 0, 0, 0),
(289359, 52, 48957, 0, 0, 0, 0),
(289360, 52, 91312, 0, 0, 0, 0),
(289361, 52, 91313, 0, 0, 0, 0),
(289362, 52, 91314, 0, 0, 0, 0),
(289363, 52, 91315, 0, 0, 0, 0),
(289364, 52, 91316, 0, 0, 0, 0),
(289365, 52, 91317, 0, 0, 0, 0),
(289366, 52, 91318, 0, 0, 0, 0),
(289367, 52, 91319, 0, 0, 0, 0),
(289368, 52, 91320, 0, 0, 0, 0),
(289369, 52, 91321, 0, 0, 0, 0),
(289370, 52, 91370, 0, 0, 0, 0),
(289371, 52, 91371, 0, 0, 0, 0),
(10289373, -1, 289340, 429104, 0, 0, 0),
(10289375, -1, 289341, 429105, 0, 0, 0),
(10289377, -1, 289342, 429106, 0, 0, 0),
(289378, 34, 25, 1, 0, 0, 0),
(289379, -1, 289343, 289378, 0, 0, 0),
(289380, 34, 26, 1, 0, 0, 0),
(289381, -1, 289344, 289380, 0, 0, 0),
(289382, 34, 27, 1, 0, 0, 0),
(289383, -1, 289345, 289382, 0, 0, 0),
(289384, 34, 28, 1, 0, 0, 0),
(289385, -1, 289346, 289384, 0, 0, 0),
(289386, 34, 29, 1, 0, 0, 0),
(289387, -1, 289347, 289386, 0, 0, 0),
(289389, -1, 289348, 289388, 0, 0, 0),
(289391, -1, 289349, 230196, 0, 0, 0),
(289393, -1, 289350, 230094, 0, 0, 0),
(289394, 34, 33, 1, 0, 0, 0),
(289395, -1, 289351, 289394, 0, 0, 0),
(289397, -1, 289352, 230105, 0, 0, 0),
(289398, 34, 35, 1, 0, 0, 0),
(289399, -1, 289353, 289398, 0, 0, 0),
(289400, 34, 36, 1, 0, 0, 0),
(289401, -1, 289354, 289400, 0, 0, 0),
(289402, 34, 37, 1, 0, 0, 0),
(289403, -1, 289355, 289402, 0, 0, 0),
(289405, -1, 289356, 230143, 0, 0, 0),
(289406, 34, 39, 1, 0, 0, 0),
(289407, -1, 289357, 289406, 0, 0, 0),
(289408, 34, 40, 1, 0, 0, 0),
(289409, -1, 289358, 289408, 0, 0, 0),
(289410, 34, 41, 1, 0, 0, 0),
(289411, -1, 289359, 289410, 0, 0, 0),
(289412, 34, 42, 1, 0, 0, 0),
(289413, -1, 289360, 289412, 0, 0, 0),
(289414, 34, 43, 1, 0, 0, 0),
(289415, -1, 289361, 289414, 0, 0, 0),
(289416, 34, 44, 1, 0, 0, 0),
(289417, -1, 289362, 289416, 0, 0, 0),
(289418, 34, 45, 1, 0, 0, 0),
(289419, -1, 289363, 289418, 0, 0, 0),
(289420, 34, 46, 1, 0, 0, 0),
(289421, -1, 289364, 289420, 0, 0, 0),
(289422, 34, 47, 1, 0, 0, 0),
(289423, -1, 289365, 289422, 0, 0, 0),
(289424, 34, 48, 1, 0, 0, 0),
(289425, -1, 289366, 289424, 0, 0, 0),
(289426, 34, 49, 1, 0, 0, 0),
(289427, -1, 289367, 289426, 0, 0, 0),
(289428, 34, 50, 1, 0, 0, 0),
(289429, -1, 289368, 289428, 0, 0, 0),
(289431, -1, 289369, 289430, 0, 0, 0),
(289433, -1, 289370, 289432, 0, 0, 0),
(289434, 34, 53, 1, 0, 0, 0),
(289435, -1, 289371, 289434, 0, 0, 0),
(289436, 57, 48805, 0, 0, 0, 0),
(289437, 65, 1, 0, 0, 0, 0);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(43001, 63, 0, 0, 0, 0, 1),
(230000, 62, 0, 0, 0, 0, 1),
(818013, 34, 7, 1, 0, 0, 0),
(230050, 34, 7, 3, 0, 0, 0),
(532001, 34, 1, 3, 0, 0, 0),
(532003, 34, 3, 3, 0, 0, 0),
(33003, 34, 4, 3, 0, 0, 0),
(33004, 34, 5, 3, 0, 0, 0),
(230040, 34, 6, 3, 0, 0, 0),
(329002, 34, 0, 0, 0, 0, 0),
(289329, 34, 0, 2, 0, 0, 0),
(10289330, -2, 329002, 289329, 0, 0, 0),
(429096, 34, 21, 0, 0, 0, 0),
(429104, 34, 22, 1, 0, 0, 0),
(429105, 34, 23, 1, 0, 0, 0),
(429106, 34, 24, 1, 0, 0, 0),
(289388, 34, 30, 1, 0, 0, 0),
(230196, 34, 31, 1, 0, 0, 0),
(230094, 34, 32, 1, 0, 0, 0),
(230105, 34, 34, 1, 0, 0, 0),
(230143, 34, 38, 1, 0, 0, 0),
(289430, 34, 51, 1, 0, 0, 0),
(289432, 34, 52, 1, 0, 0, 0);

DELETE FROM `broadcast_text` WHERE `entry` IN (289101);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(289101, 'Class...dismissed.', 'Class...dismissed.', 1, 0, 0, 0, 0, 0, 0, 0, 0);

-- Existing rows taken away: the restore puts them back.
DELETE FROM `creature_ai_events` WHERE `id` = 1126301;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1126301;
-- Ids an earlier version of this migration wrote: gone now.
DELETE FROM `creature_movement` WHERE `id` IN (2353);
DELETE FROM `creature_ai_events` WHERE `id` IN (185301, 185302, 185303, 185321, 185322, 185323, 185324, 1043211, 1043212, 1043213, 1043214, 1043215, 1043216, 1047501, 1047502, 1047503, 1047504, 1047505, 1048001, 1048002, 1048101, 1048102, 1048103, 1048104, 1050201, 1050202, 1050203, 1050204, 1050220, 1050311, 1050312, 1050313, 1050314, 1050315, 1050401, 1050402, 1050420, 1050501, 1050502, 1050503, 1050504, 1050511, 1050512, 1050513, 1050520, 1050620, 1050701, 1050702, 1050703, 1050704, 1050720, 1050801, 1050802, 1050803, 1050804, 1050805, 1050806, 1050811, 1050812, 1090101, 1090102, 1090103, 1090111, 1090120, 1126101, 1126111, 1126112, 1126120, 1126311, 1143911, 1469511, 1469512, 1469513);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(1126101, 11261, 0, 0, 0, 100, 1, 8000, 8000, 10000, 10000, 1126101, 0, 0, 'Doctor Theolen Krastinov - Rend'),
(1126120, 11261, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1126120, 0, 0, 'Doctor Theolen Krastinov - dead: done (1)'),
(1050201, 10502, 0, 0, 0, 100, 1, 18000, 18000, 30000, 30000, 1050201, 0, 0, 'Lady Illucia Barov - Curse of Agony'),
(1050202, 10502, 0, 0, 0, 100, 1, 9000, 9000, 12000, 12000, 1050202, 0, 0, 'Lady Illucia Barov - Shadow Shock'),
(1050203, 10502, 0, 0, 0, 100, 1, 5000, 5000, 14000, 14000, 1050203, 0, 0, 'Lady Illucia Barov - Silence'),
(1050204, 10502, 0, 0, 0, 100, 1, 30000, 30000, 30000, 30000, 1050204, 0, 0, 'Lady Illucia Barov - Fear'),
(1050220, 10502, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1050220, 0, 0, 'Lady Illucia Barov - dead: done (3)'),
(1050501, 10505, 0, 0, 0, 100, 129, 4000, 4000, 65000, 65000, 1050501, 0, 0, 'Instructor Malicia - Call of the Grave at 4 s, then 65 s, counted on every update as the C++ timer is: a Flash Heal due before the 500 ms tick no longer takes its cast'),
(1050502, 10505, 0, 0, 0, 100, 129, 8000, 8000, 24000, 24000, 1050502, 0, 0, 'Instructor Malicia - Corruption at 8 s, then 24 s, counted on every update as the C++ timer is: a Flash Heal due before the 500 ms tick no longer takes its cast'),
(1050503, 10505, 0, 0, 0, 100, 1, 15000, 15000, 10000, 10000, 1050503, 0, 0, 'Instructor Malicia - Renew at 15 s, then 10 s, on the 500 ms tick: precise, it would tie her Healing Touch at 25 s and take the cast (the C++ timer fires an update after it runs out)'),
(1050504, 10505, 0, 0, 0, 100, 129, 25000, 25000, 30000, 30000, 1050504, 0, 0, 'Instructor Malicia - Healing Touch at 25 s, then 30 s, counted on every update as the C++ timer is: a Flash Heal due before the 500 ms tick no longer takes its cast'),
(1050520, 10505, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1050520, 0, 0, 'Instructor Malicia - dead: done (2)'),
(1050401, 10504, 0, 0, 0, 100, 1, 7000, 7000, 12000, 12000, 1050401, 0, 0, 'Lord Alexei Barov - Immolate'),
(1050402, 10504, 0, 0, 0, 100, 1, 15000, 15000, 20000, 20000, 1050402, 0, 0, 'Lord Alexei Barov - Veil of Shadow'),
(1050420, 10504, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1050420, 0, 0, 'Lord Alexei Barov - dead: done (4)'),
(1090101, 10901, 0, 0, 0, 100, 1, 38000, 38000, 32000, 32000, 1090101, 0, 0, 'Lorekeeper Polkelt - Volatile Infection'),
(1090102, 10901, 0, 0, 0, 100, 1, 45000, 45000, 25000, 25000, 1090102, 0, 0, 'Lorekeeper Polkelt - Corrosive Acid'),
(1090103, 10901, 0, 0, 0, 100, 1, 35000, 35000, 38000, 38000, 1090103, 0, 0, 'Lorekeeper Polkelt - Noxious Catalyst'),
(1090120, 10901, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1090120, 0, 0, 'Lorekeeper Polkelt - dead: done (5)'),
(1050801, 10508, 0, 0, 0, 100, 1, 2000, 2000, 180000, 180000, 1050801, 0, 0, 'Ras Frostwhisper - Ice Armor'),
(1050802, 10508, 0, 0, 0, 100, 1, 8000, 8000, 8000, 8000, 1050802, 0, 0, 'Ras Frostwhisper - Frostbolt'),
(1050803, 10508, 0, 0, 0, 100, 1, 18000, 18000, 24000, 24000, 1050803, 0, 0, 'Ras Frostwhisper - Freeze'),
(1050804, 10508, 0, 0, 0, 100, 137, 45000, 45000, 30000, 30000, 1050804, 0, 0, 'Ras Frostwhisper - Fear at 45 s, then 30 s from the cast that started: a failed cast (his Freeze casting) is tried again on the next update (the C++: re-armed on CAST_OK)'),
(1050805, 10508, 0, 0, 0, 100, 1, 12000, 12000, 14000, 14000, 1050805, 0, 0, 'Ras Frostwhisper - Chill Nova'),
(1050806, 10508, 0, 0, 0, 100, 137, 24000, 24000, 15000, 15000, 1050806, 0, 0, 'Ras Frostwhisper - Frost Volley at 24 s, then 15 s from the cast that started: a failed cast (a Frostbolt casting) is tried again on the next update (the C++: re-armed on CAST_OK)'),
(1050701, 10507, 0, 0, 0, 100, 1, 24000, 24000, 10000, 10000, 1050701, 0, 0, 'The Ravenian - Trample'),
(1050702, 10507, 0, 0, 0, 100, 1, 15000, 15000, 7000, 7000, 1050702, 0, 0, 'The Ravenian - Cleave'),
(1050703, 10507, 0, 0, 0, 100, 1, 40000, 40000, 20000, 20000, 1050703, 0, 0, 'The Ravenian - Sundering Cleave'),
(1050704, 10507, 0, 0, 0, 100, 1, 32000, 32000, 12000, 12000, 1050704, 0, 0, 'The Ravenian - Knock Away'),
(1050720, 10507, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1050720, 0, 0, 'The Ravenian - dead: done (6)'),
(185301, 1853, 0, 0, 0, 100, 9, 4500, 4500, 10000, 16000, 185301, 0, 0, 'Darkmaster Gandling - Arcane Missiles'),
(185302, 1853, 0, 0, 0, 100, 9, 12000, 12000, 10000, 12000, 185302, 0, 0, 'Darkmaster Gandling - Shadow Shield'),
(185303, 1853, 0, 0, 0, 100, 9, 2000, 2000, 15000, 27000, 185303, 0, 0, 'Darkmaster Gandling - Curse'),
(1126111, 11261, 0, 0, 0, 100, 1, 9000, 9000, 10000, 10000, 1126111, 0, 0, 'Doctor Theolen Krastinov - Backhand, his victim''s threat dropped'),
(1126112, 11261, 0, 2, 0, 100, 9, 25, 0, 120000, 120000, 1126112, 0, 0, 'Doctor Theolen Krastinov - Frenzy under 26 %, with its emote'),
(1050511, 10505, 0, 0, 0, 100, 136, 22000, 22000, 0, 0, 1050511, 0, 0, 'Instructor Malicia - Flash Heal 1 of 3 at 22 s, then 30 s after the third started (1050513 sets it): a failed cast is tried again on the next update'),
(1050512, 10505, 0, 0, 0, 100, 136, 5000, 5000, 1050511, 0, 1050512, 0, 0, 'Instructor Malicia - Flash Heal 2 of 3, 5 s after the first started (chained after 1050511): a failed cast is tried again on the next update'),
(1050513, 10505, 0, 0, 0, 100, 136, 5000, 5000, 1050512, 0, 1050513, 0, 0, 'Instructor Malicia - Flash Heal 3 of 3, 5 s after the second started (chained after 1050512): a failed cast is tried again on the next update'),
(1090111, 10901, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1090111, 0, 0, 'Lorekeeper Polkelt - aggro: his disease'),
(1050811, 10508, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1050811, 0, 0, 'Ras Frostwhisper - Ice Armor'),
(185321, 1853, 0, 11, 0, 100, 1, 0, 0, 0, 0, 185321, 0, 0, 'Darkmaster Gandling - "School is in session!"'),
(185322, 1853, 0, 6, 0, 100, 0, 0, 0, 0, 0, 185322, 0, 0, 'Darkmaster Gandling - dead: done (0), "Class...dismissed."'),
(185323, 1853, 0, 21, 0, 100, 0, 0, 0, 0, 0, 185323, 0, 0, 'Darkmaster Gandling - home: failed (0)'),
(185324, 1853, 289000, 0, 0, 100, 1, 16000, 16000, 22000, 37000, 185324, 0, 0, 'Darkmaster Gandling - a player to one of his rooms, above 3 %, every 22-37 s (the C++: 20-35 s after the port, 2 s after the cast)'),
(1048001, 10480, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1048001, 0, 0, 'Unstable Corpse - aggro: its disease'),
(1048002, 10480, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1048002, 0, 0, 'Unstable Corpse - dead: its burst'),
(1048101, 10481, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1048101, 0, 0, 'Reanimated Corpse - cannot drop below 1 hp'),
(1048102, 10481, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1048102, 0, 0, 'Reanimated Corpse - aggro: its disease'),
(1048103, 10481, 0, 2, 0, 100, 0, 1, 0, 0, 0, 1048103, 0, 0, 'Reanimated Corpse - at its last hp: lies dead 10 s, rises whole, once per fight'),
(1048104, 10481, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1048104, 0, 0, 'Reanimated Corpse - evading: up, whole, the floor again (the C++ Reset)'),
(1126311, 11263, 0, 8, 0, 100, 1, 17652, -1, 0, 0, 1126311, 0, 0, 'Spectral Projection - hit by its master''s spell: the caster healed, the projection gone'),
(1050311, 10503, 0, 0, 2, 100, 1, 10000, 10000, 30000, 30000, 1050311, 0, 0, 'Jandice Barov - Curse of Blood'),
(1050312, 10503, 0, 0, 2, 100, 1, 15000, 15000, 25000, 25000, 1050312, 0, 0, 'Jandice Barov - hidden among ten illusions, back 3 s on'),
(1050313, 10503, 0, 37, 3, 100, 1, 100, 0, 0, 0, 1050313, 0, 0, 'Jandice Barov - hit once back: more than 1 % lost since her return, read after the hit: her illusions gone (phase 0)'),
(1050314, 10503, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1050314, 0, 0, 'Jandice Barov - home: seen, phase 0'),
(1050315, 10503, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1050315, 0, 0, 'Jandice Barov - dead: her illusions gone, her journal dropped'),
(1143911, 11439, 0, 0, 0, 100, 9, 2000, 8000, 5000, 15000, 1143911, 0, 0, 'Illusion of Jandice Barov - Cleave'),
(1469513, 14695, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1469513, 0, 0, 'Lord Blackwood - spawned: his round (waypoint movement of his template path)'),
(1469511, 14695, 0, 9, 0, 100, 9, 5, 30, 2000, 2000, 1469511, 0, 0, 'Lord Blackwood - Multi-Shot at his victim out of melee'),
(1469512, 14695, 0, 0, 0, 100, 9, 8000, 8000, 8000, 8000, 1469512, 0, 0, 'Lord Blackwood - Shield Bash'),
(1050620, 10506, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1050620, 0, 0, 'Kirtonos the Herald - dead: his gate opens, done (7 = 3)'),
(1043211, 10432, 289335, 10, 0, 100, 0, 0, 32, 0, 0, 1043211, 0, 0, 'Vectus - a player within 32 yd: his path begins'),
(1043212, 10432, 10289338, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 1043212, 0, 0, 'Vectus - Dawn''s Gambit seen gone: the event begins'),
(1043213, 10432, 10289338, 0, 0, 100, 1, 1000, 1000, 1000, 1000, 1043213, 0, 0, 'Vectus - Dawn''s Gambit seen gone: the event begins'),
(1043214, 10432, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1043214, 0, 0, 'Vectus - aggro: every student on his victim'),
(1043215, 10432, 0, 0, 0, 100, 1, 2000, 2000, 30000, 30000, 1043215, 0, 0, 'Vectus - Flamestrike'),
(1043216, 10432, 0, 0, 0, 100, 1, 14000, 14000, 12000, 12000, 1043216, 0, 0, 'Vectus - Blast Wave'),
(1047501, 10475, 0, 8, 0, 100, 1, 18115, -1, 0, 0, 1047501, 0, 0, 'Student - hit by the transformation: its slot set, 48949 respawned'),
(1047502, 10475, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1047502, 0, 0, 'Student - aggro: every student, Marduk and Vectus hostile'),
(1047503, 10475, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1047503, 0, 0, 'Student - dead while transformed: Vectus and Marduk out of their group if none lives, the corpse gone'),
(1047504, 10475, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1047504, 0, 0, 'Student - transformed again on spawn'),
(1047505, 10475, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1047505, 0, 0, 'Student - transformed again at home');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (185301, 185302, 185303, 185321, 185322, 185323, 185324, 1043211, 1043212, 1043213, 1043214, 1043215, 1043216, 1047501, 1047502, 1047503, 1047504, 1047505, 1048001, 1048002, 1048101, 1048102, 1048103, 1048104, 1050201, 1050202, 1050203, 1050204, 1050220, 1050311, 1050312, 1050313, 1050314, 1050315, 1050401, 1050402, 1050420, 1050501, 1050502, 1050503, 1050504, 1050511, 1050512, 1050513, 1050520, 1050620, 1050701, 1050702, 1050703, 1050704, 1050720, 1050801, 1050802, 1050803, 1050804, 1050805, 1050806, 1050811, 1050812, 1090101, 1090102, 1090103, 1090111, 1090120, 1126101, 1126111, 1126112, 1126120, 1126311, 1143911, 1469511, 1469512, 1469513);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1126101, 0, 0, 15, 16509, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doctor Theolen Krastinov - Rend'),
(1126120, 0, 0, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doctor Theolen Krastinov - done'),
(1126120, 0, 1, 39, 2890101, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Doctor Theolen Krastinov - dead: Gandling, if all six are done'),
(1050201, 0, 0, 15, 18671, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Illucia Barov - Curse of Agony'),
(1050202, 0, 0, 15, 20603, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Illucia Barov - Shadow Shock'),
(1050203, 0, 0, 15, 15487, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Illucia Barov - Silence'),
(1050204, 0, 0, 15, 6215, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Illucia Barov - Fear'),
(1050220, 0, 0, 37, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Illucia Barov - done'),
(1050220, 0, 1, 39, 2890101, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Illucia Barov - dead: Gandling, if all six are done'),
(1050501, 0, 0, 15, 17831, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Instructor Malicia - Call of the Grave'),
(1050502, 0, 0, 15, 11672, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Instructor Malicia - Corruption'),
(1050503, 0, 0, 15, 10929, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Instructor Malicia - Renew'),
(1050504, 0, 0, 15, 9889, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Instructor Malicia - Healing Touch'),
(1050520, 0, 0, 37, 2, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Instructor Malicia - done'),
(1050520, 0, 1, 39, 2890101, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Instructor Malicia - dead: Gandling, if all six are done'),
(1050401, 0, 0, 15, 15570, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Alexei Barov - Immolate'),
(1050402, 0, 0, 15, 17820, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Alexei Barov - Veil of Shadow'),
(1050420, 0, 0, 37, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Alexei Barov - done'),
(1050420, 0, 1, 39, 2890101, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Alexei Barov - dead: Gandling, if all six are done'),
(1090101, 0, 0, 15, 24928, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lorekeeper Polkelt - Volatile Infection'),
(1090102, 0, 0, 15, 8245, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lorekeeper Polkelt - Corrosive Acid'),
(1090103, 0, 0, 15, 18151, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lorekeeper Polkelt - Noxious Catalyst'),
(1090120, 0, 0, 37, 5, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lorekeeper Polkelt - done'),
(1090120, 0, 1, 39, 2890101, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Lorekeeper Polkelt - dead: Gandling, if all six are done'),
(1050801, 0, 0, 15, 18100, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ras Frostwhisper - Ice Armor'),
(1050802, 0, 0, 15, 21369, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ras Frostwhisper - Frostbolt'),
(1050803, 0, 0, 15, 18763, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ras Frostwhisper - Freeze'),
(1050804, 0, 0, 15, 26070, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ras Frostwhisper - Fear (a failed cast aborts: the event is tried again)'),
(1050805, 0, 0, 15, 18099, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ras Frostwhisper - Chill Nova'),
(1050806, 0, 0, 15, 8398, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ras Frostwhisper - Frost Volley (a failed cast aborts: the event is tried again)'),
(1050701, 0, 0, 15, 15550, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Ravenian - Trample'),
(1050702, 0, 0, 15, 20691, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Ravenian - Cleave'),
(1050703, 0, 0, 15, 25174, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Ravenian - Sundering Cleave'),
(1050704, 0, 0, 15, 10101, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Ravenian - Knock Away'),
(1050720, 0, 0, 37, 6, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Ravenian - done'),
(1050720, 0, 1, 39, 2890101, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'The Ravenian - dead: Gandling, if all six are done'),
(185301, 0, 0, 15, 15790, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Darkmaster Gandling - Arcane Missiles'),
(185302, 0, 0, 15, 22417, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Darkmaster Gandling - Shadow Shield'),
(185303, 0, 0, 15, 18702, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Darkmaster Gandling - Curse'),
(1126111, 0, 0, 15, 18103, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doctor Theolen Krastinov - Backhand'),
(1126111, 0, 1, 29, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Doctor Theolen Krastinov - his victim''s threat dropped'),
(1126112, 0, 0, 15, 8269, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doctor Theolen Krastinov - Frenzy'),
(1126112, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 7797, 0, 0, 0, 0, 0, 0, 0, 0, 'Doctor Theolen Krastinov - "%s goes into a killing frenzy!"'),
(1050511, 0, 0, 15, 10917, 0, 0, 0, 0, 0, 0, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Instructor Malicia - Flash Heal (1 of 3) on herself (a failed cast aborts: the event is tried again)'),
(1050512, 0, 0, 15, 10917, 0, 0, 0, 0, 0, 0, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Instructor Malicia - Flash Heal (2 of 3) on herself (a failed cast aborts: the event is tried again)'),
(1050513, 0, 0, 15, 10917, 0, 0, 0, 0, 0, 0, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Instructor Malicia - Flash Heal (3 of 3) on herself (a failed cast aborts: the event is tried again)'),
(1050513, 0, 1, 115, 1050511, 30000, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Instructor Malicia - the next series 30 s on (1050511)'),
(1090111, 0, 0, 15, 12038, 34, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lorekeeper Polkelt - his disease'),
(1050811, 0, 0, 15, 18100, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ras Frostwhisper - Ice Armor'),
(185321, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 7145, 0, 0, 0, 0, 0, 0, 0, 0, 'Darkmaster Gandling - "School is in session!"'),
(185321, 0, 1, 23, 15732, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 110, 'Darkmaster Gandling - his Winter Veil look 15732 (game event 2 runs)'),
(185322, 0, 0, 37, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Darkmaster Gandling - done'),
(185322, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 289101, 0, 0, 0, 0, 0, 0, 0, 0, 'Darkmaster Gandling - "Class...dismissed."'),
(185322, 0, 2, 80, 0, 0, 0, 0, 43196, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Darkmaster Gandling - done - the gate of Polkelt opens'),
(185322, 0, 3, 80, 0, 0, 0, 0, 43203, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Darkmaster Gandling - done - the gate of Theolen opens'),
(185322, 0, 4, 80, 0, 0, 0, 0, 43184, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Darkmaster Gandling - done - the gate of Malicia opens'),
(185322, 0, 5, 80, 0, 0, 0, 0, 35798, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Darkmaster Gandling - done - the gate of Illucia opens'),
(185322, 0, 6, 80, 0, 0, 0, 0, 43188, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Darkmaster Gandling - done - the gate of Barov opens'),
(185322, 0, 7, 80, 0, 0, 0, 0, 43187, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Darkmaster Gandling - done - the gate of Ravenian opens'),
(185323, 0, 0, 37, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Darkmaster Gandling - failed'),
(185323, 0, 1, 80, 0, 0, 0, 0, 43196, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Darkmaster Gandling - failed - the gate of Polkelt opens'),
(185323, 0, 2, 80, 0, 0, 0, 0, 43203, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Darkmaster Gandling - failed - the gate of Theolen opens'),
(185323, 0, 3, 80, 0, 0, 0, 0, 43184, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Darkmaster Gandling - failed - the gate of Malicia opens'),
(185323, 0, 4, 80, 0, 0, 0, 0, 35798, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Darkmaster Gandling - failed - the gate of Illucia opens'),
(185323, 0, 5, 80, 0, 0, 0, 0, 43188, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Darkmaster Gandling - failed - the gate of Barov opens'),
(185323, 0, 6, 80, 0, 0, 0, 0, 43187, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Darkmaster Gandling - failed - the gate of Ravenian opens'),
(185324, 0, 0, 39, 2890010, 0, 0, 0, 2, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Darkmaster Gandling - a random player through the portal'),
(1048001, 0, 0, 15, 12038, 34, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Unstable Corpse - its disease'),
(1048002, 0, 0, 15, 17689, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Unstable Corpse - its burst'),
(1048101, 0, 0, 52, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - no lower than 1 hp'),
(1048102, 0, 0, 15, 12038, 34, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - its disease'),
(1048103, 0, 0, 28, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - down'),
(1048103, 0, 1, 4, 143, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - looks dead'),
(1048103, 0, 2, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - lies still'),
(1048103, 0, 3, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - no blows'),
(1048103, 0, 4, 39, 2890011, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - rises in 10 s (on itself: its victim may leave the map)'),
(1048104, 0, 0, 94, 100, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - whole again'),
(1048104, 0, 1, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - up'),
(1048104, 0, 2, 4, 143, 32, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - alive'),
(1048104, 0, 3, 43, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - moves again'),
(1048104, 0, 4, 42, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - strikes again'),
(1048104, 0, 5, 52, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - no lower than 1 hp again'),
(1126311, 0, 0, 94, 1000, 2, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Projection - its caster up by 1000'),
(1126311, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Projection - gone'),
(1050311, 0, 0, 15, 16098, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - Curse of Blood'),
(1050312, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - her cast broken'),
(1050312, 0, 1, 4, 46, 33554432, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - not selectable'),
(1050312, 0, 2, 29, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -99, 0, 0, 0, 0, 'Jandice Barov - her victim''s threat dropped'),
(1050312, 0, 3, 23, 11686, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - hidden'),
(1050312, 0, 4, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - no melee'),
(1050312, 0, 6, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - hidden (phase 1)'),
(1050312, 0, 7, 10, 11439, 60000, 0, 0, 0, 0, 0, 0, 589824, 0, 4, 2, 10, 0, 0, 0, 0, 'Jandice Barov - an Illusion (1 of 10) at a random attacker'),
(1050312, 0, 8, 10, 11439, 60000, 0, 0, 0, 0, 0, 0, 589824, 0, 4, 2, 10, 0, 0, 0, 0, 'Jandice Barov - an Illusion (2 of 10) at a random attacker'),
(1050312, 0, 9, 10, 11439, 60000, 0, 0, 0, 0, 0, 0, 589824, 0, 4, 2, 10, 0, 0, 0, 0, 'Jandice Barov - an Illusion (3 of 10) at a random attacker'),
(1050312, 0, 10, 10, 11439, 60000, 0, 0, 0, 0, 0, 0, 589824, 0, 4, 2, 10, 0, 0, 0, 0, 'Jandice Barov - an Illusion (4 of 10) at a random attacker'),
(1050312, 0, 11, 10, 11439, 60000, 0, 0, 0, 0, 0, 0, 589824, 0, 4, 2, 10, 0, 0, 0, 0, 'Jandice Barov - an Illusion (5 of 10) at a random attacker'),
(1050312, 0, 12, 10, 11439, 60000, 0, 0, 0, 0, 0, 0, 589824, 0, 4, 2, 10, 0, 0, 0, 0, 'Jandice Barov - an Illusion (6 of 10) at a random attacker'),
(1050312, 0, 13, 10, 11439, 60000, 0, 0, 0, 0, 0, 0, 589824, 0, 4, 2, 10, 0, 0, 0, 0, 'Jandice Barov - an Illusion (7 of 10) at a random attacker'),
(1050312, 0, 14, 10, 11439, 60000, 0, 0, 0, 0, 0, 0, 589824, 0, 4, 2, 10, 0, 0, 0, 0, 'Jandice Barov - an Illusion (8 of 10) at a random attacker'),
(1050312, 0, 15, 10, 11439, 60000, 0, 0, 0, 0, 0, 0, 589824, 0, 4, 2, 10, 0, 0, 0, 0, 'Jandice Barov - an Illusion (9 of 10) at a random attacker'),
(1050312, 0, 16, 10, 11439, 60000, 0, 0, 0, 0, 0, 0, 589824, 0, 4, 2, 10, 0, 0, 0, 0, 'Jandice Barov - an Illusion (10 of 10) at a random attacker'),
(1050312, 0, 17, 103, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - unseen (hold: no target, no melee)'),
(1050312, 0, 18, 39, 2890013, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - back 3 s on (on herself: her victim may leave the map)'),
(1050313, 0, 0, 39, 2890014, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - the hit landed: the mark read (2890014)'),
(1050314, 0, 0, 4, 46, 33554432, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - selectable'),
(1050314, 0, 1, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - seen again'),
(1050314, 0, 2, 42, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - melee again'),
(1050314, 0, 3, 43, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - chasing again'),
(1050314, 0, 4, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - phase 0'),
(1050315, 0, 0, 68, 2890012, 2, 11439, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - her illusions gone'),
(1050315, 0, 1, 4, 46, 33554432, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - selectable'),
(1050315, 0, 2, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - seen again'),
(1050315, 0, 3, 15, 26096, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - Jandice Drops Journal'),
(1143911, 0, 0, 15, 15584, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Illusion of Jandice Barov - Cleave'),
(1469513, 0, 0, 67, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Blackwood - his round is his default movement'),
(1469513, 0, 1, 60, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Blackwood - his round begins (the path of his entry, repeated)'),
(1469511, 0, 0, 15, 20735, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Blackwood - Multi-Shot'),
(1469512, 0, 0, 15, 11972, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Blackwood - Shield Bash'),
(1050620, 0, 0, 80, 0, 0, 0, 0, 18892, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Kirtonos the Herald - dead: his gate opens'),
(1050620, 0, 1, 37, 7, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Kirtonos the Herald - dead: done (7 = 3), saved'),
(1043211, 0, 0, 67, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - waypoint motion'),
(1043212, 0, 0, 37, 21, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - Dawn''s Gambit done (21 = 1)'),
(1043212, 0, 1, 39, 2890103, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - the event''s script'),
(1043213, 0, 0, 37, 21, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - Dawn''s Gambit done (21 = 1)'),
(1043213, 0, 1, 39, 2890103, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - the event''s script'),
(1043214, 0, 0, 68, 2890107, 2, 10475, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - the students attack'),
(1043215, 0, 0, 15, 18399, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - Flamestrike'),
(1043216, 0, 0, 15, 16046, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - Blast Wave'),
(1047501, 0, 0, 37, 22, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289340, 'Student 48459 - transformed (slot 22)'),
(1047501, 0, 1, 37, 23, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289341, 'Student 48460 - transformed (slot 23)'),
(1047501, 0, 2, 37, 24, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289342, 'Student 48461 - transformed (slot 24)'),
(1047501, 0, 3, 37, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289343, 'Student 48462 - transformed (slot 25)'),
(1047501, 0, 4, 37, 26, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289344, 'Student 48463 - transformed (slot 26)'),
(1047501, 0, 5, 37, 27, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289345, 'Student 48464 - transformed (slot 27)'),
(1047501, 0, 6, 37, 28, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289346, 'Student 48465 - transformed (slot 28)'),
(1047501, 0, 7, 37, 29, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289347, 'Student 48466 - transformed (slot 29)'),
(1047501, 0, 8, 37, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289348, 'Student 48467 - transformed (slot 30)'),
(1047501, 0, 9, 37, 31, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289349, 'Student 48468 - transformed (slot 31)'),
(1047501, 0, 10, 37, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289350, 'Student 48948 - transformed (slot 32)'),
(1047501, 0, 11, 37, 33, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289351, 'Student 48949 - transformed (slot 33)'),
(1047501, 0, 12, 37, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289352, 'Student 48950 - transformed (slot 34)'),
(1047501, 0, 13, 37, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289353, 'Student 48951 - transformed (slot 35)'),
(1047501, 0, 14, 37, 36, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289354, 'Student 48952 - transformed (slot 36)'),
(1047501, 0, 15, 37, 37, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289355, 'Student 48953 - transformed (slot 37)'),
(1047501, 0, 16, 37, 38, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289356, 'Student 48954 - transformed (slot 38)'),
(1047501, 0, 17, 37, 39, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289357, 'Student 48955 - transformed (slot 39)'),
(1047501, 0, 18, 37, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289358, 'Student 48956 - transformed (slot 40)'),
(1047501, 0, 19, 37, 41, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289359, 'Student 48957 - transformed (slot 41)'),
(1047501, 0, 20, 37, 42, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289360, 'Student 91312 - transformed (slot 42)'),
(1047501, 0, 21, 37, 43, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289361, 'Student 91313 - transformed (slot 43)'),
(1047501, 0, 22, 37, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289362, 'Student 91314 - transformed (slot 44)'),
(1047501, 0, 23, 37, 45, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289363, 'Student 91315 - transformed (slot 45)'),
(1047501, 0, 24, 37, 46, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289364, 'Student 91316 - transformed (slot 46)'),
(1047501, 0, 25, 37, 47, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289365, 'Student 91317 - transformed (slot 47)'),
(1047501, 0, 26, 37, 48, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289366, 'Student 91318 - transformed (slot 48)'),
(1047501, 0, 27, 37, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289367, 'Student 91319 - transformed (slot 49)'),
(1047501, 0, 28, 37, 50, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289368, 'Student 91320 - transformed (slot 50)'),
(1047501, 0, 29, 37, 51, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289369, 'Student 91321 - transformed (slot 51)'),
(1047501, 0, 30, 37, 52, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289370, 'Student 91370 - transformed (slot 52)'),
(1047501, 0, 31, 37, 53, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289371, 'Student 91371 - transformed (slot 53)'),
(1047501, 0, 32, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289351, 'Student 48949 - gone for a moment'),
(1047501, 0, 33, 71, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289351, 'Student 48949 - back'),
(1047502, 0, 0, 68, 2890106, 2, 10475, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Student - the students hostile'),
(1047502, 0, 1, 68, 2890106, 2, 10433, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Student - Marduk hostile'),
(1047502, 0, 2, 68, 2890106, 2, 10432, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Student - Vectus hostile'),
(1047503, 0, 0, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 10289373, 'Student 48459 - dead while transformed'),
(1047503, 0, 1, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 10289375, 'Student 48460 - dead while transformed'),
(1047503, 0, 2, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 10289377, 'Student 48461 - dead while transformed'),
(1047503, 0, 3, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289379, 'Student 48462 - dead while transformed'),
(1047503, 0, 4, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289381, 'Student 48463 - dead while transformed'),
(1047503, 0, 5, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289383, 'Student 48464 - dead while transformed'),
(1047503, 0, 6, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289385, 'Student 48465 - dead while transformed'),
(1047503, 0, 7, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289387, 'Student 48466 - dead while transformed'),
(1047503, 0, 8, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289389, 'Student 48467 - dead while transformed'),
(1047503, 0, 9, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289391, 'Student 48468 - dead while transformed'),
(1047503, 0, 10, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289393, 'Student 48948 - dead while transformed'),
(1047503, 0, 11, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289395, 'Student 48949 - dead while transformed'),
(1047503, 0, 12, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289397, 'Student 48950 - dead while transformed'),
(1047503, 0, 13, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289399, 'Student 48951 - dead while transformed'),
(1047503, 0, 14, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289401, 'Student 48952 - dead while transformed'),
(1047503, 0, 15, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289403, 'Student 48953 - dead while transformed'),
(1047503, 0, 16, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289405, 'Student 48954 - dead while transformed'),
(1047503, 0, 17, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289407, 'Student 48955 - dead while transformed'),
(1047503, 0, 18, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289409, 'Student 48956 - dead while transformed'),
(1047503, 0, 19, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289411, 'Student 48957 - dead while transformed'),
(1047503, 0, 20, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289413, 'Student 91312 - dead while transformed'),
(1047503, 0, 21, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289415, 'Student 91313 - dead while transformed'),
(1047503, 0, 22, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289417, 'Student 91314 - dead while transformed'),
(1047503, 0, 23, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289419, 'Student 91315 - dead while transformed'),
(1047503, 0, 24, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289421, 'Student 91316 - dead while transformed'),
(1047503, 0, 25, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289423, 'Student 91317 - dead while transformed'),
(1047503, 0, 26, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289425, 'Student 91318 - dead while transformed'),
(1047503, 0, 27, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289427, 'Student 91319 - dead while transformed'),
(1047503, 0, 28, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289429, 'Student 91320 - dead while transformed'),
(1047503, 0, 29, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289431, 'Student 91321 - dead while transformed'),
(1047503, 0, 30, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289433, 'Student 91370 - dead while transformed'),
(1047503, 0, 31, 39, 2890109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 289435, 'Student 91371 - dead while transformed'),
(1047504, 0, 0, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10289373, 'Student 48459 - transformed again'),
(1047504, 0, 1, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10289375, 'Student 48460 - transformed again'),
(1047504, 0, 2, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10289377, 'Student 48461 - transformed again'),
(1047504, 0, 3, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289379, 'Student 48462 - transformed again'),
(1047504, 0, 4, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289381, 'Student 48463 - transformed again'),
(1047504, 0, 5, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289383, 'Student 48464 - transformed again'),
(1047504, 0, 6, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289385, 'Student 48465 - transformed again'),
(1047504, 0, 7, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289387, 'Student 48466 - transformed again'),
(1047504, 0, 8, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289389, 'Student 48467 - transformed again'),
(1047504, 0, 9, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289391, 'Student 48468 - transformed again'),
(1047504, 0, 10, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289393, 'Student 48948 - transformed again'),
(1047504, 0, 11, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289395, 'Student 48949 - transformed again'),
(1047504, 0, 12, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289397, 'Student 48950 - transformed again'),
(1047504, 0, 13, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289399, 'Student 48951 - transformed again'),
(1047504, 0, 14, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289401, 'Student 48952 - transformed again'),
(1047504, 0, 15, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289403, 'Student 48953 - transformed again'),
(1047504, 0, 16, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289405, 'Student 48954 - transformed again'),
(1047504, 0, 17, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289407, 'Student 48955 - transformed again'),
(1047504, 0, 18, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289409, 'Student 48956 - transformed again'),
(1047504, 0, 19, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289411, 'Student 48957 - transformed again'),
(1047504, 0, 20, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289413, 'Student 91312 - transformed again'),
(1047504, 0, 21, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289415, 'Student 91313 - transformed again'),
(1047504, 0, 22, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289417, 'Student 91314 - transformed again'),
(1047504, 0, 23, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289419, 'Student 91315 - transformed again'),
(1047504, 0, 24, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289421, 'Student 91316 - transformed again'),
(1047504, 0, 25, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289423, 'Student 91317 - transformed again'),
(1047504, 0, 26, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289425, 'Student 91318 - transformed again'),
(1047504, 0, 27, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289427, 'Student 91319 - transformed again'),
(1047504, 0, 28, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289429, 'Student 91320 - transformed again'),
(1047504, 0, 29, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289431, 'Student 91321 - transformed again'),
(1047504, 0, 30, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289433, 'Student 91370 - transformed again'),
(1047504, 0, 31, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289435, 'Student 91371 - transformed again'),
(1047505, 0, 0, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10289373, 'Student 48459 - transformed again'),
(1047505, 0, 1, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10289375, 'Student 48460 - transformed again'),
(1047505, 0, 2, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10289377, 'Student 48461 - transformed again'),
(1047505, 0, 3, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289379, 'Student 48462 - transformed again'),
(1047505, 0, 4, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289381, 'Student 48463 - transformed again'),
(1047505, 0, 5, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289383, 'Student 48464 - transformed again'),
(1047505, 0, 6, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289385, 'Student 48465 - transformed again'),
(1047505, 0, 7, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289387, 'Student 48466 - transformed again'),
(1047505, 0, 8, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289389, 'Student 48467 - transformed again'),
(1047505, 0, 9, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289391, 'Student 48468 - transformed again'),
(1047505, 0, 10, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289393, 'Student 48948 - transformed again'),
(1047505, 0, 11, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289395, 'Student 48949 - transformed again'),
(1047505, 0, 12, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289397, 'Student 48950 - transformed again'),
(1047505, 0, 13, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289399, 'Student 48951 - transformed again'),
(1047505, 0, 14, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289401, 'Student 48952 - transformed again'),
(1047505, 0, 15, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289403, 'Student 48953 - transformed again'),
(1047505, 0, 16, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289405, 'Student 48954 - transformed again'),
(1047505, 0, 17, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289407, 'Student 48955 - transformed again'),
(1047505, 0, 18, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289409, 'Student 48956 - transformed again'),
(1047505, 0, 19, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289411, 'Student 48957 - transformed again'),
(1047505, 0, 20, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289413, 'Student 91312 - transformed again'),
(1047505, 0, 21, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289415, 'Student 91313 - transformed again'),
(1047505, 0, 22, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289417, 'Student 91314 - transformed again'),
(1047505, 0, 23, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289419, 'Student 91315 - transformed again'),
(1047505, 0, 24, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289421, 'Student 91316 - transformed again'),
(1047505, 0, 25, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289423, 'Student 91317 - transformed again'),
(1047505, 0, 26, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289425, 'Student 91318 - transformed again'),
(1047505, 0, 27, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289427, 'Student 91319 - transformed again'),
(1047505, 0, 28, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289429, 'Student 91320 - transformed again'),
(1047505, 0, 29, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289431, 'Student 91321 - transformed again'),
(1047505, 0, 30, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289433, 'Student 91370 - transformed again'),
(1047505, 0, 31, 74, 18115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289435, 'Student 91371 - transformed again');

DELETE FROM `generic_scripts` WHERE `id` IN (2890001, 2890002, 2890003, 2890004, 2890005, 2890006, 2890007, 2890008, 2890009, 2890010, 2890011, 2890012, 2890013, 2890014, 2890101, 2890102, 2890103, 2890104, 2890105, 2890106, 2890107, 2890108, 2890109);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(2890002, 0, 0, 6, 289, 4, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 250.0696, 0.3921, 85.0908, 3.149, 0, 'Gandling''s room 1 - the player sent there'),
(2890002, 0, 1, 37, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gandling''s room 1 - in progress (8)'),
(2890002, 0, 2, 37, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Gandling''s room 1 - its guards'' count back to 0 (15)'),
(2890002, 0, 3, 80, 1, 0, 0, 0, 43196, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Gandling''s room 1 - its gate shut'),
(2890002, 0, 4, 10, 30000, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 229.229, 5.39118, 85.2283, 0.0961165, 0, 'Gandling''s room 1 - a Risen Guard at the player (1)'),
(2890002, 0, 5, 10, 30000, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 229.503, 0.00814369, 85.2283, 0.0961165, 0, 'Gandling''s room 1 - a Risen Guard at the player (2)'),
(2890002, 0, 6, 10, 30000, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 229.727, -4.39616, 85.2283, 0.0961165, 0, 'Gandling''s room 1 - a Risen Guard at the player (3)'),
(2890003, 0, 0, 6, 289, 4, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 181.422, -91.9481, 85.4783, 1.608, 0, 'Gandling''s room 2 - the player sent there'),
(2890003, 0, 1, 37, 9, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gandling''s room 2 - in progress (9)'),
(2890003, 0, 2, 37, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Gandling''s room 2 - its guards'' count back to 0 (16)'),
(2890003, 0, 3, 80, 1, 0, 0, 0, 43203, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Gandling''s room 2 - its gate shut'),
(2890003, 0, 4, 10, 30001, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 186.217, -50.0985, 85.2283, 4.75432, 0, 'Gandling''s room 2 - a Risen Guard at the player (1)'),
(2890003, 0, 5, 10, 30001, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 181.568, -56.2009, 84.841, 4.75432, 0, 'Gandling''s room 2 - a Risen Guard at the player (2)'),
(2890003, 0, 6, 10, 30001, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 188.325, -55.6766, 85.2283, 4.75432, 0, 'Gandling''s room 2 - a Risen Guard at the player (3)'),
(2890003, 0, 7, 10, 30001, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 173.013, -56.4198, 85.2283, 4.75432, 0, 'Gandling''s room 2 - a Risen Guard at the player (4)'),
(2890004, 0, 0, 6, 289, 4, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 95.1547, -1.8173, 85.6264, 0.043, 0, 'Gandling''s room 3 - the player sent there'),
(2890004, 0, 1, 37, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gandling''s room 3 - in progress (10)'),
(2890004, 0, 2, 37, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Gandling''s room 3 - its guards'' count back to 0 (17)'),
(2890004, 0, 3, 80, 1, 0, 0, 0, 43184, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Gandling''s room 3 - its gate shut'),
(2890004, 0, 4, 10, 30002, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 128.205, 5.00569, 85.2283, 3.09949, 0, 'Gandling''s room 3 - a Risen Guard at the player (1)'),
(2890004, 0, 5, 10, 30002, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 128.06, -6.1269, 85.2283, 3.09949, 0, 'Gandling''s room 3 - a Risen Guard at the player (2)'),
(2890004, 0, 6, 10, 30002, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 128.124, -1.71736, 85.3764, 3.09949, 0, 'Gandling''s room 3 - a Risen Guard at the player (3)'),
(2890005, 0, 0, 6, 289, 4, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 250.0696, 0.3921, 72.9146, 3.149, 0, 'Gandling''s room 4 - the player sent there'),
(2890005, 0, 1, 37, 11, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gandling''s room 4 - in progress (11)'),
(2890005, 0, 2, 37, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Gandling''s room 4 - its guards'' count back to 0 (18)'),
(2890005, 0, 3, 80, 1, 0, 0, 0, 35798, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Gandling''s room 4 - its gate shut'),
(2890005, 0, 4, 10, 30003, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 235.598, 0.588147, 72.6727, 2.92513, 0, 'Gandling''s room 4 - a Risen Guard at the player (1)'),
(2890005, 0, 5, 10, 30003, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 235.51, -5.92126, 72.6727, 0.331743, 0, 'Gandling''s room 4 - a Risen Guard at the player (2)'),
(2890005, 0, 6, 10, 30003, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 229.127, -3.10989, 72.6727, 3.17017, 0, 'Gandling''s room 4 - a Risen Guard at the player (3)'),
(2890006, 0, 0, 6, 289, 4, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 181.422, -91.9481, 71.0234, 1.608, 0, 'Gandling''s room 5 - the player sent there'),
(2890006, 0, 1, 37, 12, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gandling''s room 5 - in progress (12)'),
(2890006, 0, 2, 37, 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Gandling''s room 5 - its guards'' count back to 0 (19)'),
(2890006, 0, 3, 80, 1, 0, 0, 0, 43188, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Gandling''s room 5 - its gate shut'),
(2890006, 0, 4, 10, 30004, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 170.96, -56.9603, 75.3971, 3.75058, 0, 'Gandling''s room 5 - a Risen Guard at the player (1)'),
(2890006, 0, 5, 10, 30004, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 182.708, -55.8739, 75.3971, 1.88447, 0, 'Gandling''s room 5 - a Risen Guard at the player (2)'),
(2890006, 0, 6, 10, 30004, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 175.353, -55.9977, 75.3971, 0.461331, 0, 'Gandling''s room 5 - a Risen Guard at the player (3)'),
(2890006, 0, 7, 10, 30004, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 191.41, -55.4289, 75.3971, 3.75058, 0, 'Gandling''s room 5 - a Risen Guard at the player (4)'),
(2890007, 0, 0, 6, 289, 4, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 106.1541, -1.8994, 75.6164, 0.043, 0, 'Gandling''s room 6 - the player sent there'),
(2890007, 0, 1, 37, 13, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gandling''s room 6 - in progress (13)'),
(2890007, 0, 2, 37, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Gandling''s room 6 - its guards'' count back to 0 (20)'),
(2890007, 0, 3, 80, 1, 0, 0, 0, 43187, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Gandling''s room 6 - its gate shut'),
(2890007, 0, 4, 10, 30005, 10000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 138.599, 4.62909, 75.397, 0.065487, 0, 'Gandling''s room 6 - a Risen Guard at the player (1)'),
(2890007, 0, 5, 10, 30005, 10000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 136.525, -1.6351, 75.397, 0.065487, 0, 'Gandling''s room 6 - a Risen Guard at the player (2)'),
(2890007, 0, 6, 10, 30005, 10000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 4, 139.392, -7.35632, 75.397, 0.039568, 0, 'Gandling''s room 6 - a Risen Guard at the player (3)'),
(2890008, 0, 0, 39, 2890002, 2890003, 2890004, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gandling''s rooms - one of three, uniform (1 of 2)'),
(2890009, 0, 0, 39, 2890005, 2890006, 2890007, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gandling''s rooms - one of three, uniform (2 of 2)'),
(2890010, 0, 0, 15, 17950, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Darkmaster Gandling - Shadow Portal at the player (the visual)'),
(2890010, 2, 1, 29, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Darkmaster Gandling - the player''s threat dropped'),
(2890010, 2, 2, 39, 2890008, 2890009, 0, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Darkmaster Gandling - the player, if alive, to one of the six rooms, 1/6 each (1/2 x 1/3, uniform)'),
(2890010, 0, 3, 15, 17950, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 289002, 'Darkmaster Gandling - Shadow Portal at the player while he channels Arcane Missiles: the channel broken, as the C++ cast breaks it'),
(2890011, 10, 0, 94, 100, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - whole again'),
(2890011, 10, 1, 28, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - up'),
(2890011, 10, 2, 4, 143, 32, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - alive'),
(2890011, 10, 3, 43, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - moves again'),
(2890011, 10, 4, 42, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - strikes again'),
(2890011, 10, 5, 52, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Reanimated Corpse - can die now'),
(2890012, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Illusion of Jandice Barov - gone'),
(2890013, 3, 0, 4, 46, 33554432, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - selectable'),
(2890013, 3, 1, 23, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - seen again'),
(2890013, 3, 2, 42, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - melee again'),
(2890013, 3, 3, 43, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - chasing again'),
(2890013, 3, 4, 22, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - hostile'),
(2890013, 3, 5, 44, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - back, armed (phase 2)'),
(2890013, 3, 6, 103, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - seen again (the hold ends)'),
(2890013, 3, 7, 104, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jandice Barov - her health marked (the C++ counts her damage from here)'),
(2890014, 0, 0, 68, 2890012, 2, 11439, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 289437, 'Jandice Barov - more than 1 % lost since her return (the C++: 500 damage): her illusions gone'),
(2890014, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 289437, 'Jandice Barov - more than 1 % lost since her return (the C++: 500 damage): phase 0'),
(2890101, 0, 0, 39, 2890102, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10289332, 'Darkmaster Gandling - the six done, nobody called him yet: summoned'),
(2890102, 0, 0, 10, 1853, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 180.73, -9.43856, 75.507, 1.61399, 0, 'Darkmaster Gandling - summoned where the C++ placed him'),
(2890102, 0, 1, 37, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Darkmaster Gandling - called (0 = 1)'),
(2890103, 2, 0, 81, 0, 0, 0, 0, 177304, 100, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - Dawn''s Gambit gone'),
(2890103, 14, 1, 68, 2890104, 2, 10433, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - Marduk turns'),
(2890103, 14, 2, 68, 2890105, 2, 10475, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - the students turn'),
(2890103, 14, 3, 0, 1, 0, 0, 0, 0, 0, 0, 16, 6883, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - "What is this?! How dare you!"'),
(2890103, 14, 4, 22, 16, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - hostile'),
(2890103, 14, 5, 59, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - aggressive'),
(2890103, 14, 6, 94, 888, 6, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus - 888 health'),
(2890104, 0, 0, 22, 16, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marduk Blackpool - hostile'),
(2890104, 0, 1, 59, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marduk Blackpool - aggressive'),
(2890105, 0, 0, 15, 18115, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Student - transformed'),
(2890105, 0, 1, 79, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Student - leaves its group'),
(2890105, 0, 2, 22, 16, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Student - hostile'),
(2890105, 0, 3, 59, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Student - aggressive'),
(2890106, 0, 0, 22, 16, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vectus and his students - hostile'),
(2890107, 0, 0, 22, 16, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Student - hostile'),
(2890107, 0, 1, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Student - on Vectus''s victim'),
(2890108, 0, 0, 79, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 289436, 'Vectus and Marduk - the last student dead: out of their group'),
(2890109, 0, 0, 68, 2890108, 2, 10432, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 289339, 'Student - dead: Vectus out of the group if no student lives'),
(2890109, 0, 1, 68, 2890108, 2, 10433, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 289339, 'Student - dead: Marduk out of the group if no student lives'),
(2890109, 0, 2, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Student - the corpse goes');

DELETE FROM `gameobject_scripts` WHERE `id` IN (43192, 43208);
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(43208, 0, 0, 32, 10289301, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Brazier of the Herald - Kirtonos in progress or done: nothing more'),
(43208, 0, 1, 37, 7, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Brazier of the Herald - Kirtonos in progress (7 = 1)'),
(43208, 0, 2, 16, 557, 0, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Brazier of the Herald - its sound'),
(43208, 0, 3, 10, 10506, 900000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 315.028, 70.53845, 102.1496, 0.3859715, 230000, 'Brazier of the Herald - Kirtonos the Herald, called by the user'),
(43208, 0, 4, 80, 1, 0, 0, 0, 18892, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 289305, 'Brazier of the Herald - Kirtonos''s gate shut'),
(43192, 0, 0, 37, 14, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Viewing Room door - opened (14 = 3)');

DELETE FROM `creature_movement_template` WHERE `entry` = 14695 AND `point` = 1;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14695, 1, 221.356903, 133.581757, 109.64016, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14695 AND `point` = 2;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14695, 2, 221.075699, 160.426987, 109.64016, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14695 AND `point` = 3;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14695, 3, 181.770874, 159.967178, 109.604874, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14695 AND `point` = 4;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14695, 4, 181.937195, 133.052261, 109.602188, 100, 0, 0, 0);

-- Steps added to scripts the migration does not own: each found by id, command, comments.
DELETE FROM `creature_ai_scripts` WHERE `id` = 3000001 AND `command` = 37 AND `comments` = 'Risen Guard (Polkelt) - one more dead (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3000001, 0, 1, 37, 15, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Risen Guard (Polkelt) - one more dead (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 3000001 AND `command` = 80 AND `comments` = 'Risen Guard (Polkelt) - the guard count reached 3: the gate opens (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3000001, 0, 2, 80, 0, 0, 0, 0, 43196, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289307, 'Risen Guard (Polkelt) - the guard count reached 3: the gate opens (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 3000101 AND `command` = 37 AND `comments` = 'Risen Guard (Theolen) - one more dead (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3000101, 0, 1, 37, 16, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Risen Guard (Theolen) - one more dead (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 3000101 AND `command` = 80 AND `comments` = 'Risen Guard (Theolen) - the guard count reached 4: the gate opens (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3000101, 0, 2, 80, 0, 0, 0, 0, 43203, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289309, 'Risen Guard (Theolen) - the guard count reached 4: the gate opens (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 3000201 AND `command` = 37 AND `comments` = 'Risen Guard (Malicia) - one more dead (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3000201, 0, 1, 37, 17, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Risen Guard (Malicia) - one more dead (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 3000201 AND `command` = 80 AND `comments` = 'Risen Guard (Malicia) - the guard count reached 3: the gate opens (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3000201, 0, 2, 80, 0, 0, 0, 0, 43184, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289311, 'Risen Guard (Malicia) - the guard count reached 3: the gate opens (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 3000301 AND `command` = 37 AND `comments` = 'Risen Guard (Illucia) - one more dead (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3000301, 0, 1, 37, 18, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Risen Guard (Illucia) - one more dead (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 3000301 AND `command` = 80 AND `comments` = 'Risen Guard (Illucia) - the guard count reached 3: the gate opens (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3000301, 0, 2, 80, 0, 0, 0, 0, 35798, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289313, 'Risen Guard (Illucia) - the guard count reached 3: the gate opens (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 3000401 AND `command` = 37 AND `comments` = 'Risen Guard (Barov) - one more dead (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3000401, 0, 1, 37, 19, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Risen Guard (Barov) - one more dead (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 3000401 AND `command` = 80 AND `comments` = 'Risen Guard (Barov) - the guard count reached 4: the gate opens (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3000401, 0, 2, 80, 0, 0, 0, 0, 43188, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289315, 'Risen Guard (Barov) - the guard count reached 4: the gate opens (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 3000501 AND `command` = 37 AND `comments` = 'Risen Guard (Ravenian) - one more dead (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3000501, 0, 1, 37, 20, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Risen Guard (Ravenian) - one more dead (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 3000501 AND `command` = 80 AND `comments` = 'Risen Guard (Ravenian) - the guard count reached 3: the gate opens (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3000501, 0, 2, 80, 0, 0, 0, 0, 43187, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289317, 'Risen Guard (Ravenian) - the guard count reached 3: the gate opens (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1050602 AND `command` = 80 AND `comments` = 'Kirtonos the Herald - failed: his gate opens (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1050602, 0, 1, 80, 0, 0, 0, 0, 18892, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Kirtonos the Herald - failed: his gate opens (trt B286)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1050602 AND `command` = 87 AND `comments` = 'Kirtonos the Herald - failed: the brazier reset (trt B286)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1050602, 0, 2, 87, 0, 0, 0, 0, 43208, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Kirtonos the Herald - failed: the brazier reset (trt B286)');

UPDATE `creature` SET `movement_type` = 0 WHERE `guid` = 2353;
-- A gameobject's state as it spawns (AC3; the table from ac3_gameobject_spawn_state_whole.sql).
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 43192 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 43201 AND `ord` = 0;
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(43192, 0, 289319, 0, 0, 0, 0, 0, 'Viewing Room door: open again once it was opened'),
(43201, 0, 43001, -1, 0, 0, 0, 2890101, 'Gandling''s gate: as the map loads, he is called if due');

-- The generic store's slots (AC7; the table from ac7_instance_data_slot.sql).
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 0;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 1;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 2;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 3;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 4;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 5;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 6;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 7;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 8;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 9;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 10;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 11;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 12;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 13;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 14;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 15;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 16;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 17;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 18;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 19;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 20;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 21;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 22;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 23;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 24;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 25;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 26;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 27;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 28;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 29;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 30;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 31;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 32;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 33;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 34;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 35;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 36;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 37;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 38;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 39;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 40;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 41;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 42;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 43;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 44;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 45;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 46;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 47;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 48;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 49;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 50;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 51;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 52;
DELETE FROM `instance_data_slot` WHERE `map` = 289 AND `slot` = 53;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(289, 0, 1, 'Gandling'),
(289, 1, 1, 'Theolen'),
(289, 2, 1, 'Malicia'),
(289, 3, 1, 'Illucia'),
(289, 4, 1, 'Alexei'),
(289, 5, 1, 'Polkelt'),
(289, 6, 1, 'Ravenian'),
(289, 7, 1, 'Kirtonos'),
(289, 8, 1, 'room of Polkelt (1 in progress, 3 done)'),
(289, 9, 1, 'room of Theolen (1 in progress, 3 done)'),
(289, 10, 1, 'room of Malicia (1 in progress, 3 done)'),
(289, 11, 1, 'room of Illucia (1 in progress, 3 done)'),
(289, 12, 1, 'room of Barov (1 in progress, 3 done)'),
(289, 13, 1, 'room of Ravenian (1 in progress, 3 done)'),
(289, 14, 1, 'Viewing Room door (3 opened)'),
(289, 15, 4, 'dead Risen Guards in the room of Polkelt'),
(289, 16, 4, 'dead Risen Guards in the room of Theolen'),
(289, 17, 4, 'dead Risen Guards in the room of Malicia'),
(289, 18, 4, 'dead Risen Guards in the room of Illucia'),
(289, 19, 4, 'dead Risen Guards in the room of Barov'),
(289, 20, 4, 'dead Risen Guards in the room of Ravenian'),
(289, 21, 4, 'Dawn''s Gambit done (Vectus)'),
(289, 22, 4, 'student 48459 transformed'),
(289, 23, 4, 'student 48460 transformed'),
(289, 24, 4, 'student 48461 transformed'),
(289, 25, 4, 'student 48462 transformed'),
(289, 26, 4, 'student 48463 transformed'),
(289, 27, 4, 'student 48464 transformed'),
(289, 28, 4, 'student 48465 transformed'),
(289, 29, 4, 'student 48466 transformed'),
(289, 30, 4, 'student 48467 transformed'),
(289, 31, 4, 'student 48468 transformed'),
(289, 32, 4, 'student 48948 transformed'),
(289, 33, 4, 'student 48949 transformed'),
(289, 34, 4, 'student 48950 transformed'),
(289, 35, 4, 'student 48951 transformed'),
(289, 36, 4, 'student 48952 transformed'),
(289, 37, 4, 'student 48953 transformed'),
(289, 38, 4, 'student 48954 transformed'),
(289, 39, 4, 'student 48955 transformed'),
(289, 40, 4, 'student 48956 transformed'),
(289, 41, 4, 'student 48957 transformed'),
(289, 42, 4, 'student 91312 transformed'),
(289, 43, 4, 'student 91313 transformed'),
(289, 44, 4, 'student 91314 transformed'),
(289, 45, 4, 'student 91315 transformed'),
(289, 46, 4, 'student 91316 transformed'),
(289, 47, 4, 'student 91317 transformed'),
(289, 48, 4, 'student 91318 transformed'),
(289, 49, 4, 'student 91319 transformed'),
(289, 50, 4, 'student 91320 transformed'),
(289, 51, 4, 'student 91321 transformed'),
(289, 52, 4, 'student 91370 transformed'),
(289, 53, 4, 'student 91371 transformed');

