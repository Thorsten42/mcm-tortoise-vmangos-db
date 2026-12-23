-- Feralas (map 1), Shay Leafrunner: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/feralas.py, then Claude outputs/d6-wip/fe-rows/gen.py, Claude outputs/d6-wip/fe-rows-2/gen.py, Claude outputs/d6-wip/fe-rows-3/gen.py and Claude outputs/d6-wip/fe-rows-4/gen.py from d6_world; feralas_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-zone-feralas is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-zone-feralas`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- Shay: quest 2845 gets StartScript 2845; the rows run only with the C++ gone (condition 62 reversed and swapped on the
-- start and on every rule); her escort lives in map event 777401 (the starter and the group), as Willix's in a42.
-- Differences from the C++: (1) the follower faction is 113 (escort, neutral, passive; restored at her respawn), not the
-- player's own faction template, which varies by race -- as a42 chose for Willix. (2) The bell's line comes at once, where the
-- C++ waited for the next player in sight: its check pWho->IsWithinDistInMap(pWho, ...) compares pWho with itself, so it was
-- always true and the line came on her next line-of-sight tick, beside the bell-ringer's party anyway. (3) The bell sets phase 1,
-- which does not reset the wander timer: after a wander the timer stands at 60 s and runs from the bell, as the C++'s 60 s; a
-- bell rung while she still follows (no wander) leaves the timer running, where the C++ set it back to 60 s. (4) The C++'s
-- FollowerAI check every 300 ms (no member within 100 yd, or the leader off the quest) and the leader's hand-over to a living
-- member are the map event's failure condition each tick (a42's rule, accepted on Willix): a member counts as lost when dead,
-- more than 100 yd away or off 2845; then she despawns and 2845 stays incomplete, as DisappearAndDie never reaches JustDied's
-- FailQuest -- only her death fails it. (5) The wander distance is one of four fixed distances (26.9, 30.6, 34.4, 38.1 yd) at a
-- random angle, where the C++ drew any distance from 25 to 40. (6) Rockbiter is looked for with a once-a-second timer within
-- 20 yd, where the C++ fired on line of sight. (7) The 910 s despawn is the map event's time limit; its failure script fails
-- nothing more (the quest's own LimitTime 900 has failed 2845 already) and despawns her if she is alive.
-- B307 (Claude outputs/b307-feralas-rows-spec.md): the module's other seven names. Their script_names stay, so the module is
-- the switch; only quest 2969's StartScript needs Shay's C++-gone gate. Gregan 7775 gets menu 1802/1801 (the Bait only with
-- The Videre Elixir incomplete), the Screecher Spirit 8612 menu 1405 (the credit, then not selectable), the arena bosses
-- 11447 / 11497 / 11498 EventAI rows in place of their dormant vmangos ones (taken away here, put back by the restore), Kindal
-- 7956 and the sprites 7997 map event 777500. 777452 is G30 (CONDITION_POSITION_Z, a core branch of its own): a core without it
-- refuses the three invocation rules' step, so this file is for the d6 line, not i1.
-- What the rows say differently from the C++ (Build notes of the spec): a sprite's 0-3 s is the quarter-points 0 / 1 / 2 / 3 s and
-- the start/end picks are integer percents (27/27/46, 33/33/34; at most 0.18 pp off 1/11); the Lotus is 49 % x 34 % = 1/6; the
-- invocation retries every second while nobody is on the stands (the C++ asks every update); FAIL_QUEST is the group's (the C++
-- failed the leader only); Kindal despawns at once on success and returns 10 s later, the sprites' Spell-25681 visual is not
-- reproduced.
-- FE1 box 4 (fe-rows, test-cases/Feralas/SHEET.md 1.11): made identical to the C++ after the above. The bell sets the
-- wander timer to 60 s and Shay follows the escort's leader (D3, D6; this replaces (3)'s last clause). The invocation
-- remembers its pick (777476: z above 142), sends the spell-go 25681 to it (CF_SPELL_GO_ONLY, the C++'s SendSpellGo) and
-- pulls it; a floor pick stops the action and is asked again next tick (D9, D10). Kindal lost is not a failed quest
-- (777508 needs her dead, 738: D19); the sprites burn only a mana victim (469196: D21); after the sixth death she leaves
-- once out of combat (rule 795613: D23). Still as the C++ does not: FAIL_QUEST is the group's (D18, no leader-only form).
-- FE1 fe-rows-2: Kindal's aggro line (795611) goes to the aggro's invoker, the C++'s EnterCombat(pVictim)
-- (fe:706-709), not to her victim: combat begun by a killing blow has no victim yet, and the line was lost.
-- FE1 fe-rows-3: Mushgog's Enrage (1144714) is asked again on each 500 ms tick until it is cast (event_flags 8, step
-- data_flags 12), as the timers are: refused behind a timer cast of the same tick (spell in progress), it was lost for the fight.
-- FE2 fe-rows-4: Skarr's Knockdown is back as rule 1149813, spell 11428 (the module's fix of 16033, The Razza's Chain
-- Lightning at 150 mana he never had: fe:495): 5-7 s, then every 10-13 s once a cast lands, as the C++'s timer (fe:517, fe:557-563).

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 7774;
UPDATE `creature_template` SET `gossip_menu_id` = 1802 WHERE `entry` = 7775;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 7956;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 7997;
UPDATE `creature_template` SET `gossip_menu_id` = 1405 WHERE `entry` = 8612;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11447;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11497;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11498;

DELETE FROM `conditions` WHERE `condition_entry` IN (777428, 777432, 777433, 777434, 777435, 777436, 777438, 777451, 777452, 777454, 777455, 777456, 777457, 777458, 777459, 777460, 777461, 777462, 777463, 777464, 777465, 777466, 777467, 777468, 777469, 777470, 777471, 777472, 777473, 777474, 777475, 777476);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(777428, 36, 777401, 0, 0, 0, 0),
(777432, 9, 2845, 1, 0, 0, 1),
(777433, -2, 230126, 777432, 0, 0, 0),
(777434, 47, 777401, 777433, 0, 0, 0),
(777435, -1, 999, 777434, 0, 0, 0),
(777436, -2, 230130, 777435, 0, 0, 0),
(777438, -1, 230121, 85, 0, 0, 0),
(777451, 9, 3909, 1, 0, 0, 0),
(777452, 68, 142, 0, 0, 0, 2),
(777454, 36, 777500, 0, 0, 0, 0),
(777455, 35, 777500, 0, 6, 1, 0),
(777456, 35, 777500, 1, 6, 1, 0),
(777457, 35, 777500, 2, 0, 0, 0),
(777458, 9, 2969, 1, 0, 0, 0),
(777464, 35, 777500, 3, 0, 0, 0),
(777459, 9, 2969, 1, 0, 0, 1),
(777460, -2, 230126, 777459, 0, 0, 0),
(777461, 47, 777500, 777460, 0, 0, 0),
(777462, -1, 999, 777461, 0, 0, 0),
(777463, -2, 230130, 777462, 0, 0, 0),
(777465, 54, -4532, 808, 60, 5, 2),
(777466, 54, -4513, 765, 61, 5, 2),
(777467, 54, -4529, 825, 61, 5, 2),
(777468, 54, -4564, 877, 61, 5, 2),
(777469, 54, -4578, 891, 66, 5, 2),
(777470, 54, -4593, 891, 69, 5, 2),
(777471, 54, -4582, 751, 50, 5, 2),
(777472, 54, -4573, 741, 46, 5, 2),
(777473, 54, -4558, 730, 46, 5, 2),
(777474, 54, -4529, 707, 61, 5, 2),
(777475, 54, -4516, 697, 64, 5, 2),
(777476, 68, 142, 0, 0, 0, 0);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0),
(230126, 25, 2, 100, 0, 0, 0),
(469196, 91, 0, 0, 0, 0, 0);

DELETE FROM `broadcast_text` WHERE `entry` IN (777439, 777440, 777441, 777442, 777443, 777444, 777445, 777446, 777447, 777448, 777449, 777450);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(777439, 'Don''t forget to get my bell out of the chest here. And remember, if do happen to wander off, just ring it and I''ll find you again.', 'Don''t forget to get my bell out of the chest here. And remember, if do happen to wander off, just ring it and I''ll find you again.', 0, 0, 0, 1, 0, 0, 0, 0, 0),
(777447, '%s begins to wander off.', '%s begins to wander off.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(777440, 'Are we taking the scenic route?', 'Are we taking the scenic route?', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(777441, 'Oh, what a beautiful flower over there...', 'Oh, what a beautiful flower over there...', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(777442, 'Are you sure this is the right way? Maybe we should go this way instead...', 'Are you sure this is the right way? Maybe we should go this way instead...', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(777443, 'Hmmm, I wonder what''s over this way?', 'Hmmm, I wonder what''s over this way?', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(777444, 'This is quite an adventure!', 'This is quite an adventure!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(777445, 'Oh, I wandered off again. I''m sorry.', 'Oh, I wandered off again. I''m sorry.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(777446, 'The bell again, such a sweet sound.', 'The bell again, such a sweet sound.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(777448, 'Oh, here you are, Rockbiter! I''m sorry, I know I''m not supposed to wander off.', 'Oh, here you are, Rockbiter! I''m sorry, I know I''m not supposed to wander off.', 0, 0, 0, 1, 0, 0, 0, 0, 0),
(777449, 'I''m so glad yer back Shay. Please, don''t ever run off like that again! What would I tell yer parents if I lost ya?', 'I''m so glad yer back Shay. Please, don''t ever run off like that again! What would I tell yer parents if I lost ya?', 0, 0, 0, 1, 0, 0, 0, 0, 0),
(777450, 'Leaf him alone Mushgog!', 'Leaf him alone Mushgog!', 1, 0, 0, 0, 0, 0, 0, 0, 0);

-- Existing rows taken away: the restore puts them back.
DELETE FROM `creature_ai_events` WHERE `id` = 1144701;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1144701;
DELETE FROM `creature_ai_events` WHERE `id` = 1144702;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1144702;
DELETE FROM `creature_ai_events` WHERE `id` = 1144703;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1144703;
DELETE FROM `creature_ai_events` WHERE `id` = 1144704;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1144704;
DELETE FROM `creature_ai_events` WHERE `id` = 1144705;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1144705;
DELETE FROM `creature_ai_events` WHERE `id` = 1149701;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1149701;
DELETE FROM `creature_ai_events` WHERE `id` = 1149702;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1149702;
DELETE FROM `creature_ai_events` WHERE `id` = 1149703;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1149703;
DELETE FROM `creature_ai_events` WHERE `id` = 1149704;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1149704;
DELETE FROM `creature_ai_events` WHERE `id` = 1149705;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1149705;
DELETE FROM `creature_ai_events` WHERE `id` = 1149706;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1149706;
DELETE FROM `creature_ai_events` WHERE `id` = 1149707;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1149707;
DELETE FROM `creature_ai_events` WHERE `id` = 1149801;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1149801;
DELETE FROM `creature_ai_events` WHERE `id` = 1149802;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1149802;
DELETE FROM `creature_ai_events` WHERE `id` = 1149803;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1149803;
DELETE FROM `creature_ai_events` WHERE `id` = 1149804;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1149804;
DELETE FROM `creature_ai_events` WHERE `id` IN (777402, 777403, 777404, 795611, 795612, 795613, 799711, 799712, 799713, 799714, 799715, 799716, 799717, 799718, 799719, 799720, 799721, 799722, 799723, 799724, 799725, 799726, 799727, 799728, 799729, 799730, 799731, 799732, 799733, 799734, 799735, 799736, 799737, 799738, 799739, 799740, 799741, 799742, 799743, 799744, 799745, 799746, 799747, 799748, 799749, 799750, 799751, 799752, 799753, 1144711, 1144712, 1144713, 1144714, 1144715, 1144716, 1144717, 1144718, 1144719, 1149711, 1149712, 1149713, 1149714, 1149715, 1149716, 1149811, 1149812, 1149813, 1149814, 1149815, 1149816, 1149817);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(777402, 7774, 230121, 1, 268435453, 100, 1, 30000, 30000, 60000, 60000, 777402, 0, 0, 'Shay - 30 s then every 60 s out of combat while she follows: wanders off (trt B305)'),
(777403, 7774, 777438, 8, 268435449, 100, 1, 11402, 127, 0, 0, 777403, 0, 0, 'Shay - Shay''s Bell from a player: runs, follows the leader again, a line, the wander 60 s off (trt B305, FE1)'),
(777404, 7774, 230121, 1, 268435449, 100, 1, 1000, 1000, 1000, 1000, 777404, 0, 0, 'Shay - every second while she follows: Rockbiter within 20 yd (trt B305)'),
(1144711, 11447, 0, 0, 0, 100, 9, 6000, 6000, 7500, 12000, 1144711, 0, 0, 'Mushgog - Spore Cloud: 6-6 s, then every 7.5-12 s once a cast lands (trt B307)'),
(1144712, 11447, 0, 0, 0, 100, 9, 2000, 2000, 8000, 12000, 1144712, 0, 0, 'Mushgog - Entangling Roots: 2-2 s, then every 8-12 s once a cast lands (trt B307)'),
(1144713, 11447, 0, 0, 0, 100, 9, 3500, 3500, 5000, 9000, 1144713, 0, 0, 'Mushgog - Thorn Volley: 3.5-3.5 s, then every 5-9 s once a cast lands (trt B307)'),
(1144714, 11447, 0, 2, 0, 100, 8, 19, 0, 0, 0, 1144714, 0, 0, 'Mushgog - below 20 %: Enrage, once per reset; a refused cast is asked again next tick (trt B307, FE1 fe-rows-3)'),
(1144715, 11447, 0, 0, 268435454, 100, 9, 1000, 1000, 1000, 1000, 1144715, 0, 0, 'Mushgog - every second in phase 0 (a pick on the floor: again next tick): a random attacker on the stands is brought to him (trt B307, FE1)'),
(1144716, 11447, 0, 0, 268435453, 100, 1, 5000, 10000, 5000, 10000, 1144716, 0, 0, 'Mushgog - 5-10 s in phase 1: the invocation may come again (trt B307)'),
(1144717, 11447, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1144717, 0, 0, 'Mushgog - the pull: Griniblix yells (trt B307)'),
(1144718, 11447, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1144718, 0, 0, 'Mushgog - reset: phase 0 (the AI keeps its phase through an evade) (trt B307)'),
(1144719, 11447, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1144719, 0, 0, 'Mushgog - dies: 1 in 6 a Black Lotus (trt B307)'),
(1149711, 11497, 0, 0, 0, 100, 9, 5000, 5000, 6000, 6000, 1149711, 0, 0, 'The Razza - Poison Bolt: 5-5 s, then every 6-6 s once a cast lands (trt B307)'),
(1149712, 11497, 0, 0, 0, 100, 9, 9000, 9000, 4000, 7000, 1149712, 0, 0, 'The Razza - Chain Lightning: 9-9 s, then every 4-7 s once a cast lands (trt B307)'),
(1149713, 11497, 0, 0, 268435454, 100, 9, 1000, 1000, 1000, 1000, 1149713, 0, 0, 'The Razza - every second in phase 0 (a pick on the floor: again next tick): a random attacker on the stands is brought to him (trt B307, FE1)'),
(1149714, 11497, 0, 0, 268435453, 100, 1, 5000, 10000, 5000, 10000, 1149714, 0, 0, 'The Razza - 5-10 s in phase 1: the invocation may come again (trt B307)'),
(1149715, 11497, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1149715, 0, 0, 'The Razza - the pull: Griniblix yells (trt B307)'),
(1149716, 11497, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1149716, 0, 0, 'The Razza - reset: phase 0 (the AI keeps its phase through an evade) (trt B307)'),
(1149811, 11498, 0, 0, 0, 100, 9, 7000, 10000, 7000, 10000, 1149811, 0, 0, 'Skarr the Unbreakable - Cleave: 7-10 s, then every 7-10 s once a cast lands (trt B307)'),
(1149812, 11498, 0, 0, 0, 100, 9, 8000, 12000, 9000, 15000, 1149812, 0, 0, 'Skarr the Unbreakable - Mortal Strike: 8-12 s, then every 9-15 s once a cast lands (trt B307)'),
(1149813, 11498, 0, 0, 0, 100, 9, 5000, 7000, 10000, 13000, 1149813, 0, 0, 'Skarr the Unbreakable - Knockdown 11428: 5-7 s, then every 10-13 s once a cast lands (fe:495, fe:517, fe:557-563; FE2 item 1, fe-rows-4)'),
(1149814, 11498, 0, 0, 268435454, 100, 9, 1000, 1000, 1000, 1000, 1149814, 0, 0, 'Skarr the Unbreakable - every second in phase 0 (a pick on the floor: again next tick): a random attacker on the stands is brought to him (trt B307, FE1)'),
(1149815, 11498, 0, 0, 268435453, 100, 1, 5000, 10000, 5000, 10000, 1149815, 0, 0, 'Skarr the Unbreakable - 5-10 s in phase 1: the invocation may come again (trt B307)'),
(1149816, 11498, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1149816, 0, 0, 'Skarr the Unbreakable - the pull: Griniblix yells (trt B307)'),
(1149817, 11498, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1149817, 0, 0, 'Skarr the Unbreakable - reset: phase 0 (the AI keeps its phase through an evade) (trt B307)'),
(799711, 7997, 0, 29, 268435453, 100, 1, 8, 1, 0, 0, 799711, 0, 0, 'Captured Sprite Darter - at start point 2 (pair 0): on to end point 3 (trt B307)'),
(799712, 7997, 0, 29, 268435451, 100, 1, 8, 1, 0, 0, 799712, 0, 0, 'Captured Sprite Darter - at start point 2 (pair 1): on to end point 4 (trt B307)'),
(799713, 7997, 0, 29, 268435447, 100, 1, 8, 1, 0, 0, 799713, 0, 0, 'Captured Sprite Darter - at start point 2 (pair 2): on to end point 5 (trt B307)'),
(799714, 7997, 0, 29, 268435439, 100, 1, 8, 1, 0, 0, 799714, 0, 0, 'Captured Sprite Darter - at start point 0 (pair 3): on to end point 6 (trt B307)'),
(799715, 7997, 0, 29, 268435423, 100, 1, 8, 1, 0, 0, 799715, 0, 0, 'Captured Sprite Darter - at start point 0 (pair 4): on to end point 7 (trt B307)'),
(799716, 7997, 0, 29, 268435391, 100, 1, 8, 1, 0, 0, 799716, 0, 0, 'Captured Sprite Darter - at start point 0 (pair 5): on to end point 8 (trt B307)'),
(799717, 7997, 0, 29, 268435327, 100, 1, 8, 1, 0, 0, 799717, 0, 0, 'Captured Sprite Darter - at start point 1 (pair 6): on to end point 6 (trt B307)'),
(799718, 7997, 0, 29, 268435199, 100, 1, 8, 1, 0, 0, 799718, 0, 0, 'Captured Sprite Darter - at start point 1 (pair 7): on to end point 7 (trt B307)'),
(799719, 7997, 0, 29, 268434943, 100, 1, 8, 1, 0, 0, 799719, 0, 0, 'Captured Sprite Darter - at start point 1 (pair 8): on to end point 8 (trt B307)'),
(799720, 7997, 0, 29, 268434431, 100, 1, 8, 1, 0, 0, 799720, 0, 0, 'Captured Sprite Darter - at start point 1 (pair 9): on to end point 9 (trt B307)'),
(799721, 7997, 0, 29, 268433407, 100, 1, 8, 1, 0, 0, 799721, 0, 0, 'Captured Sprite Darter - at start point 1 (pair 10): on to end point 10 (trt B307)'),
(799722, 7997, 0, 29, 268431359, 100, 1, 8, 2, 0, 0, 799722, 0, 0, 'Captured Sprite Darter - at end point 3: saved (trt B307)'),
(799747, 7997, 0, 29, 268427263, 100, 1, 8, 2, 0, 0, 799747, 0, 0, 'Captured Sprite Darter - at end point 4: saved (trt B307)'),
(799748, 7997, 0, 29, 268419071, 100, 1, 8, 2, 0, 0, 799748, 0, 0, 'Captured Sprite Darter - at end point 5: saved (trt B307)'),
(799749, 7997, 0, 29, 268140543, 100, 1, 8, 2, 0, 0, 799749, 0, 0, 'Captured Sprite Darter - at end point 6: saved (trt B307)'),
(799750, 7997, 0, 29, 267845631, 100, 1, 8, 2, 0, 0, 799750, 0, 0, 'Captured Sprite Darter - at end point 7: saved (trt B307)'),
(799751, 7997, 0, 29, 267255807, 100, 1, 8, 2, 0, 0, 799751, 0, 0, 'Captured Sprite Darter - at end point 8: saved (trt B307)'),
(799752, 7997, 0, 29, 266338303, 100, 1, 8, 2, 0, 0, 799752, 0, 0, 'Captured Sprite Darter - at end point 9: saved (trt B307)'),
(799753, 7997, 0, 29, 264241151, 100, 1, 8, 2, 0, 0, 799753, 0, 0, 'Captured Sprite Darter - at end point 10: saved (trt B307)'),
(799723, 7997, 0, 7, 268435453, 100, 0, 0, 0, 0, 0, 799723, 0, 0, 'Captured Sprite Darter - evade in phase 1: back to point 2 (pair 0) (trt B307)'),
(799724, 7997, 0, 7, 268431359, 100, 0, 0, 0, 0, 0, 799724, 0, 0, 'Captured Sprite Darter - evade in phase 12: back to point 3 (pair 0) (trt B307)'),
(799725, 7997, 0, 7, 268435451, 100, 0, 0, 0, 0, 0, 799725, 0, 0, 'Captured Sprite Darter - evade in phase 2: back to point 2 (pair 1) (trt B307)'),
(799726, 7997, 0, 7, 268427263, 100, 0, 0, 0, 0, 0, 799726, 0, 0, 'Captured Sprite Darter - evade in phase 13: back to point 4 (pair 1) (trt B307)'),
(799727, 7997, 0, 7, 268435447, 100, 0, 0, 0, 0, 0, 799727, 0, 0, 'Captured Sprite Darter - evade in phase 3: back to point 2 (pair 2) (trt B307)'),
(799728, 7997, 0, 7, 268419071, 100, 0, 0, 0, 0, 0, 799728, 0, 0, 'Captured Sprite Darter - evade in phase 14: back to point 5 (pair 2) (trt B307)'),
(799729, 7997, 0, 7, 268435439, 100, 0, 0, 0, 0, 0, 799729, 0, 0, 'Captured Sprite Darter - evade in phase 4: back to point 0 (pair 3) (trt B307)'),
(799730, 7997, 0, 7, 268402687, 100, 0, 0, 0, 0, 0, 799730, 0, 0, 'Captured Sprite Darter - evade in phase 15: back to point 6 (pair 3) (trt B307)'),
(799731, 7997, 0, 7, 268435423, 100, 0, 0, 0, 0, 0, 799731, 0, 0, 'Captured Sprite Darter - evade in phase 5: back to point 0 (pair 4) (trt B307)'),
(799732, 7997, 0, 7, 268369919, 100, 0, 0, 0, 0, 0, 799732, 0, 0, 'Captured Sprite Darter - evade in phase 16: back to point 7 (pair 4) (trt B307)'),
(799733, 7997, 0, 7, 268435391, 100, 0, 0, 0, 0, 0, 799733, 0, 0, 'Captured Sprite Darter - evade in phase 6: back to point 0 (pair 5) (trt B307)'),
(799734, 7997, 0, 7, 268304383, 100, 0, 0, 0, 0, 0, 799734, 0, 0, 'Captured Sprite Darter - evade in phase 17: back to point 8 (pair 5) (trt B307)'),
(799735, 7997, 0, 7, 268435327, 100, 0, 0, 0, 0, 0, 799735, 0, 0, 'Captured Sprite Darter - evade in phase 7: back to point 1 (pair 6) (trt B307)'),
(799736, 7997, 0, 7, 268173311, 100, 0, 0, 0, 0, 0, 799736, 0, 0, 'Captured Sprite Darter - evade in phase 18: back to point 6 (pair 6) (trt B307)'),
(799737, 7997, 0, 7, 268435199, 100, 0, 0, 0, 0, 0, 799737, 0, 0, 'Captured Sprite Darter - evade in phase 8: back to point 1 (pair 7) (trt B307)'),
(799738, 7997, 0, 7, 267911167, 100, 0, 0, 0, 0, 0, 799738, 0, 0, 'Captured Sprite Darter - evade in phase 19: back to point 7 (pair 7) (trt B307)'),
(799739, 7997, 0, 7, 268434943, 100, 0, 0, 0, 0, 0, 799739, 0, 0, 'Captured Sprite Darter - evade in phase 9: back to point 1 (pair 8) (trt B307)'),
(799740, 7997, 0, 7, 267386879, 100, 0, 0, 0, 0, 0, 799740, 0, 0, 'Captured Sprite Darter - evade in phase 20: back to point 8 (pair 8) (trt B307)'),
(799741, 7997, 0, 7, 268434431, 100, 0, 0, 0, 0, 0, 799741, 0, 0, 'Captured Sprite Darter - evade in phase 10: back to point 1 (pair 9) (trt B307)'),
(799742, 7997, 0, 7, 266338303, 100, 0, 0, 0, 0, 0, 799742, 0, 0, 'Captured Sprite Darter - evade in phase 21: back to point 9 (pair 9) (trt B307)'),
(799743, 7997, 0, 7, 268433407, 100, 0, 0, 0, 0, 0, 799743, 0, 0, 'Captured Sprite Darter - evade in phase 11: back to point 1 (pair 10) (trt B307)'),
(799744, 7997, 0, 7, 264241151, 100, 0, 0, 0, 0, 0, 799744, 0, 0, 'Captured Sprite Darter - evade in phase 22: back to point 10 (pair 10) (trt B307)'),
(799745, 7997, 0, 0, 0, 100, 9, 3000, 6000, 7000, 10000, 799745, 0, 0, 'Captured Sprite Darter - Mana Burn on a mana victim: 3-6 s, then every 7-10 s once a cast lands (trt B307, FE1)'),
(799746, 7997, 0, 6, 0, 100, 0, 0, 0, 0, 0, 799746, 0, 0, 'Captured Sprite Darter - dies: one more lost (trt B307)'),
(795611, 7956, 0, 4, 0, 100, 0, 0, 0, 0, 0, 795611, 0, 0, 'Kindal - the fight starts: one of four lines to the victim (trt B307)'),
(795612, 7956, 0, 11, 0, 100, 1, 0, 0, 0, 0, 795612, 0, 0, 'Kindal - spawns: her next death is back in 10 s (SetRespawnTime(10)) (trt B307)'),
(795613, 7956, 0, 38, 268435453, 100, 136, 0, 0, 0, 0, 795613, 0, 0, 'Kindal - the sixth sprite dead, out of combat: gone, back at her respawn (trt FE1)');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (777402, 777403, 777404, 795611, 795612, 795613, 799711, 799712, 799713, 799714, 799715, 799716, 799717, 799718, 799719, 799720, 799721, 799722, 799723, 799724, 799725, 799726, 799727, 799728, 799729, 799730, 799731, 799732, 799733, 799734, 799735, 799736, 799737, 799738, 799739, 799740, 799741, 799742, 799743, 799744, 799745, 799746, 799747, 799748, 799749, 799750, 799751, 799752, 799753, 1144711, 1144712, 1144713, 1144714, 1144715, 1144716, 1144717, 1144718, 1144719, 1149711, 1149712, 1149713, 1149714, 1149715, 1149716, 1149811, 1149812, 1149813, 1149814, 1149815, 1149816, 1149817);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(777402, 0, 0, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 2: wandering (trt B305)'),
(777402, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 777447, 0, 0, 0, 0, 0, 0, 0, 0, 'Shay - "%s begins to wander off." (trt B305)'),
(777402, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777440, 777441, 777442, 777443, 0, 0, 0, 0, 0, 'Shay - one of four wander lines (trt B305)'),
(777402, 0, 3, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (trt B305)'),
(777402, 0, 4, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stops following (the motion master cleared) (trt B305)'),
(777402, 0, 5, 39, 777421, 777422, 777423, 777424, 0, 0, 0, 0, 25, 25, 25, 25, 0, 0, 0, 0, 0, 'one of four distances, 25-40 yd cut in four (trt B305)'),
(777403, 0, 0, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'runs (trt B305)'),
(777403, 0, 1, 20, 14, 0, 0, 0, 777401, 0, 21, 16, 0, 0, 0, 0, 5.0, 0, 0, 1.5707964, 0, 'follows the escort''s leader again at 5 yd (map event 777401''s target; fe:180-185, D6) (trt FE1)'),
(777403, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777444, 777445, 777446, 0, 0, 0, 0, 0, 0, 'Shay - one of three lines for the bell (trt B305)'),
(777403, 0, 3, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 1: following (the wander timer runs again) (trt B305)'),
(777403, 0, 4, 115, 777402, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wander 60 s from now, as the recall line sets it (fe:147-148, D3) (trt FE1)'),
(777404, 0, 0, 39, 777420, 0, 0, 0, 7765, 20, 8, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the nearest Rockbiter within 20 yd (none: nothing) (trt B305)'),
(1144711, 0, 0, 15, 22948, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mushgog - Spore Cloud (trt B307)'),
(1144712, 0, 0, 15, 12747, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mushgog - Entangling Roots (trt B307)'),
(1144713, 0, 0, 15, 21748, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mushgog - Thorn Volley (trt B307)'),
(1144714, 0, 0, 15, 8599, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mushgog - Enrage (8599) on himself; refused (spell in progress), the step fails and the rule is asked again (trt B307, FE1 fe-rows-3)'),
(1144715, 0, 0, 107, 0, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 777476, 'a random attacker above z 142 remembered (slot 0); on the floor: the action stops, asked again next tick (fe:383-389, D9) (trt FE1)'),
(1144715, 0, 1, 15, 25681, 8192, 0, 0, 0, 0, 31, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the spell-go 25681 from the boss to it, nothing cast (SendSpellGo, fe:391, D10) (trt FE1)'),
(1144715, 0, 2, 6, 1, 14, 1, 1, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 5.0, 0, 777452, 'the remembered attacker to the boss, 5 yd up, its own facing (fe:392) (trt FE1)'),
(1144715, 0, 3, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 1: the 5-10 s of quiet (trt B307)'),
(1144716, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0 (trt B307)'),
(1144717, 0, 0, 0, 1, 0, 0, 0, 14395, 1800, 8, 18, 777450, 0, 0, 0, 0, 0, 0, 0, 1000, 'Griniblix the Spectator yells (alive only) (trt B307)'),
(1144718, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0 (trt B307)'),
(1144719, 0, 0, 39, 777481, 0, 0, 0, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 0, 0, 'one in two (trt B307)'),
(1149711, 0, 0, 15, 22937, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Razza - Poison Bolt (trt B307)'),
(1149712, 0, 0, 15, 16033, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Razza - Chain Lightning (trt B307)'),
(1149713, 0, 0, 107, 0, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 777476, 'a random attacker above z 142 remembered (slot 0); on the floor: the action stops, asked again next tick (fe:383-389, D9) (trt FE1)'),
(1149713, 0, 1, 15, 25681, 8192, 0, 0, 0, 0, 31, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the spell-go 25681 from the boss to it, nothing cast (SendSpellGo, fe:391, D10) (trt FE1)'),
(1149713, 0, 2, 6, 1, 14, 1, 1, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 5.0, 0, 777452, 'the remembered attacker to the boss, 5 yd up, its own facing (fe:392) (trt FE1)'),
(1149713, 0, 3, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 1: the 5-10 s of quiet (trt B307)'),
(1149714, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0 (trt B307)'),
(1149715, 0, 0, 0, 1, 0, 0, 0, 14395, 1800, 8, 18, 9504, 0, 0, 0, 0, 0, 0, 0, 1000, 'Griniblix the Spectator yells (alive only) (trt B307)'),
(1149716, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0 (trt B307)'),
(1149811, 0, 0, 15, 15496, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Skarr the Unbreakable - Cleave (trt B307)'),
(1149812, 0, 0, 15, 15708, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Skarr the Unbreakable - Mortal Strike (trt B307)'),
(1149813, 0, 0, 15, 11428, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Skarr the Unbreakable - Knockdown (11428) on the victim (FE2 item 1, fe-rows-4)'),
(1149814, 0, 0, 107, 0, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 777476, 'a random attacker above z 142 remembered (slot 0); on the floor: the action stops, asked again next tick (fe:383-389, D9) (trt FE1)'),
(1149814, 0, 1, 15, 25681, 8192, 0, 0, 0, 0, 31, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the spell-go 25681 from the boss to it, nothing cast (SendSpellGo, fe:391, D10) (trt FE1)'),
(1149814, 0, 2, 6, 1, 14, 1, 1, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 5.0, 0, 777452, 'the remembered attacker to the boss, 5 yd up, its own facing (fe:392) (trt FE1)'),
(1149814, 0, 3, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 1: the 5-10 s of quiet (trt B307)'),
(1149815, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0 (trt B307)'),
(1149816, 0, 0, 0, 1, 0, 0, 0, 14395, 1800, 8, 18, 9507, 0, 0, 0, 0, 0, 0, 0, 1000, 'Griniblix the Spectator yells (alive only) (trt B307)'),
(1149817, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0 (trt B307)'),
(799711, 0, 0, 32, 777467, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of start point 2 (an evade informs too) (trt B307)'),
(799711, 0, 1, 44, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 12: on the way to end point 3 (trt B307)'),
(799711, 0, 2, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4563.52, 877.13, 61.07, 0, 0, 'runs to end point 3 (point 2, pathfinding) (trt B307)'),
(799712, 0, 0, 32, 777467, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of start point 2 (an evade informs too) (trt B307)'),
(799712, 0, 1, 44, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 13: on the way to end point 4 (trt B307)'),
(799712, 0, 2, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4578.42, 891.02, 65.79, 0, 0, 'runs to end point 4 (point 2, pathfinding) (trt B307)'),
(799713, 0, 0, 32, 777467, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of start point 2 (an evade informs too) (trt B307)'),
(799713, 0, 1, 44, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 14: on the way to end point 5 (trt B307)'),
(799713, 0, 2, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4592.71, 890.61, 69.11, 0, 0, 'runs to end point 5 (point 2, pathfinding) (trt B307)'),
(799714, 0, 0, 32, 777465, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of start point 0 (an evade informs too) (trt B307)'),
(799714, 0, 1, 44, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 15: on the way to end point 6 (trt B307)'),
(799714, 0, 2, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4582.46, 751.2, 49.65, 0, 0, 'runs to end point 6 (point 2, pathfinding) (trt B307)'),
(799715, 0, 0, 32, 777465, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of start point 0 (an evade informs too) (trt B307)'),
(799715, 0, 1, 44, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 16: on the way to end point 7 (trt B307)'),
(799715, 0, 2, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4572.83, 741.11, 45.69, 0, 0, 'runs to end point 7 (point 2, pathfinding) (trt B307)'),
(799716, 0, 0, 32, 777465, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of start point 0 (an evade informs too) (trt B307)'),
(799716, 0, 1, 44, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 17: on the way to end point 8 (trt B307)'),
(799716, 0, 2, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4557.85, 730.01, 45.57, 0, 0, 'runs to end point 8 (point 2, pathfinding) (trt B307)'),
(799717, 0, 0, 32, 777466, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of start point 1 (an evade informs too) (trt B307)'),
(799717, 0, 1, 44, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 18: on the way to end point 6 (trt B307)'),
(799717, 0, 2, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4582.46, 751.2, 49.65, 0, 0, 'runs to end point 6 (point 2, pathfinding) (trt B307)'),
(799718, 0, 0, 32, 777466, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of start point 1 (an evade informs too) (trt B307)'),
(799718, 0, 1, 44, 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 19: on the way to end point 7 (trt B307)'),
(799718, 0, 2, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4572.83, 741.11, 45.69, 0, 0, 'runs to end point 7 (point 2, pathfinding) (trt B307)'),
(799719, 0, 0, 32, 777466, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of start point 1 (an evade informs too) (trt B307)'),
(799719, 0, 1, 44, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 20: on the way to end point 8 (trt B307)'),
(799719, 0, 2, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4557.85, 730.01, 45.57, 0, 0, 'runs to end point 8 (point 2, pathfinding) (trt B307)'),
(799720, 0, 0, 32, 777466, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of start point 1 (an evade informs too) (trt B307)'),
(799720, 0, 1, 44, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 21: on the way to end point 9 (trt B307)'),
(799720, 0, 2, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4529.02, 706.96, 60.7, 0, 0, 'runs to end point 9 (point 2, pathfinding) (trt B307)'),
(799721, 0, 0, 32, 777466, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of start point 1 (an evade informs too) (trt B307)'),
(799721, 0, 1, 44, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 22: on the way to end point 10 (trt B307)'),
(799721, 0, 2, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4515.88, 696.6, 64.38, 0, 0, 'runs to end point 10 (point 2, pathfinding) (trt B307)'),
(799722, 0, 0, 32, 777468, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of end point 3 (an evade informs too) (trt B307)'),
(799722, 0, 1, 65, 777500, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777454, 'one more saved (while the escort runs) (trt B307)'),
(799722, 0, 2, 39, 777505, 0, 0, 0, 50005, 0, 9, 22, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Kindal counts them (her script asks for six) (trt B307)'),
(799722, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone at once (trt B307)'),
(799747, 0, 0, 32, 777469, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of end point 4 (an evade informs too) (trt B307)'),
(799747, 0, 1, 65, 777500, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777454, 'one more saved (while the escort runs) (trt B307)'),
(799747, 0, 2, 39, 777505, 0, 0, 0, 50005, 0, 9, 22, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Kindal counts them (her script asks for six) (trt B307)'),
(799747, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone at once (trt B307)'),
(799748, 0, 0, 32, 777470, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of end point 5 (an evade informs too) (trt B307)'),
(799748, 0, 1, 65, 777500, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777454, 'one more saved (while the escort runs) (trt B307)'),
(799748, 0, 2, 39, 777505, 0, 0, 0, 50005, 0, 9, 22, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Kindal counts them (her script asks for six) (trt B307)'),
(799748, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone at once (trt B307)'),
(799749, 0, 0, 32, 777471, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of end point 6 (an evade informs too) (trt B307)'),
(799749, 0, 1, 65, 777500, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777454, 'one more saved (while the escort runs) (trt B307)'),
(799749, 0, 2, 39, 777505, 0, 0, 0, 50005, 0, 9, 22, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Kindal counts them (her script asks for six) (trt B307)'),
(799749, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone at once (trt B307)'),
(799750, 0, 0, 32, 777472, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of end point 7 (an evade informs too) (trt B307)'),
(799750, 0, 1, 65, 777500, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777454, 'one more saved (while the escort runs) (trt B307)'),
(799750, 0, 2, 39, 777505, 0, 0, 0, 50005, 0, 9, 22, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Kindal counts them (her script asks for six) (trt B307)'),
(799750, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone at once (trt B307)'),
(799751, 0, 0, 32, 777473, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of end point 8 (an evade informs too) (trt B307)'),
(799751, 0, 1, 65, 777500, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777454, 'one more saved (while the escort runs) (trt B307)'),
(799751, 0, 2, 39, 777505, 0, 0, 0, 50005, 0, 9, 22, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Kindal counts them (her script asks for six) (trt B307)'),
(799751, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone at once (trt B307)'),
(799752, 0, 0, 32, 777474, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of end point 9 (an evade informs too) (trt B307)'),
(799752, 0, 1, 65, 777500, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777454, 'one more saved (while the escort runs) (trt B307)'),
(799752, 0, 2, 39, 777505, 0, 0, 0, 50005, 0, 9, 22, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Kindal counts them (her script asks for six) (trt B307)'),
(799752, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone at once (trt B307)'),
(799753, 0, 0, 32, 777475, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless within 5 yd of end point 10 (an evade informs too) (trt B307)'),
(799753, 0, 1, 65, 777500, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777454, 'one more saved (while the escort runs) (trt B307)'),
(799753, 0, 2, 39, 777505, 0, 0, 0, 50005, 0, 9, 22, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Kindal counts them (her script asks for six) (trt B307)'),
(799753, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone at once (trt B307)'),
(799723, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 1, 0, 0, 0, -4529.44, 825.49, 60.51, 0, 0, 'runs to point 2 again (point 1, pathfinding) (trt B307)'),
(799724, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4563.52, 877.13, 61.07, 0, 0, 'runs to point 3 again (point 2, pathfinding) (trt B307)'),
(799725, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 1, 0, 0, 0, -4529.44, 825.49, 60.51, 0, 0, 'runs to point 2 again (point 1, pathfinding) (trt B307)'),
(799726, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4578.42, 891.02, 65.79, 0, 0, 'runs to point 4 again (point 2, pathfinding) (trt B307)'),
(799727, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 1, 0, 0, 0, -4529.44, 825.49, 60.51, 0, 0, 'runs to point 2 again (point 1, pathfinding) (trt B307)'),
(799728, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4592.71, 890.61, 69.11, 0, 0, 'runs to point 5 again (point 2, pathfinding) (trt B307)'),
(799729, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 1, 0, 0, 0, -4531.78, 807.5, 59.92, 0, 0, 'runs to point 0 again (point 1, pathfinding) (trt B307)'),
(799730, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4582.46, 751.2, 49.65, 0, 0, 'runs to point 6 again (point 2, pathfinding) (trt B307)'),
(799731, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 1, 0, 0, 0, -4531.78, 807.5, 59.92, 0, 0, 'runs to point 0 again (point 1, pathfinding) (trt B307)'),
(799732, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4572.83, 741.11, 45.69, 0, 0, 'runs to point 7 again (point 2, pathfinding) (trt B307)'),
(799733, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 1, 0, 0, 0, -4531.78, 807.5, 59.92, 0, 0, 'runs to point 0 again (point 1, pathfinding) (trt B307)'),
(799734, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4557.85, 730.01, 45.57, 0, 0, 'runs to point 8 again (point 2, pathfinding) (trt B307)'),
(799735, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 1, 0, 0, 0, -4513.14, 765.45, 60.72, 0, 0, 'runs to point 1 again (point 1, pathfinding) (trt B307)'),
(799736, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4582.46, 751.2, 49.65, 0, 0, 'runs to point 6 again (point 2, pathfinding) (trt B307)'),
(799737, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 1, 0, 0, 0, -4513.14, 765.45, 60.72, 0, 0, 'runs to point 1 again (point 1, pathfinding) (trt B307)'),
(799738, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4572.83, 741.11, 45.69, 0, 0, 'runs to point 7 again (point 2, pathfinding) (trt B307)'),
(799739, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 1, 0, 0, 0, -4513.14, 765.45, 60.72, 0, 0, 'runs to point 1 again (point 1, pathfinding) (trt B307)'),
(799740, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4557.85, 730.01, 45.57, 0, 0, 'runs to point 8 again (point 2, pathfinding) (trt B307)'),
(799741, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 1, 0, 0, 0, -4513.14, 765.45, 60.72, 0, 0, 'runs to point 1 again (point 1, pathfinding) (trt B307)'),
(799742, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4529.02, 706.96, 60.7, 0, 0, 'runs to point 9 again (point 2, pathfinding) (trt B307)'),
(799743, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 1, 0, 0, 0, -4513.14, 765.45, 60.72, 0, 0, 'runs to point 1 again (point 1, pathfinding) (trt B307)'),
(799744, 0, 0, 3, 0, 0, 1, 3, 0, 0, 0, 0, 2, 0, 0, 0, -4515.88, 696.6, 64.38, 0, 0, 'runs to point 10 again (point 2, pathfinding) (trt B307)'),
(799745, 0, 0, 15, 11981, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 469196, 'Mana Burn (11981) on the victim, if it uses mana (fe:834, D21) (trt FE1)'),
(799746, 0, 0, 65, 777500, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777454, 'one more dead (while the escort runs) (trt B307)'),
(799746, 0, 1, 39, 777506, 0, 0, 0, 50005, 0, 9, 22, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Kindal counts them (her script asks for six) (trt B307)'),
(799746, 0, 2, 18, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone 10 s later (trt B307)'),
(795611, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4122, 4123, 4124, 4125, 0, 0, 0, 0, 0, 'Kindal - one of 4122-4125 to the one the fight starts with: the aggro invoker, the C++ EnterCombat pVictim (trt B307, FE1)'),
(795612, 0, 0, 100, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'respawn in 10 s (trt B307)'),
(795613, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 117, 'in combat: the action stops, asked again next update; else phase 0 (trt FE1)'),
(795613, 0, 1, 18, 0, 30, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone; back at her respawn (trt FE1)');

DELETE FROM `generic_scripts` WHERE `id` IN (777420, 777421, 777422, 777423, 777424, 777425, 777426, 777481, 777482, 777484, 777485, 777486, 777487, 777488, 777489, 777490, 777491, 777492, 777493, 777494, 777495, 777496, 777497, 777498, 777499, 777500, 777501, 777502, 777503, 777504, 777505, 777506, 777507, 777508);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(777425, 0, 0, 63, 777401, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a group member joins the escort (trt B305)'),
(777421, 0, 0, 3, 2, 0, 1, 3, 0, 0, 0, 20, 1, 0, 0, 0, 26.9, 0, 0, 0, 0, 'walks to a point 26.9 yd away at a random angle (point 1, pathfinding) (trt B305)'),
(777422, 0, 0, 3, 2, 0, 1, 3, 0, 0, 0, 20, 1, 0, 0, 0, 30.6, 0, 0, 0, 0, 'walks to a point 30.6 yd away at a random angle (point 1, pathfinding) (trt B305)'),
(777423, 0, 0, 3, 2, 0, 1, 3, 0, 0, 0, 20, 1, 0, 0, 0, 34.4, 0, 0, 0, 0, 'walks to a point 34.4 yd away at a random angle (point 1, pathfinding) (trt B305)'),
(777424, 0, 0, 3, 2, 0, 1, 3, 0, 0, 0, 20, 1, 0, 0, 0, 38.1, 0, 0, 0, 0, 'walks to a point 38.1 yd away at a random angle (point 1, pathfinding) (trt B305)'),
(777420, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 777448, 0, 0, 0, 0, 0, 0, 0, 0, 'Shay - "Oh, here you are, Rockbiter!..." (trt B305)'),
(777420, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 18, 777449, 0, 0, 0, 0, 0, 0, 0, 0, 'Rockbiter - "I''m so glad yer back Shay..." -- said by Rockbiter (trt B305)'),
(777420, 0, 2, 7, 2845, 0, 2, 0, 777401, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wandering Shay - credit for the group at reward distance of her (trt B305)'),
(777420, 0, 3, 62, 777401, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort ends in success (trt B305)'),
(777420, 0, 4, 44, 3, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 3: no other rule runs (trt B305)'),
(777420, 0, 5, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stops following (trt B305)'),
(777420, 0, 6, 3, 2, 0, 1, 3, 0, 0, 0, 16, 0, 0, 0, 0, 5.5, 0, 0, -1.0, 0, 'walks to his contact point (point 0) (trt B305)'),
(777420, 0, 7, 18, 30000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone 30 s later (trt B305)'),
(777426, 0, 0, 70, 2845, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 738, 'Wandering Shay - failed for the group if she died (trt B305)'),
(777426, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'her npc flags back (a respawn restores them anyway) (trt B305)'),
(777426, 0, 2, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'disappears if alive (DisappearAndDie; back at her respawn) (trt B305)'),
(777481, 0, 0, 39, 777482, 0, 0, 0, 0, 0, 0, 16, 34, 0, 0, 0, 0, 0, 0, 0, 0, 'one in three, of the one in two (trt B307)'),
(777482, 0, 0, 76, 176589, 9999999, 4, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, -5.0, -0.5, 0, 0, 'Black Lotus 176589 at the boss, 5 yd back and 0.5 down, never respawning (trt B307)'),
(777507, 0, 0, 63, 777500, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a group member joins the escort (trt B307)'),
(777508, 0, 0, 70, 2969, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 738, 'Freedom for All Creatures - failed for the group if she died (fol:119-145, D19) (trt FE1)'),
(777508, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 5285, 0, 0, 0, 0, 0, 0, 0, 1000, 'Kindal - "Oh, no! We''ve run out of time." (5285), if she is alive (trt B307)'),
(777508, 0, 2, 18, 0, 30, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'disappears if alive (DisappearAndDie), back at her respawn (trt B307)'),
(777484, 0, 0, 39, 777485, 777486, 777487, 777488, 0, 0, 0, 16, 25, 25, 25, 25, 0, 0, 0, 0, 0, 'after 0 / 1 / 2 / 3 s, a quarter each (the C++: a random 0-3 s) (trt B307)'),
(777485, 0, 0, 22, 10, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 10 after 0 s, back at its respawn (trt B307)'),
(777485, 0, 1, 25, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'runs (trt B307)'),
(777485, 0, 2, 39, 777489, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'one of the eleven runs (trt B307)'),
(777486, 1, 0, 22, 10, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 10 after 1 s, back at its respawn (trt B307)'),
(777486, 1, 1, 25, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'runs (trt B307)'),
(777486, 1, 2, 39, 777489, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'one of the eleven runs (trt B307)'),
(777487, 2, 0, 22, 10, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 10 after 2 s, back at its respawn (trt B307)'),
(777487, 2, 1, 25, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'runs (trt B307)'),
(777487, 2, 2, 39, 777489, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'one of the eleven runs (trt B307)'),
(777488, 3, 0, 22, 10, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 10 after 3 s, back at its respawn (trt B307)'),
(777488, 3, 1, 25, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'runs (trt B307)'),
(777488, 3, 2, 39, 777489, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'one of the eleven runs (trt B307)'),
(777489, 0, 0, 39, 777490, 777491, 777492, 0, 0, 0, 0, 16, 27, 27, 46, 0, 0, 0, 0, 0, 0, 'a start point: 27 / 27 / 46 %, the pairs'' 3 / 3 / 5 of 11 (trt B307)'),
(777490, 0, 0, 39, 777496, 777497, 777498, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'an end point: 33 / 33 / 34 % (trt B307)'),
(777491, 0, 0, 39, 777493, 777494, 777495, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'an end point: 33 / 33 / 34 % (trt B307)'),
(777492, 0, 0, 39, 777499, 777500, 777501, 777504, 0, 0, 0, 16, 20, 20, 20, 40, 0, 0, 0, 0, 0, 'an end point: three at 20 %, 40 % for the last two (trt B307)'),
(777504, 0, 0, 39, 777502, 777503, 0, 0, 0, 0, 0, 16, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'one of the last two ends (trt B307)'),
(777493, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 1: on the way to start point 2 of the run to end point 3 (trt B307)'),
(777493, 0, 1, 3, 0, 0, 1, 3, 0, 0, 0, 16, 1, 0, 0, 0, -4529.44, 825.49, 60.51, 0, 0, 'runs to start point 2 (point 1, pathfinding) (trt B307)'),
(777494, 0, 0, 44, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 2: on the way to start point 2 of the run to end point 4 (trt B307)'),
(777494, 0, 1, 3, 0, 0, 1, 3, 0, 0, 0, 16, 1, 0, 0, 0, -4529.44, 825.49, 60.51, 0, 0, 'runs to start point 2 (point 1, pathfinding) (trt B307)'),
(777495, 0, 0, 44, 3, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 3: on the way to start point 2 of the run to end point 5 (trt B307)'),
(777495, 0, 1, 3, 0, 0, 1, 3, 0, 0, 0, 16, 1, 0, 0, 0, -4529.44, 825.49, 60.51, 0, 0, 'runs to start point 2 (point 1, pathfinding) (trt B307)'),
(777496, 0, 0, 44, 4, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 4: on the way to start point 0 of the run to end point 6 (trt B307)'),
(777496, 0, 1, 3, 0, 0, 1, 3, 0, 0, 0, 16, 1, 0, 0, 0, -4531.78, 807.5, 59.92, 0, 0, 'runs to start point 0 (point 1, pathfinding) (trt B307)'),
(777497, 0, 0, 44, 5, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 5: on the way to start point 0 of the run to end point 7 (trt B307)'),
(777497, 0, 1, 3, 0, 0, 1, 3, 0, 0, 0, 16, 1, 0, 0, 0, -4531.78, 807.5, 59.92, 0, 0, 'runs to start point 0 (point 1, pathfinding) (trt B307)'),
(777498, 0, 0, 44, 6, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 6: on the way to start point 0 of the run to end point 8 (trt B307)'),
(777498, 0, 1, 3, 0, 0, 1, 3, 0, 0, 0, 16, 1, 0, 0, 0, -4531.78, 807.5, 59.92, 0, 0, 'runs to start point 0 (point 1, pathfinding) (trt B307)'),
(777499, 0, 0, 44, 7, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 7: on the way to start point 1 of the run to end point 6 (trt B307)'),
(777499, 0, 1, 3, 0, 0, 1, 3, 0, 0, 0, 16, 1, 0, 0, 0, -4513.14, 765.45, 60.72, 0, 0, 'runs to start point 1 (point 1, pathfinding) (trt B307)'),
(777500, 0, 0, 44, 8, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 8: on the way to start point 1 of the run to end point 7 (trt B307)'),
(777500, 0, 1, 3, 0, 0, 1, 3, 0, 0, 0, 16, 1, 0, 0, 0, -4513.14, 765.45, 60.72, 0, 0, 'runs to start point 1 (point 1, pathfinding) (trt B307)'),
(777501, 0, 0, 44, 9, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 9: on the way to start point 1 of the run to end point 8 (trt B307)'),
(777501, 0, 1, 3, 0, 0, 1, 3, 0, 0, 0, 16, 1, 0, 0, 0, -4513.14, 765.45, 60.72, 0, 0, 'runs to start point 1 (point 1, pathfinding) (trt B307)'),
(777502, 0, 0, 44, 10, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 10: on the way to start point 1 of the run to end point 9 (trt B307)'),
(777502, 0, 1, 3, 0, 0, 1, 3, 0, 0, 0, 16, 1, 0, 0, 0, -4513.14, 765.45, 60.72, 0, 0, 'runs to start point 1 (point 1, pathfinding) (trt B307)'),
(777503, 0, 0, 44, 11, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 11: on the way to start point 1 of the run to end point 10 (trt B307)'),
(777503, 0, 1, 3, 0, 0, 1, 3, 0, 0, 0, 16, 1, 0, 0, 0, -4513.14, 765.45, 60.72, 0, 0, 'runs to start point 1 (point 1, pathfinding) (trt B307)'),
(777505, 0, 0, 32, 777455, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over until six (success) (trt B307)'),
(777505, 0, 1, 32, 777457, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort has ended (trt B307)'),
(777505, 0, 2, 65, 777500, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort ends (trt B307)'),
(777505, 0, 3, 0, 0, 0, 0, 0, 777500, 0, 21, 16, 4080, 0, 0, 0, 0, 0, 0, 0, 777458, 'Kindal - 4080, to the leader if his quest is incomplete (trt B307)'),
(777505, 0, 4, 7, 2969, 0, 2, 0, 777500, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 777458, 'Freedom for All Creatures - credit for the group, if the leader''s is incomplete (trt B307)'),
(777505, 0, 5, 62, 777500, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort ends in success (no failure script) (trt B307)'),
(777505, 0, 6, 18, 0, 10, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone; back in 10 s (trt B307)'),
(777506, 0, 0, 32, 777456, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over until six (sprites lost) (trt B307)'),
(777506, 0, 1, 32, 777457, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort has ended (trt B307)'),
(777506, 0, 2, 65, 777500, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort ends (trt B307)'),
(777506, 0, 3, 0, 0, 0, 0, 0, 777500, 0, 21, 16, 4081, 0, 0, 0, 0, 0, 0, 0, 777458, 'Kindal - 4081, to the leader if his quest is incomplete (trt B307)'),
(777506, 0, 4, 70, 2969, 0, 0, 0, 777500, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 777458, 'Freedom for All Creatures - failed (for the group), if the leader''s is incomplete (trt B307)'),
(777506, 0, 5, 62, 777500, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort ends in success (no failure script) (trt B307)'),
(777506, 0, 6, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 1: she leaves once out of combat (rule 795613; fol:209-219, D23) (trt FE1)'),
(777506, 0, 7, 115, 795613, 0, 0, 300, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'rule 795613 in 0-300 ms (the follower''s 300 ms check) (trt FE1)');

DELETE FROM `gameobject_scripts` WHERE `id` IN (50029);
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(50029, 0, 0, 32, 777454, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless the escort runs (trt B307)'),
(50029, 0, 1, 32, 777464, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the sprites are out already (trt B307)'),
(50029, 0, 2, 65, 777500, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'released (trt B307)'),
(50029, 0, 3, 68, 777484, 2, 7997, 40, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'every Captured Sprite Darter within 40 yd of the door runs (trt B307)');

DELETE FROM `gossip_scripts` WHERE `id` IN (777480);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(777480, 0, 0, 83, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Screecher Spirits - TalkedToCreature (source the spirit, target the player) (trt B307)'),
(777480, 0, 1, 4, 46, 33554432, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the spirit is talked to once: not selectable (trt B307)');

DELETE FROM `quest_start_scripts` WHERE `id` IN (2845, 2969);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(2845, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if her C++ runs (trt B305)'),
(2845, 0, 1, 32, 777428, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if she follows already (trt B305)'),
(2845, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777439, 0, 0, 0, 0, 0, 0, 0, 0, 'Shay - "Don''t forget to get my bell..." to the player (trt B305)'),
(2845, 0, 3, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no longer immune to NPCs (the template has it; a respawn puts it back) (trt B305)'),
(2845, 0, 4, 22, 113, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 113 (escort, neutral, passive), back at her respawn (trt B305)'),
(2845, 0, 5, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no npc flags while she follows (trt B305)'),
(2845, 0, 6, 61, 777401, 910, 0, 0, 0, 0, 0, 0, 0, 0, 777436, 777426, 0, 0, 0, 0, 0, 'the escort: 910 s, fails with her or her group (trt B305)'),
(2845, 0, 7, 90, 777425, 0, 0, 0, 0, 0, 0, 1, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and the group joined to the escort (trt B305)'),
(2845, 0, 8, 20, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5.0, 0, 0, 1.5707964, 0, 'follows the starter at 5 yd (trt B305)'),
(2845, 0, 9, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 1: following (the wander timer runs only here) (trt B305)'),
(2969, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if her C++ runs (trt B307)'),
(2969, 0, 1, 32, 777454, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if she follows already (trt B307)'),
(2969, 0, 2, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stands (trt B307)'),
(2969, 0, 3, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faces the player (trt B307)'),
(2969, 0, 4, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no longer immune to NPCs (the template has it; a respawn puts it back) (trt B307)'),
(2969, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4079, 0, 0, 0, 0, 0, 0, 0, 0, 'Kindal - "Thank you! ..." (4079) (trt B307)'),
(2969, 0, 6, 22, 231, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 231, back at her respawn (trt B307)'),
(2969, 0, 7, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no npc flags while she follows (StartFollow) (trt B307)'),
(2969, 0, 8, 61, 777500, 370, 0, 0, 0, 0, 0, 0, 0, 0, 777463, 777508, 0, 0, 0, 0, 0, 'the escort: fails with her or her group, or after 370 s (trt B307)'),
(2969, 0, 9, 90, 777507, 0, 0, 0, 0, 0, 0, 1, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and the group joined to the escort (trt B307)'),
(2969, 0, 10, 80, 1, 0, 0, 0, 50029, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the cage door shut (BeginEvent) (trt B307)'),
(2969, 3, 0, 20, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2.0, 0, 0, 1.5707964, 0, 'follows the starter at 2 yd, 3 s on (the C++ paused the follow for 3 s) (trt B307)');

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1802 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1802, 0, 0, 'Buy somethin'', will ya?', 4720, 1, 1, 1801, 0, 0, 0, 0, '', 0, 777451);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1801 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1801, 0, 1, 'I want to browse your goods.', 3370, 3, 4, 0, 0, 0, 0, 0, '', 0, 0);

UPDATE `quest_template` SET `StartScript` = 2845 WHERE `entry` = 2845;
UPDATE `gossip_menu` SET `script_id` = 777480 WHERE `entry` = 1405 AND `text_id` = 2039;
UPDATE `quest_template` SET `StartScript` = 2969 WHERE `entry` = 2969;
