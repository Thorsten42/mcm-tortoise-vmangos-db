-- target: world
-- migration: 20261223144224_world
-- generated: 2026-12-23T13:42:24Z
-- files: t1181_20261211120000_alah_thalas_sentinel_at_windrunner_pier_stands_o.sql, t1181_20261211140000_moon_priestess_amara_s_patrol_no_longer_crosses_.sql, t1181_20261211150000_quests_that_cost_reputation_take_it_again.sql, t1181_20261211160000_loot_rare_world_drops_no_longer_fall_from_every_.sql, t1181_20261211170000_trainers_professions_mail_and_plate_mail_ask_for.sql, t1181_20261211180000_armor_of_wrath_the_three_set_bonuses_work.sql, t1181_20261212230700_recurring_events_run_through_2037.sql, t1181_20261212230800_seven_creatures_no_longer_stand_inside_models.sql, t1181_20261212230900_69_spawns_the_1_18_1_world_lost_come_back.sql, t1181_20261213150848_loot_groups_that_tortoisewow_s_loot_rebuild_over.sql, t1181_20261213150849_teleport_alah_thalas_and_its_portal_arrive_in_al.sql, t1181_20261213150850_fishing_in_balor_northwind_the_grim_reaches_giln.sql, t1181_20261214105502_onu_is_meditating_one_quest_at_a_time.sql, t1181_20261214125411_tortoisewow_kalimdor_s_clock_runs_twelve_hours_a.sql, t1181_20261216140552_fishing_levels_for_tel_abim_and_five_more_zones_.sql, t1181_20261216141831_fishing_levels_for_tel_abim_and_five_more_zones_.sql, t1181_20261218110000_stable_masters_in_northwind_the_grim_reaches_and.sql, t1181_20261219200000_loot_rare_world_drops_no_longer_fall_from_every_.sql, t1181_20261219200100_loch_modan_91_spawns_tortoisewow_s_grim_reaches_.sql, t1181_20261219200200_zalsu_the_wanderer_the_withered_cross_and_moonfe.sql, t1181_20261219200300_no_mercy_for_the_wicked_the_shadowforge_cage_hol.sql, t1181_20261219200400_nine_trainers_who_taught_nothing_teach_again.sql, t1181_20261222012000_stormwind_gate_patrol_the_guard_no_longer_cuts_t.sql, t1181_20261222111900_stormwind_s_gate_the_quest_s_signal_flare_is_not.sql, t1181_20261222120544_twelve_creatures_on_the_moonwhisper_coast_no_lon.sql, t1181_20261223124600_stockade_jailbreak_seven_rioters_who_leave_again.sql, t1181_20261223124700_enticing_negolash_the_feast_lies_on_the_lifeboat.sql, t1181_zz_spell_affect_masks.sql, t1181_zz_transport_177233_period.sql
-- ==============================================
-- FILE: t1181_20261211120000_alah_thalas_sentinel_at_windrunner_pier_stands_o.sql
-- ==============================================
-- Alah'Thalas Sentinel at Windrunner Pier stands on the deck
-- Thorsten42/vmangos (tortoise-1181), migration 20261211120000_world.
-- The Alah'Thalas Sentinel at Windrunner Pier (guid 2581365) stands on the
-- deck: Turtle's data seats it at z 10.31, 5.8 yards above the pier, whose
-- deck is at z 4.48 there. The other six Sentinels along the pier stand at
-- z 3.7 to 4.8.
UPDATE `creature` SET `position_z`=4.48 WHERE `guid`=2581365 AND `id`=61771 AND `position_z` > 10;

-- ==============================================
-- FILE: t1181_20261211140000_moon_priestess_amara_s_patrol_no_longer_crosses_.sql
-- ==============================================
-- Moon Priestess Amara's patrol no longer crosses the Dolanaar inn's furniture
-- Thorsten42/vmangos (tortoise-1181), migration 20261211140000_world.
-- Moon Priestess Amara (guid 46394) and her two huntresses in Dolanaar:
-- VMaNGOS's 34 waypoints lead the patrol through the inn and across
-- its furniture. The new route is a walk recorded in game: leave the road,
-- circle the inn, cross its center aisle, and wait outside the eastern
-- entrance, then the same way back.
-- The two short crossings at the eastern exit are straight segments, because
-- pathfinding sends a waypoint move around the building's wall there.
-- (`creature_movement`.`straight_path` is part of this world's base already.)

-- Match the patrol's tested spawn and its two escort positions.
UPDATE `creature`
SET `position_x`=9875.29, `position_y`=1083.34, `position_z`=1308.01,
    `orientation`=1.13493, `wander_distance`=0, `movement_type`=2
WHERE `guid`=46394 AND `id`=2151;
UPDATE `creature`
SET `position_x`=9876.32, `position_y`=1080.52, `position_z`=1308.01,
    `orientation`=1.13493, `wander_distance`=0, `movement_type`=0
WHERE `guid`=46414 AND `id`=10604;
UPDATE `creature`
SET `position_x`=9872.47, `position_y`=1082.31, `position_z`=1308.01,
    `orientation`=1.13493, `wander_distance`=0, `movement_type`=0
WHERE `guid`=46416 AND `id`=10606;

-- Leave room for both mounted escorts beside the inn counter.
UPDATE `creature_groups`
SET `dist`=2
WHERE `leader_guid`=46394 AND `member_guid` IN (46414, 46416);

DELETE FROM `creature_movement` WHERE `id` = 46394;
REPLACE INTO `creature_movement`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`)
VALUES
(46394, 1, 9875.29000, 1083.34000, 1308.01000, 100, 0, 0, 0, 0),
(46394, 2, 9882.02000, 1097.79000, 1307.99000, 100, 0, 0, 0, 0),
(46394, 3, 9883.15000, 1111.71000, 1307.96000, 100, 0, 0, 0, 0),
(46394, 4, 9890.00000, 1120.49000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 5, 9907.28000, 1132.35000, 1307.90000, 100, 0, 0, 0, 0),
(46394, 6, 9914.82000, 1147.38000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 7, 9918.20000, 1163.74000, 1307.88000, 100, 0, 0, 0, 0),
(46394, 8, 9916.63000, 1182.79000, 1308.02000, 100, 0, 0, 0, 0),
(46394, 9, 9911.21000, 1195.08000, 1308.58000, 100, 0, 0, 0, 0),
(46394, 10, 9909.48000, 1204.53000, 1308.46000, 100, 0, 0, 0, 0),
(46394, 11, 9911.23000, 1216.30000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 12, 9922.35000, 1235.10000, 1307.82000, 100, 0, 0, 0, 0),
(46394, 13, 9930.69000, 1241.98000, 1307.91000, 100, 0, 0, 0, 0),
(46394, 14, 9939.68000, 1245.05000, 1307.84000, 100, 0, 0, 0, 0),
(46394, 15, 9950.57000, 1245.90000, 1307.82000, 100, 0, 0, 0, 0),
(46394, 16, 9974.05000, 1243.70000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 17, 9986.35000, 1244.66000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 18, 9996.67000, 1249.89000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 19, 10004.90000, 1258.47000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 20, 10019.90000, 1280.59000, 1307.57000, 100, 60000, 0, 0, 0),
(46394, 21, 10004.90000, 1258.47000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 22, 9996.67000, 1249.89000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 23, 9986.35000, 1244.66000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 24, 9974.05000, 1243.70000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 25, 9950.57000, 1245.90000, 1307.82000, 100, 0, 0, 0, 0),
(46394, 26, 9939.68000, 1245.05000, 1307.84000, 100, 0, 0, 0, 0),
(46394, 27, 9930.69000, 1241.98000, 1307.91000, 100, 0, 0, 0, 0),
(46394, 28, 9922.35000, 1235.10000, 1307.82000, 100, 0, 0, 0, 0),
(46394, 29, 9911.23000, 1216.30000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 30, 9909.48000, 1204.53000, 1308.46000, 100, 0, 0, 0, 0),
(46394, 31, 9911.21000, 1195.08000, 1308.58000, 100, 0, 0, 0, 0),
(46394, 32, 9916.63000, 1182.79000, 1308.02000, 100, 0, 0, 0, 0),
(46394, 33, 9918.20000, 1163.74000, 1307.88000, 100, 0, 0, 0, 0),
(46394, 34, 9914.82000, 1147.38000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 35, 9907.28000, 1132.35000, 1307.90000, 100, 0, 0, 0, 0),
(46394, 36, 9890.00000, 1120.49000, 1307.86000, 100, 0, 0, 0, 0),
(46394, 37, 9883.15000, 1111.71000, 1307.96000, 100, 0, 0, 0, 0),
(46394, 38, 9882.02000, 1097.79000, 1307.99000, 100, 0, 0, 0, 0),
(46394, 39, 9875.29000, 1083.34000, 1308.01000, 100, 0, 0, 0, 0),
(46394, 40, 9858.52000, 1069.36000, 1307.46000, 100, 0, 0, 0, 0),
(46394, 41, 9848.04000, 1041.22000, 1304.85000, 100, 0, 0, 0, 0),
(46394, 42, 9836.68000, 1032.06000, 1307.17000, 100, 0, 0, 0, 0),
(46394, 43, 9827.72000, 1022.53000, 1307.53000, 100, 0, 0, 0, 0),
(46394, 44, 9814.21000, 1020.03000, 1303.42000, 100, 0, 0, 0, 0),
(46394, 45, 9802.87000, 1018.14000, 1302.83000, 100, 0, 0, 0, 0),
(46394, 46, 9796.57000, 1012.11000, 1300.84000, 100, 0, 0, 0, 0),
(46394, 47, 9789.10000, 999.77700, 1298.06000, 100, 0, 0, 0, 0),
(46394, 48, 9779.61000, 991.84200, 1297.26000, 100, 0, 0, 0, 0),
(46394, 49, 9770.00000, 984.25200, 1296.64000, 100, 0, 0, 0, 0),
(46394, 50, 9763.74000, 979.28500, 1295.02000, 100, 0, 0, 0, 0),
(46394, 51, 9753.79000, 967.70700, 1292.98000, 100, 0, 0, 0, 0),
(46394, 52, 9750.94000, 963.50000, 1293.31000, 100, 0, 0, 0, 0),
(46394, 53, 9745.46000, 948.14500, 1292.94000, 100, 0, 0, 0, 0),
(46394, 54, 9745.40000, 940.29200, 1294.16000, 100, 0, 0, 0, 0),
(46394, 55, 9747.98000, 932.05200, 1295.37000, 100, 0, 0, 0, 0),
(46394, 56, 9756.21000, 923.18200, 1296.66000, 100, 0, 0, 0, 0),
(46394, 57, 9762.55000, 923.28500, 1298.16000, 100, 0, 0, 0, 0),
(46394, 58, 9765.86000, 926.37600, 1299.40000, 100, 0, 0, 0, 0),
(46394, 59, 9767.63000, 938.56900, 1304.18000, 100, 0, 0, 0, 0),
(46394, 60, 9772.41000, 944.68900, 1306.37000, 100, 0, 0, 0, 0),
(46394, 61, 9788.28000, 950.10300, 1308.80000, 100, 0, 0, 0, 0),
(46394, 62, 9804.33000, 953.76700, 1308.79000, 100, 0, 0, 0, 0),
(46394, 63, 9811.54000, 955.79700, 1308.79000, 100, 0, 0, 0, 0),
(46394, 64, 9825.58000, 961.59000, 1308.79000, 100, 0, 0, 0, 0),
(46394, 65, 9837.21000, 965.45700, 1308.47000, 100, 0, 0, 0, 0),
(46394, 66, 9846.40000, 968.54200, 1306.56000, 100, 0, 0, 0, 0),
(46394, 67, 9849.45000, 971.21200, 1305.93000, 100, 0, 0, 0, 0),
(46394, 68, 9849.65000, 974.36100, 1305.53000, 100, 0, 0, 0, 0),
(46394, 69, 9848.98000, 978.07700, 1305.26000, 100, 0, 0, 0, 1),
(46394, 70, 9848.38000, 984.46300, 1305.21000, 100, 120000, 0, 0, 0),
(46394, 71, 9848.98000, 978.07700, 1305.26000, 100, 0, 0, 0, 0),
(46394, 72, 9849.65000, 974.36100, 1305.53000, 100, 0, 0, 0, 1),
(46394, 73, 9849.45000, 971.21200, 1305.93000, 100, 0, 0, 0, 0),
(46394, 74, 9846.40000, 968.54200, 1306.56000, 100, 0, 0, 0, 0),
(46394, 75, 9837.21000, 965.45700, 1308.47000, 100, 0, 0, 0, 0),
(46394, 76, 9825.58000, 961.59000, 1308.79000, 100, 0, 0, 0, 0),
(46394, 77, 9811.54000, 955.79700, 1308.79000, 100, 0, 0, 0, 0),
(46394, 78, 9804.33000, 953.76700, 1308.79000, 100, 0, 0, 0, 0),
(46394, 79, 9788.28000, 950.10300, 1308.80000, 100, 0, 0, 0, 0),
(46394, 80, 9772.41000, 944.68900, 1306.37000, 100, 0, 0, 0, 0),
(46394, 81, 9767.63000, 938.56900, 1304.18000, 100, 0, 0, 0, 0),
(46394, 82, 9765.86000, 926.37600, 1299.40000, 100, 0, 0, 0, 0),
(46394, 83, 9762.55000, 923.28500, 1298.16000, 100, 0, 0, 0, 0),
(46394, 84, 9756.21000, 923.18200, 1296.66000, 100, 0, 0, 0, 0),
(46394, 85, 9747.98000, 932.05200, 1295.37000, 100, 0, 0, 0, 0),
(46394, 86, 9745.40000, 940.29200, 1294.16000, 100, 0, 0, 0, 0),
(46394, 87, 9745.46000, 948.14500, 1292.94000, 100, 0, 0, 0, 0),
(46394, 88, 9750.94000, 963.50000, 1293.31000, 100, 0, 0, 0, 0),
(46394, 89, 9753.79000, 967.70700, 1292.98000, 100, 0, 0, 0, 0),
(46394, 90, 9763.74000, 979.28500, 1295.02000, 100, 0, 0, 0, 0),
(46394, 91, 9770.00000, 984.25200, 1296.64000, 100, 0, 0, 0, 0),
(46394, 92, 9779.61000, 991.84200, 1297.26000, 100, 0, 0, 0, 0),
(46394, 93, 9789.10000, 999.77700, 1298.06000, 100, 0, 0, 0, 0),
(46394, 94, 9796.57000, 1012.11000, 1300.84000, 100, 0, 0, 0, 0),
(46394, 95, 9802.87000, 1018.14000, 1302.83000, 100, 0, 0, 0, 0),
(46394, 96, 9814.21000, 1020.03000, 1303.42000, 100, 0, 0, 0, 0),
(46394, 97, 9827.72000, 1022.53000, 1307.53000, 100, 0, 0, 0, 0),
(46394, 98, 9836.68000, 1032.06000, 1307.17000, 100, 0, 0, 0, 0),
(46394, 99, 9848.04000, 1041.22000, 1304.85000, 100, 0, 0, 0, 0),
(46394, 100, 9858.52000, 1069.36000, 1307.46000, 100, 0, 0, 0, 0);

-- ==============================================
-- FILE: t1181_20261211150000_quests_that_cost_reputation_take_it_again.sql
-- ==============================================
-- Quests that cost reputation take it again
-- Thorsten42/vmangos (tortoise-1181), migration 20261211150000_world.
-- Quests that cost reputation with a faction: TortoiseWoW's quest rebuild
-- (20260507165648_world.sql) wrote every reputation reward as a positive
-- number, so The Bloodsail Buccaneers gave 500 Bloodsail reputation and
-- Protecting the Weak 2000 with the Magram centaurs, instead of taking it.
-- The quests and slots below have the same faction and the same amount with
-- a minus sign in TortoiseWoW's base data.
-- TortoiseWoW issue #530; cause found by Michael Serajnik.
UPDATE `quest_template` SET `RewRepValue1` = -`RewRepValue1`
WHERE `RewRepValue1` > 0 AND `entry` IN (
    1367, 1368, 1382, 9266, 9267, 9268, 40184, 40259);
UPDATE `quest_template` SET `RewRepValue2` = -`RewRepValue2`
WHERE `RewRepValue2` > 0 AND `entry` IN (
    189, 201, 209, 210, 213, 348, 351, 485, 575, 576, 577, 578, 580, 587, 595, 597, 599, 600,
    601, 603, 604, 605, 606, 607, 608, 609, 610, 611, 613, 614, 617, 618, 621, 623, 627, 628,
    648, 662, 663, 664, 665, 666, 667, 668, 669, 670, 703, 705, 836, 1182, 1385, 2418, 2766,
    2767, 3601, 3721, 4981, 5534, 8249, 8551, 8552, 8554, 9272, 40198, 40222, 40223, 40224,
    40225, 40226, 40330, 40333, 40609, 40610, 40611, 40612, 40613, 40614, 40615, 40616, 40620,
    40621, 40622, 40623, 40624, 40625, 40626, 40627, 40628, 40629, 40633);
UPDATE `quest_template` SET `RewRepValue3` = -`RewRepValue3`
WHERE `RewRepValue3` > 0 AND `entry` IN (
    1180);

-- ==============================================
-- FILE: t1181_20261211160000_loot_rare_world_drops_no_longer_fall_from_every_.sql
-- ==============================================
-- Loot: rare world drops no longer fall from every kill
-- Thorsten42/vmangos (tortoise-1181), migration 20261211160000_world.
-- Rare items that drop from every kill: where TortoiseWoW's world rolls a
-- group of world drops through a reference with a small chance (0.01% for
-- the ten level 50 rares on a Stormpike Owl), TortoiseWoW's loot rebuild
-- (20260511053220_world.sql) put the items on the creature at their share
-- inside the group (10% each, 100% together) and lost the chance of the
-- roll itself. Each group below gets the chance of TortoiseWoW's base data
-- back, spread over its items: Spiked Stegodon, Scalding Broodling,
-- Plaguehound Runt, Stormpike Owl, Anubisath Warbringer, Alzzin's class
-- books, the world drops of Nefarian and the four Dragons of Nightmare, and
-- the one-of-two epics of Sanv Tas'dal, Kruul and the chess King.
-- TortoiseWoW issue #484; cause found by Michael Serajnik.
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.0025 WHERE `entry` = 6503 AND `groupid` = 6 AND `mincountOrRef` > 0; -- Spiked Stegodon: 10 items, 0.025% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.001 WHERE `entry` = 7048 AND `groupid` = 8 AND `mincountOrRef` > 0; -- Scalding Broodling: 10 items, 0.01% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.001 WHERE `entry` = 8596 AND `groupid` = 11 AND `mincountOrRef` > 0; -- Plaguehound Runt: 10 items, 0.01% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.2 WHERE `entry` = 11492 AND `groupid` = 6 AND `mincountOrRef` > 0; -- Alzzin the Wildshaper: 10 items, 2% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.000657895 WHERE `entry` = 11583 AND `groupid` = 7 AND `mincountOrRef` > 0; -- Nefarian: 76 items, 0.05% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.001 WHERE `entry` = 14283 AND `groupid` = 10 AND `mincountOrRef` > 0; -- Stormpike Owl: 10 items, 0.01% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.0025 WHERE `entry` = 15751 AND `groupid` = 7 AND `mincountOrRef` > 0; -- Anubisath Warbringer: 10 items, 0.025% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 12.5 WHERE `entry` = 59981 AND `groupid` = 5 AND `mincountOrRef` > 0; -- Sanv Tas'dal: 2 items, 25% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 12.5 WHERE `entry` = 59991 AND `groupid` = 5 AND `mincountOrRef` > 0; -- Kruul: 2 items, 25% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.005 WHERE `entry` = 2000146 AND `groupid` = 4 AND `mincountOrRef` > 0; -- Ysondre: 10 items, 0.05% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.000657895 WHERE `entry` = 2000146 AND `groupid` = 9 AND `mincountOrRef` > 0; -- Ysondre: 76 items, 0.05% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.005 WHERE `entry` = 2000147 AND `groupid` = 4 AND `mincountOrRef` > 0; -- Lethon: 10 items, 0.05% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.000657895 WHERE `entry` = 2000147 AND `groupid` = 9 AND `mincountOrRef` > 0; -- Lethon: 76 items, 0.05% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.005 WHERE `entry` = 2000148 AND `groupid` = 4 AND `mincountOrRef` > 0; -- Emeriss: 10 items, 0.05% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.000657895 WHERE `entry` = 2000148 AND `groupid` = 9 AND `mincountOrRef` > 0; -- Emeriss: 76 items, 0.05% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.005 WHERE `entry` = 2000149 AND `groupid` = 4 AND `mincountOrRef` > 0; -- Taerar: 10 items, 0.05% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.000657895 WHERE `entry` = 2000149 AND `groupid` = 9 AND `mincountOrRef` > 0; -- Taerar: 76 items, 0.05% together
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 12.5 WHERE `entry` = 2000205 AND `groupid` = 6 AND `mincountOrRef` > 0; -- King: 2 items, 25% together

-- ==============================================
-- FILE: t1181_20261211170000_trainers_professions_mail_and_plate_mail_ask_for.sql
-- ==============================================
-- Trainers: professions, Mail and Plate Mail ask for their level again
-- Thorsten42/vmangos (tortoise-1181), migration 20261211170000_world.
-- Trainers: profession ranks, Mail and Plate Mail ask for their level again
-- (Apprentice 5, Journeyman 10, Expert 20, Artisan 35, armor 40, Elixir of
-- Fortitude 25). TortoiseWoW's trainer rebuild (20260508064255_world.sql)
-- left `reqlevel` at 0 for them, and their teaching spells have no level of
-- their own, so a level 1 character could learn them. The levels are those
-- of TortoiseWoW's base data. Reshift is new in 1.18 and has no row there:
-- 60, as TortoiseWoW's 1.18.0 patch notes say.
-- TortoiseWoW issue #565; the profession levels as in Michael Serajnik's fork.
UPDATE `npc_trainer` SET `reqlevel` = 5 WHERE `reqlevel` = 0 AND `spell` IN (2020, 2155, 2275, 2551, 3911, 4039, 7414, 15991, 30219);
UPDATE `npc_trainer` SET `reqlevel` = 10 WHERE `reqlevel` = 0 AND `spell` IN (2021, 2154, 2280, 2373, 2582, 3412, 3912, 4040, 7415, 30223);
UPDATE `npc_trainer` SET `reqlevel` = 20 WHERE `reqlevel` = 0 AND `spell` IN (3465, 3539, 3568, 3571, 3812, 3913, 4041, 7416, 30225);
UPDATE `npc_trainer` SET `reqlevel` = 25 WHERE `reqlevel` = 0 AND `spell` IN (3178);
UPDATE `npc_trainer` SET `reqlevel` = 35 WHERE `reqlevel` = 0 AND `spell` IN (9786, 10249, 10663, 10769, 11612, 11994, 12181, 12657, 13921, 18631, 18632, 30227);
UPDATE `npc_trainer` SET `reqlevel` = 40 WHERE `reqlevel` = 0 AND `spell` IN (7109, 8738);
UPDATE `npc_trainer` SET `reqlevel` = 60 WHERE `reqlevel` = 0 AND `spell` IN (47380);

-- ==============================================
-- FILE: t1181_20261211180000_armor_of_wrath_the_three_set_bonuses_work.sql
-- ==============================================
-- Armor of Wrath: the three set bonuses work
-- Thorsten42/vmangos (tortoise-1181), migration 20261211180000_world.
-- Armor of Wrath (warrior tier 2 in TortoiseWoW, item set 674).
-- 3 pieces, Overpowering Rage Passive: the attack speed proc is for
-- Overpower only; without a family mask every ability triggered it.
DELETE FROM `spell_proc_event` WHERE `entry` = 53203;
REPLACE INTO `spell_proc_event` (`entry`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `procFlags`, `procEx`, `ppmRate`, `CustomChance`, `Cooldown`, `build_min`, `build_max`) VALUES
(53203, 0, 4, 4, 4, 4, 0, 0, 0, 0, 0, 0, 5875);
-- 5 pieces, +5 to All Weapons: the spell names one skill, the script adds the others.
UPDATE `spell_template` SET `script_name` = 'spell_item_all_weapon_skills' WHERE `entry` = 52322;
-- TortoiseWoW issue #683.

-- ==============================================
-- FILE: t1181_20261212230700_recurring_events_run_through_2037.sql
-- ==============================================
-- Recurring events run through 2037
-- Thorsten42/vmangos (tortoise-1181), migration 20261212230700_world.
-- Recurring events run through 2037. The core never starts an event again
-- once its end has passed, and Turtle's rows end between 2025 and 2031:
-- Hourly Bells stopped in 2025, the Stranglethorn Fishing Extravaganza stops
-- on 1 January 2027, the holidays, Call to Arms and Edge of Madness in 2030
-- and 2031. Left alone: the hardcoded events (the core starts the fireworks
-- itself during New Year's Eve and the Lunar Festival), the Scourge Invasion
-- and the AQ War Effort, and the AQ Gate (83), which closes the Ruins and the
-- Temple of Ahn'Qiraj while it is active.
UPDATE `game_event`
SET `end_time` = '2037-12-31 23:59:59'
WHERE `end_time` < '2037-01-01'
AND `entry` IN
(
    1, 2, 7, 8, 9, 10, 11, 12, 14, 15, 16, 18, 19, 20, 21, 27, 28, 29,
    30, 31, 32, 34, 35, 36, 37, 38, 40, 41, 42, 45, 46, 47, 48, 49, 50,
    51, 78, 103, 110, 111, 112, 113, 114, 115, 152, 156, 158, 159, 160,
    163, 164
);

-- The July 4th Fireworks Spectacular started on 4 June, the date VMaNGOS
-- added it with.
UPDATE `game_event`
SET `start_time` = '2020-07-04 07:00:00'
WHERE `start_time` < '2020-07-01'
AND `entry` = 41;

-- ==============================================
-- FILE: t1181_20261212230800_seven_creatures_no_longer_stand_inside_models.sql
-- ==============================================
-- Seven creatures no longer stand inside models
-- Thorsten42/vmangos (tortoise-1181), migration 20261212230800_world.
-- With the collision of every model the client draws, four spawns stand
-- where a player cannot reach them: inside a model, under a floor, or on a
-- patch of ground that the model encloses, so they cannot leave it either.
-- Each one moves onto the surface a player sees next to its old spot, where
-- the server finds paths to the ground around it.

-- Vile Fin Tidehunter, Valgan's Field, Silverpine Forest: from the small
-- patch inside `Losttreehuts03.m2` to the ground beside the hut.
UPDATE `creature`
SET `position_x` = 895.6,
    `position_y` = 1087.0,
    `position_z` = 33.55
WHERE `guid` = 19054
AND `id` = 1768;

-- Goldpelt Grizzly, Northwind: from the pocket that the trunk of
-- `Redridgetreecanopy03.m2` encloses to open ground north of the tree. Its
-- random movement stays on the ground it can reach, outside the trunk.
UPDATE `creature`
SET `position_x` = -7227.0,
    `position_y` = 411.5,
    `position_z` = 105.76
WHERE `guid` = 2585806
AND `id` = 62124;

-- Rat, Sherwood Quarry, Northwind: from 2.6 yards under the floor of
-- `Prisonhq.wmo` up onto that floor, about two yards into the room.
UPDATE `creature`
SET `position_x` = -6553.1,
    `position_y` = -319.6,
    `position_z` = 228.77
WHERE `guid` = 2589166
AND `id` = 4075;

-- Fallen One Raider, Moro'gai Village, Moonwhisper Coast: from under the
-- deck of `Zangarwalkway03.m2` up onto the deck. The other raider beside it
-- already stands on the ground next to the deck.
UPDATE `creature`
SET `position_x` = 6611.5,
    `position_y` = -6265.7,
    `position_z` = 27.11
WHERE `guid` = 2902644
AND `id` = 63082;

-- Three spawns stand on or inside a model that a player sees as scenery: on a
-- platform that no walk leads down from, inside a cage, or inside a table.
-- Each one moves onto the ground next to its old spot.

-- Murloc Forager, Stone Cairn Lake, Elwynn Forest: from the platform of a
-- stilt hut, which it cannot leave, to the ground beside the hut.
UPDATE `creature`
SET `position_x` = -9242.68,
    `position_y` = -1190.24,
    `position_z` = 67.55,
    `orientation` = 1.22
WHERE `guid` = 81279
AND `id` = 46;

-- Bristleback Shaman, Brambleblade Ravine, Mulgore: from inside a cage, where
-- it and a player have no line of sight to each other, to the floor of its
-- tent outside the cage.
UPDATE `creature`
SET `position_x` = -2940.11,
    `position_y` = -1346.69,
    `position_z` = 87.34,
    `orientation` = 1.06
WHERE `guid` = 24918
AND `id` = 2953;

-- Bristleback Shaman, Brambleblade Ravine, Mulgore: from inside a table to the
-- floor of its tent beside the table.
UPDATE `creature`
SET `position_x` = -2910.35,
    `position_y` = -1339.90,
    `position_z` = 87.34,
    `orientation` = 2.70
WHERE `guid` = 24919
AND `id` = 2953;

-- ==============================================
-- FILE: t1181_20261212230900_69_spawns_the_1_18_1_world_lost_come_back.sql
-- ==============================================
-- 69 spawns the 1.18.1 world lost come back
-- Thorsten42/vmangos (tortoise-1181), migration 20261212230900_world.
-- 69 spawns of 35 NPCs that TortoiseWoW's world has templates, quests, wares
-- and trainer lists for, but no spawn: the vendors and the pet trainer of
-- Alah'Thalas, the Darkgrovel warlock trainers, Pargan Starstrider, quest
-- givers, quartermasters, rares of the Grim Reaches, Northwind and Moonwhisper
-- Coast, and Bao Mao in the six starting towns. Michael Serajnik took them
-- from Capybara Paradise's map of the original server; its pins carry no
-- height or facing, so those come from the terrain or the navigation mesh,
-- and an NPC with another one within 30 yards faces the nearest. Fifteen of
-- them get their equipment: TortoiseWoW's templates name it, but the rows
-- were missing, so the template points at its own entry again.

-- From 20261112194300_world.sql of Michael Serajnik's fork.
-- The positions and the equipment follow Capybara Paradise, whose map pins
-- carry no height or facing. The heights come from the server's terrain or
-- navigation mesh. Where another NPC stands within 30 yards, the new one faces
-- the nearest, leaving out critters, elites, and training dummies.
DELETE FROM `creature`
WHERE `guid` IN
(
    2590699, 2591348, 2591420, 2591481, 2593033, 2595996, 2597374, 2597823,
    2597826, 2589646, 2589647, 2597680
);

REPLACE INTO `creature`
(
    `guid`,
    `id`,
    `id2`,
    `id3`,
    `id4`,
    `map`,
    `position_x`,
    `position_y`,
    `position_z`,
    `orientation`,
    `spawntimesecsmin`,
    `spawntimesecsmax`,
    `wander_distance`,
    `health_percent`,
    `mana_percent`,
    `movement_type`,
    `spawn_flags`,
    `visibility_mod`
)
VALUES
(2590699, 62638, 0, 0, 0, 0, -954.13, -3526.35, 56.94, 0.45, 300, 300, 0, 100, 100, 0, 0, 0),
(2591348, 62700, 0, 0, 0, 1, -7842.56, -2088.86, -272.94, 1.50, 300, 300, 0, 100, 100, 0, 0, 0),
(2591420, 62708, 0, 0, 0, 0, -14375.12, 400.26, 7.07, 0.17, 300, 300, 0, 100, 100, 0, 0, 0),
(2591481, 62719, 0, 0, 0, 1, -3857.53, -4438.95, 10.31, 5.52, 300, 300, 0, 100, 100, 0, 0, 0),
(2593033, 62797, 0, 0, 0, 0, -1468.69, -2617.35, 48.82, 4.80, 300, 300, 0, 100, 100, 0, 0, 0),
(2595996, 63099, 0, 0, 0, 1, -2304.97, -455.58, -5.24, 2.26, 300, 300, 0, 100, 100, 0, 0, 0),
(2597374, 63196, 0, 0, 0, 0, -6049.99, 395.01, 399.84, 5.01, 300, 300, 0, 100, 100, 0, 0, 0),
(2597823, 63209, 0, 0, 0, 0, -9498.92, 61.70, 56.47, 1.34, 300, 300, 0, 100, 100, 0, 0, 0),
(2597826, 63210, 0, 0, 0, 1, -2166.26, -397.53, -3.95, 0.54, 300, 300, 0, 100, 100, 0, 0, 0),
(2589646, 62511, 0, 0, 0, 1, 7936.96, -2638.14, 492.80, 6.24, 300, 300, 0, 100, 100, 0, 0, 0),
(2589647, 62512, 0, 0, 0, 1, 7891.08, -2552.73, 484.65, 3.35, 300, 300, 0, 100, 100, 0, 0, 0),
(2597680, 63199, 0, 0, 0, 1, -2450.88, -628.72, -2.08, 0.00, 300, 300, 0, 100, 100, 0, 0, 0);

-- From 20261112194400_world.sql of Michael Serajnik's fork.
-- The positions follow Capybara Paradise's map pins, which carry no height or
-- facing. The heights come from the server's terrain or navigation mesh. Where
-- another NPC stands within 30 yards, the new one faces the nearest, leaving
-- out critters, elites, and training dummies.
DELETE FROM `creature`
WHERE `guid` IN (2597333, 2596163, 2584161);

REPLACE INTO `creature`
(
    `guid`,
    `id`,
    `id2`,
    `id3`,
    `id4`,
    `map`,
    `position_x`,
    `position_y`,
    `position_z`,
    `orientation`,
    `spawntimesecsmin`,
    `spawntimesecsmax`,
    `wander_distance`,
    `health_percent`,
    `mana_percent`,
    `movement_type`,
    `spawn_flags`,
    `visibility_mod`
)
VALUES
(2597333, 63188, 0, 0, 0, 230, 1157.58, -180.03, -74.92, 5.32, 300, 300, 0, 100, 100, 0, 0, 0),
(2596163, 63102, 0, 0, 0, 1, 10117.75, -66.79, 7.77, 0.00, 300, 300, 0, 100, 100, 0, 0, 0),
(2584161, 62209, 0, 0, 0, 0, -11175.16, -1846.83, 74.03, 0.00, 300, 300, 0, 100, 100, 0, 0, 0);

-- From 20261112194500_world.sql of Michael Serajnik's fork.
-- The positions and the equipment follow Capybara Paradise, whose map pins
-- carry no height or facing. The heights come from the server's terrain or
-- navigation mesh. Where another NPC stands within 30 yards, the new one faces
-- the nearest, leaving out critters, elites, and training dummies.
DELETE FROM `creature`
WHERE `guid` IN
(
    2591482, 2591483, 2590836, 2583984, 2583971, 2202051, 2584320, 2594000,
    2589689
);

REPLACE INTO `creature`
(
    `guid`,
    `id`,
    `id2`,
    `id3`,
    `id4`,
    `map`,
    `position_x`,
    `position_y`,
    `position_z`,
    `orientation`,
    `spawntimesecsmin`,
    `spawntimesecsmax`,
    `wander_distance`,
    `health_percent`,
    `mana_percent`,
    `movement_type`,
    `spawn_flags`,
    `visibility_mod`
)
VALUES
(2591482, 62723, 0, 0, 0, 0, -6517.69, -1188.87, 309.26, 3.12, 300, 300, 0, 100, 100, 0, 0, 0),
(2591483, 62724, 0, 0, 0, 0, 2263.12, -5314.21, 81.80, 4.44, 300, 300, 0, 100, 100, 0, 0, 0),
(2590836, 62680, 0, 0, 0, 1, 2656.10, 426.14, 73.04, 4.83, 300, 300, 0, 100, 100, 0, 0, 0),
(2583984, 62101, 0, 0, 0, 0, 2008.61, 2846.71, 3.08, 3.48, 300, 300, 0, 100, 100, 0, 0, 0),
(2583971, 62098, 0, 0, 0, 1, -8873.68, -6547.57, 14.65, 5.29, 300, 300, 0, 100, 100, 0, 0, 0),
(2202051, 62924, 0, 0, 0, 1, 2895.19, -3258.18, 158.39, 0.00, 300, 300, 0, 100, 100, 0, 0, 0),
(2584320, 60663, 0, 0, 0, 0, -10352.23, -3345.25, 23.07, 0.00, 300, 300, 0, 100, 100, 0, 0, 0),
(2594000, 62948, 0, 0, 0, 1, 3934.06, -6257.21, 3.23, 0.00, 300, 300, 0, 100, 100, 0, 0, 0),
(2589689, 62527, 0, 0, 0, 0, 1571.20, 187.42, -55.05, 0.07, 300, 300, 0, 100, 100, 0, 0, 0);

-- From 20261112194600_world.sql of Michael Serajnik's fork.
-- The positions follow Capybara Paradise's map pins, which carry no height or
-- facing. The heights come from the server's terrain or navigation mesh. Where
-- another NPC stands within 30 yards, the new one faces the nearest, leaving
-- out critters, elites, and training dummies.
DELETE FROM `creature`
WHERE `guid` IN
(
    2583938, 2583949, 2583950, 2583951, 2583952, 2583953, 2583954, 2583955,
    2583956, 2583957, 2583958, 2583959, 2583960, 2583965, 2583964, 2583966,
    2594749
);

REPLACE INTO `creature`
(
    `guid`,
    `id`,
    `id2`,
    `id3`,
    `id4`,
    `map`,
    `position_x`,
    `position_y`,
    `position_z`,
    `orientation`,
    `spawntimesecsmin`,
    `spawntimesecsmax`,
    `wander_distance`,
    `health_percent`,
    `mana_percent`,
    `movement_type`,
    `spawn_flags`,
    `visibility_mod`
)
VALUES
(2583938, 61808, 0, 0, 0, 0, 4153.24, -2708.64, 20.52, 3.55, 300, 300, 0, 100, 100, 0, 0, 0),
(2583949, 62082, 0, 0, 0, 0, 4451.79, -2828.57, 10.77, 2.79, 300, 300, 0, 100, 100, 0, 0, 0),
(2583950, 62083, 0, 0, 0, 0, 4102.48, -2802.74, 24.38, 3.62, 300, 300, 0, 100, 100, 0, 0, 0),
(2583951, 62084, 0, 0, 0, 0, 4275.33, -2736.68, 9.71, 6.21, 300, 300, 0, 100, 100, 0, 0, 0),
(2583952, 62085, 0, 0, 0, 0, 4447.79, -3076.08, 13.26, 5.17, 300, 300, 0, 100, 100, 0, 0, 0),
(2583953, 62086, 0, 0, 0, 0, 4383.08, -2929.42, 7.43, 1.44, 300, 300, 0, 100, 100, 0, 0, 0),
(2583954, 62087, 0, 0, 0, 0, 4429.54, -2942.78, 7.32, 3.21, 300, 300, 0, 100, 100, 0, 0, 0),
(2583955, 62088, 0, 0, 0, 0, 4242.05, -2769.56, 7.06, 2.55, 300, 300, 0, 100, 100, 0, 0, 0),
(2583956, 62089, 0, 0, 0, 0, 4415.88, -2969.65, 7.05, 2.94, 300, 300, 0, 100, 100, 0, 0, 0),
(2583957, 62090, 0, 0, 0, 0, 4449.55, -2843.25, 11.59, 2.54, 300, 300, 0, 100, 100, 0, 0, 0),
(2583958, 62091, 0, 0, 0, 0, 4339.55, -2911.66, 9.51, 5.14, 300, 300, 0, 100, 100, 0, 0, 0),
(2583959, 62092, 0, 0, 0, 0, 4327.65, -2878.92, 7.79, 3.14, 300, 300, 0, 100, 100, 0, 0, 0),
(2583960, 62093, 0, 0, 0, 0, 4410.22, -2763.39, 1.09, 5.53, 300, 300, 0, 100, 100, 0, 0, 0),
(2583965, 62094, 0, 0, 0, 0, 3572.78, -2452.31, 78.61, 3.96, 300, 300, 0, 100, 100, 0, 0, 0),
(2583964, 62095, 0, 0, 0, 0, 4236.29, -2607.34, 26.55, 3.26, 300, 300, 0, 100, 100, 0, 0, 0),
(2583966, 62096, 0, 0, 0, 0, 3619.98, -2595.00, 72.19, 5.53, 300, 300, 0, 100, 100, 0, 0, 0),
(2594749, 62949, 0, 0, 0, 0, 4242.34, -2772.20, 6.93, 2.24, 300, 300, 0, 100, 100, 0, 0, 0);

-- From 20261112194700_world.sql of Michael Serajnik's fork.
-- The positions and the equipment follow Capybara Paradise, whose map pins
-- carry no height or facing. The heights come from the server's terrain or
-- navigation mesh.
--
-- Twelve of these rares keep the facing of their rows in
-- `20260513233443_world.sql` and `20260516050606_world.sql`, and the first
-- nine also keep the respawn time. The others face north. The respawn times
-- that do not come from those rows are the most common ones among the rares of
-- the same zones. All of them stand still, as those rows did.
DELETE FROM `creature`
WHERE `guid` IN
(
    2590748, 2590751, 2590753, 2590752, 2590746, 2590747, 2592320, 2585336,
    2584479, 2594997, 2594988, 2595430, 2594996, 2594993, 2594995, 2595916,
    2594994, 2563155, 2563156, 2563157, 2563158, 2563159, 2563160
);

REPLACE INTO `creature`
(
    `guid`,
    `id`,
    `id2`,
    `id3`,
    `id4`,
    `map`,
    `position_x`,
    `position_y`,
    `position_z`,
    `orientation`,
    `spawntimesecsmin`,
    `spawntimesecsmax`,
    `wander_distance`,
    `health_percent`,
    `mana_percent`,
    `movement_type`,
    `spawn_flags`,
    `visibility_mod`
)
VALUES
(2590748, 62639, 0, 0, 0, 0, -5173.39, -5276.73, 176.10, 0.59, 50400, 50400, 0, 100, 100, 0, 0, 0),
(2590751, 62640, 0, 0, 0, 0, -6088.38, -4557.56, 231.29, 4.42, 50400, 50400, 0, 100, 100, 0, 0, 0),
(2590753, 62641, 0, 0, 0, 0, -5689.13, -5131.82, 228.06, 5.69, 172800, 172800, 0, 100, 100, 0, 0, 0),
(2590752, 62642, 0, 0, 0, 0, -5314.24, -4719.17, 227.38, 5.60, 50400, 50400, 0, 100, 100, 0, 0, 0),
(2590746, 62643, 0, 0, 0, 0, -3586.39, -4252.66, 248.20, 3.66, 50400, 50400, 0, 100, 100, 0, 0, 0),
(2590747, 62644, 0, 0, 0, 0, -4504.97, -5367.77, 169.53, 1.53, 50400, 50400, 0, 100, 100, 0, 0, 0),
(2592320, 62753, 0, 0, 0, 0, -6124.53, -2225.58, 453.78, 3.03, 85000, 85000, 0, 100, 100, 0, 0, 0),
(2585336, 62189, 0, 0, 0, 0, -7835.82, 56.06, 13.99, 3.17, 50400, 50400, 0, 100, 100, 0, 0, 0),
(2584479, 62190, 0, 0, 0, 0, -6954.47, 1353.44, 197.22, 3.44, 50400, 50400, 0, 100, 100, 0, 0, 0),
(2594997, 63026, 0, 0, 0, 1, 9334.52, -6765.21, 90.09, 0.00, 54000, 54000, 0, 100, 100, 0, 0, 0),
(2594988, 63027, 0, 0, 0, 1, 6127.55, -5794.21, 25.71, 0.00, 54000, 54000, 0, 100, 100, 0, 0, 0),
(2595430, 63028, 0, 0, 0, 1, 7545.24, -5708.58, 40.78, 5.57, 54000, 54000, 0, 100, 100, 0, 0, 0),
(2594996, 63029, 0, 0, 0, 1, 8875.41, -6263.21, 35.72, 0.00, 54000, 54000, 0, 100, 100, 0, 0, 0),
(2594993, 63030, 0, 0, 0, 1, 8987.04, -4540.39, 27.83, 0.00, 54000, 54000, 0, 100, 100, 0, 0, 0),
(2594995, 63032, 0, 0, 0, 1, 9371.21, -4926.12, 6.15, 4.29, 54000, 54000, 0, 100, 100, 0, 0, 0),
(2595916, 63033, 0, 0, 0, 1, 5716.66, -6348.84, 7.64, 6.05, 54000, 54000, 0, 100, 100, 0, 0, 0),
(2594994, 63034, 0, 0, 0, 1, 9663.13, -4144.45, -30.58, 0.00, 54000, 54000, 0, 100, 100, 0, 0, 0),
(2563155, 20125, 0, 0, 0, 0, -9523.69, 79.40, 58.96, 0.00, 9000, 9000, 0, 100, 100, 0, 0, 0),
(2563156, 20125, 0, 0, 0, 1, 212.91, -4593.03, 17.70, 0.00, 9000, 9000, 0, 100, 100, 0, 0, 0),
(2563157, 20125, 0, 0, 0, 1, 9858.12, 932.70, 1308.57, 0.00, 9000, 9000, 0, 100, 100, 0, 0, 0),
(2563158, 20125, 0, 0, 0, 0, 2199.90, 278.70, 39.21, 0.00, 9000, 9000, 0, 100, 100, 0, 0, 0),
(2563159, 20125, 0, 0, 0, 1, -2172.77, -453.02, -5.87, 0.00, 9000, 9000, 0, 100, 100, 0, 0, 0),
(2563160, 20125, 0, 0, 0, 0, -5532.54, -527.44, 400.58, 0.00, 9000, 9000, 0, 100, 100, 0, 0, 0);

-- From 20261112194800_world.sql of Michael Serajnik's fork.
-- The positions and the equipment follow Capybara Paradise, whose map pins
-- carry no height or facing. The heights come from the server's terrain or
-- navigation mesh. Where another NPC stands within 30 yards, the new one faces
-- the nearest, leaving out critters, elites, and training dummies.
DELETE FROM `creature`
WHERE `guid` IN (2596513, 2596512, 2597375, 2588830, 2595911);

REPLACE INTO `creature`
(
    `guid`,
    `id`,
    `id2`,
    `id3`,
    `id4`,
    `map`,
    `position_x`,
    `position_y`,
    `position_z`,
    `orientation`,
    `spawntimesecsmin`,
    `spawntimesecsmax`,
    `wander_distance`,
    `health_percent`,
    `mana_percent`,
    `movement_type`,
    `spawn_flags`,
    `visibility_mod`
)
VALUES
(2596513, 63161, 0, 0, 0, 0, -4600.07, -1107.12, 505.41, 3.45, 300, 300, 0, 100, 100, 0, 0, 0),
(2596512, 63162, 0, 0, 0, 0, -4598.10, -1124.85, 502.55, 4.18, 300, 300, 0, 100, 100, 0, 0, 0),
(2597375, 63197, 0, 0, 0, 0, -8989.11, 1030.70, 101.78, 1.54, 300, 300, 0, 100, 100, 0, 0, 0),
(2588830, 65147, 0, 0, 0, 813, -2786.11, 1255.85, 41.30, 2.83, 300, 300, 0, 100, 100, 0, 0, 0),
(2595911, 63050, 0, 0, 0, 813, -2602.04, 1096.47, 62.21, 6.07, 300, 300, 0, 100, 100, 0, 0, 0);

-- The equipment of fifteen of them, from the same files.
DELETE FROM `creature_equip_template` WHERE `entry` IN (62638, 62700, 62708, 63196, 63199, 62724, 62101, 62639, 62643, 62644, 63026, 63027, 63161, 63162, 63197);
REPLACE INTO `creature_equip_template` (`entry`, `probability`, `item1`, `item2`, `item3`) VALUES
(62638, 1, 20647, 3694, 0),
(62700, 1, 55495, 0, 0),
(62708, 1, 12743, 0, 0),
(63196, 1, 15243, 0, 0),
(63199, 1, 5289, 0, 0),
(62724, 1, 60696, 0, 0),
(62101, 1, 0, 0, 2551),
(62639, 1, 10571, 0, 0),
(62643, 1, 3191, 0, 0),
(62644, 1, 6977, 0, 0),
(63026, 1, 80814, 0, 5870),
(63027, 1, 13047, 0, 0),
(63161, 1, 0, 13353, 0),
(63162, 1, 0, 20069, 0),
(63197, 1, 13937, 0, 0);

UPDATE `creature_template` SET `equipment_id` = `entry`
WHERE `equipment_id` = 0 AND `entry` IN (62638, 62700, 62708, 63196, 63199, 62724, 62101, 62639, 62643, 62644, 63026, 63027, 63161, 63162, 63197);

-- ==============================================
-- FILE: t1181_20261213150848_loot_groups_that_tortoisewow_s_loot_rebuild_over.sql
-- ==============================================
-- Loot groups that TortoiseWoW's loot rebuild overwrote come back
-- Thorsten42/vmangos (tortoise-1181), migration 20261213150848_world.
-- Loot groups that TortoiseWoW's loot rebuild lost come back. The rebuild
-- (Tortoise 20f5340, 20260511053220_world.sql) lists some items twice in a
-- gameobject's or item's loot, once per group, and writes the rows with
-- REPLACE into tables keyed by (entry, item): the second row overwrites the
-- first, so whole groups disappear or keep only part of their chance.
-- Creature loot is keyed with the group and kept every row. VMaNGOS keys
-- these two tables like Tortoise, so the group joins both keys first, as in
-- creature_loot_template (the core loads every row either way). Lost were:
-- - the five gemstone clusters, whose guaranteed gem had 47.5 to 80 percent
--   (Rough, Coarse, Solid, Dense) and whose second gem chances were gone
--   (all five, Heavy included): a cluster could open empty;
-- - the four Gordok Tributes, Knot Thimblejack's Cache and the Earthen
--   Lieutenant's Trove, each missing a whole group of their loot;
-- - the two High Quality Ammo Crates, which kept one of their six groups
--   (half the crates opened empty), and the Autumny Leaf Pile.
-- The rows are the rebuild's own. Its entry 181366 (Four Horsemen Chest) is
-- not used here: the chest loots from 18036.
ALTER TABLE `gameobject_loot_template` DROP PRIMARY KEY, ADD PRIMARY KEY (`entry`, `item`, `groupid`);
ALTER TABLE `item_loot_template` DROP PRIMARY KEY, ADD PRIMARY KEY (`entry`, `item`, `groupid`, `patch_min`, `patch_max`);

-- gameobject_loot_template
-- 179501 Knot Thimblejack's Cache: 13 row(s)
-- 179564 Gordok Tribute: 10 row(s)
-- 300400 Gordok Tribute: 10 row(s)
-- 300401 Gordok Tribute: 9 row(s)
-- 300402 Gordok Tribute: 9 row(s)
-- 379550 Earthen Lieutenant's Trove: 9 row(s)
-- 2020091 High Quality Ammo Crate: 5 row(s)
-- 2020092 High Quality Ammo Crate: 5 row(s)
-- 2020169 Autumny Leaf Pile: 1 row(s)
DELETE FROM `gameobject_loot_template` WHERE (`entry` = 179501 AND `item` = 4304 AND `groupid` = 1) OR (`entry` = 179501 AND `item` = 4338 AND `groupid` = 1) OR (`entry` = 179501 AND `item` = 8150 AND `groupid` = 1) OR (`entry` = 179501 AND `item` = 8153 AND `groupid` = 1) OR (`entry` = 179501 AND `item` = 8154 AND `groupid` = 1) OR (`entry` = 179501 AND `item` = 8165 AND `groupid` = 1) OR (`entry` = 179501 AND `item` = 8170 AND `groupid` = 1) OR (`entry` = 179501 AND `item` = 14047 AND `groupid` = 1) OR (`entry` = 179501 AND `item` = 14256 AND `groupid` = 1) OR (`entry` = 179501 AND `item` = 15408 AND `groupid` = 1) OR (`entry` = 179501 AND `item` = 15412 AND `groupid` = 1) OR (`entry` = 179501 AND `item` = 15414 AND `groupid` = 1) OR (`entry` = 179501 AND `item` = 15416 AND `groupid` = 1) OR (`entry` = 179564 AND `item` = 18475 AND `groupid` = 1) OR (`entry` = 179564 AND `item` = 18476 AND `groupid` = 1) OR (`entry` = 179564 AND `item` = 18477 AND `groupid` = 1) OR (`entry` = 179564 AND `item` = 18478 AND `groupid` = 1) OR (`entry` = 179564 AND `item` = 18479 AND `groupid` = 1) OR (`entry` = 179564 AND `item` = 18480 AND `groupid` = 1) OR (`entry` = 179564 AND `item` = 18481 AND `groupid` = 1) OR (`entry` = 179564 AND `item` = 18482 AND `groupid` = 1) OR (`entry` = 179564 AND `item` = 18655 AND `groupid` = 1) OR (`entry` = 179564 AND `item` = 18655 AND `groupid` = 2) OR (`entry` = 300400 AND `item` = 18475 AND `groupid` = 1) OR (`entry` = 300400 AND `item` = 18476 AND `groupid` = 1) OR (`entry` = 300400 AND `item` = 18477 AND `groupid` = 1) OR (`entry` = 300400 AND `item` = 18478 AND `groupid` = 1) OR (`entry` = 300400 AND `item` = 18479 AND `groupid` = 1) OR (`entry` = 300400 AND `item` = 18480 AND `groupid` = 1) OR (`entry` = 300400 AND `item` = 18481 AND `groupid` = 1) OR (`entry` = 300400 AND `item` = 18482 AND `groupid` = 1) OR (`entry` = 300400 AND `item` = 18655 AND `groupid` = 1) OR (`entry` = 300400 AND `item` = 18655 AND `groupid` = 2) OR (`entry` = 300401 AND `item` = 18475 AND `groupid` = 1) OR (`entry` = 300401 AND `item` = 18476 AND `groupid` = 1) OR (`entry` = 300401 AND `item` = 18477 AND `groupid` = 1) OR (`entry` = 300401 AND `item` = 18478 AND `groupid` = 1) OR (`entry` = 300401 AND `item` = 18479 AND `groupid` = 1) OR (`entry` = 300401 AND `item` = 18480 AND `groupid` = 1) OR (`entry` = 300401 AND `item` = 18481 AND `groupid` = 1) OR (`entry` = 300401 AND `item` = 18482 AND `groupid` = 1) OR (`entry` = 300401 AND `item` = 18655 AND `groupid` = 1) OR (`entry` = 300402 AND `item` = 18475 AND `groupid` = 1) OR (`entry` = 300402 AND `item` = 18476 AND `groupid` = 1) OR (`entry` = 300402 AND `item` = 18477 AND `groupid` = 1) OR (`entry` = 300402 AND `item` = 18478 AND `groupid` = 1) OR (`entry` = 300402 AND `item` = 18479 AND `groupid` = 1) OR (`entry` = 300402 AND `item` = 18480 AND `groupid` = 1) OR (`entry` = 300402 AND `item` = 18481 AND `groupid` = 1) OR (`entry` = 300402 AND `item` = 18482 AND `groupid` = 1) OR (`entry` = 300402 AND `item` = 18655 AND `groupid` = 1) OR (`entry` = 379550 AND `item` = 55120 AND `groupid` = 1) OR (`entry` = 379550 AND `item` = 55121 AND `groupid` = 1) OR (`entry` = 379550 AND `item` = 55122 AND `groupid` = 1) OR (`entry` = 379550 AND `item` = 55123 AND `groupid` = 1) OR (`entry` = 379550 AND `item` = 55124 AND `groupid` = 1) OR (`entry` = 379550 AND `item` = 55125 AND `groupid` = 1) OR (`entry` = 379550 AND `item` = 55126 AND `groupid` = 1) OR (`entry` = 379550 AND `item` = 55487 AND `groupid` = 1) OR (`entry` = 379550 AND `item` = 55488 AND `groupid` = 1) OR (`entry` = 2020091 AND `item` = 13377 AND `groupid` = 1) OR (`entry` = 2020091 AND `item` = 13377 AND `groupid` = 2) OR (`entry` = 2020091 AND `item` = 13377 AND `groupid` = 3) OR (`entry` = 2020091 AND `item` = 13377 AND `groupid` = 4) OR (`entry` = 2020091 AND `item` = 13377 AND `groupid` = 5) OR (`entry` = 2020092 AND `item` = 12654 AND `groupid` = 1) OR (`entry` = 2020092 AND `item` = 12654 AND `groupid` = 2) OR (`entry` = 2020092 AND `item` = 12654 AND `groupid` = 3) OR (`entry` = 2020092 AND `item` = 12654 AND `groupid` = 4) OR (`entry` = 2020092 AND `item` = 12654 AND `groupid` = 5) OR (`entry` = 2020169 AND `item` = 41746 AND `groupid` = 1);
REPLACE INTO `gameobject_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES
(179501, 4304, 7.692, 1, 5, 10, 0),
(179501, 4338, 7.692, 1, 10, 15, 0),
(179501, 8150, 7.692, 1, 2, 6, 0),
(179501, 8153, 7.692, 1, 1, 4, 0),
(179501, 8154, 7.692, 1, 1, 6, 0),
(179501, 8165, 7.692, 1, 1, 5, 0),
(179501, 8170, 7.692, 1, 5, 16, 0),
(179501, 14047, 7.692, 1, 5, 17, 0),
(179501, 14256, 7.692, 1, 2, 4, 0),
(179501, 15408, 7.692, 1, 1, 4, 0),
(179501, 15412, 7.692, 1, 2, 4, 0),
(179501, 15414, 7.692, 1, 2, 8, 0),
(179501, 15416, 7.692, 1, 2, 4, 0),
(179564, 18475, 11.11, 1, 1, 1, 0),
(179564, 18476, 11.11, 1, 1, 1, 0),
(179564, 18477, 11.11, 1, 1, 1, 0),
(179564, 18478, 11.11, 1, 1, 1, 0),
(179564, 18479, 11.11, 1, 1, 1, 0),
(179564, 18480, 11.11, 1, 1, 1, 0),
(179564, 18481, 11.11, 1, 1, 1, 0),
(179564, 18482, 11.11, 1, 1, 1, 0),
(179564, 18655, 11.11, 1, 1, 1, 0),
(179564, 18655, 11.11, 2, 1, 1, 0),
(300400, 18475, 11.11, 1, 1, 1, 0),
(300400, 18476, 11.11, 1, 1, 1, 0),
(300400, 18477, 11.11, 1, 1, 1, 0),
(300400, 18478, 11.11, 1, 1, 1, 0),
(300400, 18479, 11.11, 1, 1, 1, 0),
(300400, 18480, 11.11, 1, 1, 1, 0),
(300400, 18481, 11.11, 1, 1, 1, 0),
(300400, 18482, 11.11, 1, 1, 1, 0),
(300400, 18655, 11.11, 1, 1, 1, 0),
(300400, 18655, 11.11, 2, 1, 1, 0),
(300401, 18475, 11.11, 1, 1, 1, 0),
(300401, 18476, 11.11, 1, 1, 1, 0),
(300401, 18477, 11.11, 1, 1, 1, 0),
(300401, 18478, 11.11, 1, 1, 1, 0),
(300401, 18479, 11.11, 1, 1, 1, 0),
(300401, 18480, 11.11, 1, 1, 1, 0),
(300401, 18481, 11.11, 1, 1, 1, 0),
(300401, 18482, 11.11, 1, 1, 1, 0),
(300401, 18655, 11.11, 1, 1, 1, 0),
(300402, 18475, 11.11, 1, 1, 1, 0),
(300402, 18476, 11.11, 1, 1, 1, 0),
(300402, 18477, 11.11, 1, 1, 1, 0),
(300402, 18478, 11.11, 1, 1, 1, 0),
(300402, 18479, 11.11, 1, 1, 1, 0),
(300402, 18480, 11.11, 1, 1, 1, 0),
(300402, 18481, 11.11, 1, 1, 1, 0),
(300402, 18482, 11.11, 1, 1, 1, 0),
(300402, 18655, 11.11, 1, 1, 1, 0),
(379550, 55120, 7.143, 1, 1, 1, 0),
(379550, 55121, 7.143, 1, 1, 1, 0),
(379550, 55122, 7.143, 1, 1, 1, 0),
(379550, 55123, 7.143, 1, 1, 1, 0),
(379550, 55124, 7.143, 1, 1, 1, 0),
(379550, 55125, 7.143, 1, 1, 1, 0),
(379550, 55126, 7.142, 1, 1, 1, 0),
(379550, 55487, 25, 1, 1, 1, 0),
(379550, 55488, 25, 1, 1, 1, 0),
(2020091, 13377, 100, 1, 200, 200, 0),
(2020091, 13377, 100, 2, 200, 200, 0),
(2020091, 13377, 100, 3, 200, 200, 0),
(2020091, 13377, 100, 4, 200, 200, 0),
(2020091, 13377, 50, 5, 200, 200, 0),
(2020092, 12654, 100, 1, 200, 200, 0),
(2020092, 12654, 100, 2, 200, 200, 0),
(2020092, 12654, 100, 3, 200, 200, 0),
(2020092, 12654, 100, 4, 200, 200, 0),
(2020092, 12654, 50, 5, 200, 200, 0),
(2020169, 41746, 25, 1, 3, 3, 0);

-- item_loot_template
-- 41320 Coarse Gemstone Cluster: 3 row(s)
-- 41344 Heavy Gemstone Cluster: 3 row(s)
-- 56019 Dense Gemstone Cluster: 5 row(s)
-- 56020 Solid Gemstone Cluster: 2 row(s)
-- 81032 Rough Gemstone Cluster: 4 row(s)
DELETE FROM `item_loot_template` WHERE (`entry` = 41320 AND `item` = 1206 AND `groupid` = 0) OR (`entry` = 41320 AND `item` = 1705 AND `groupid` = 0) OR (`entry` = 41320 AND `item` = 55249 AND `groupid` = 1) OR (`entry` = 41344 AND `item` = 1529 AND `groupid` = 0) OR (`entry` = 41344 AND `item` = 3864 AND `groupid` = 0) OR (`entry` = 41344 AND `item` = 7909 AND `groupid` = 0) OR (`entry` = 56019 AND `item` = 12361 AND `groupid` = 1) OR (`entry` = 56019 AND `item` = 12363 AND `groupid` = 1) OR (`entry` = 56019 AND `item` = 12364 AND `groupid` = 1) OR (`entry` = 56019 AND `item` = 12799 AND `groupid` = 1) OR (`entry` = 56019 AND `item` = 12800 AND `groupid` = 1) OR (`entry` = 56020 AND `item` = 7910 AND `groupid` = 0) OR (`entry` = 56020 AND `item` = 55251 AND `groupid` = 1) OR (`entry` = 81032 AND `item` = 774 AND `groupid` = 0) OR (`entry` = 81032 AND `item` = 818 AND `groupid` = 0) OR (`entry` = 81032 AND `item` = 1210 AND `groupid` = 0) OR (`entry` = 81032 AND `item` = 81094 AND `groupid` = 1);
REPLACE INTO `item_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES
(41320, 1206, 10, 0, 1, 1, 0),
(41320, 1705, 10, 0, 1, 1, 0),
(41320, 55249, 20, 1, 1, 1, 0),
(41344, 1529, 20, 0, 1, 1, 0),
(41344, 3864, 15, 0, 1, 1, 0),
(41344, 7909, 10, 0, 1, 1, 0),
(56019, 12361, 25, 1, 1, 1, 0),
(56019, 12363, 10, 1, 1, 1, 0),
(56019, 12364, 25, 1, 1, 1, 0),
(56019, 12799, 25, 1, 1, 1, 0),
(56019, 12800, 15, 1, 1, 1, 0),
(56020, 7910, 15, 0, 1, 1, 0),
(56020, 55251, 35, 1, 1, 1, 0),
(81032, 774, 5, 0, 1, 1, 0),
(81032, 818, 10, 0, 1, 1, 0),
(81032, 1210, 10, 0, 1, 1, 0),
(81032, 81094, 25, 1, 1, 1, 0);

-- ==============================================
-- FILE: t1181_20261213150849_teleport_alah_thalas_and_its_portal_arrive_in_al.sql
-- ==============================================
-- Teleport: Alah'Thalas and its portal arrive in Alah'Thalas
-- Thorsten42/vmangos (tortoise-1181), migration 20261213150849_world.
-- The mage's Teleport: Alah'Thalas (52615) and the portal's effect (52619)
-- have no destination in TortoiseWoW's world, so both did nothing. They now
-- arrive beside Magistrix Ishalah, Alah'Thalas's portal trainer, on the
-- floor of her room (z 121.87, checked in game), the way the other cities'
-- teleports arrive near their portal trainers. The point and facing are the
-- ones UpsetLobster's server uses.
DELETE FROM `spell_target_position` WHERE `id` IN (52615, 52619);
REPLACE INTO `spell_target_position` (`id`, `target_map`, `target_position_x`, `target_position_y`, `target_position_z`, `target_orientation`) VALUES
(52615, 0, 4226.82, -2722.43, 121.874, 5.30635),
(52619, 0, 4226.82, -2722.43, 121.874, 5.30635);

-- ==============================================
-- FILE: t1181_20261213150850_fishing_in_balor_northwind_the_grim_reaches_giln.sql
-- ==============================================
-- Fishing in Balor, Northwind, the Grim Reaches, Gilneas and Moonwhisper Coast
-- Thorsten42/vmangos (tortoise-1181), migration 20261213150850_world.
-- Five zones of the 1.18.1 client have no fishing loot and no fishing skill
-- level in TortoiseWoW's world: every catch there came up empty, and every
-- cast logged that the area is not defined. Until Turtle's own tables are
-- known, each zone fishes like a vanilla zone of the same level (by the
-- levels of its quests), without that zone's quest items:
-- - Balor (quests 27-35), Northwind (28-34) and the Grim Reaches (30-44):
--   Arathi Highlands, skill 130;
-- - Gilneas (38-60, mostly the low 40s): Feralas, skill 205, without the
--   Feralas Ahi;
-- - Moonwhisper Coast (52-60): Winterspring, skill 330.
-- The subzones fall back to their zone's rows.
DELETE FROM `fishing_loot_template` WHERE `entry` IN (5561, 5581, 5602, 5179, 5642);
REPLACE INTO `fishing_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `patch_min`, `patch_max`)
SELECT `z`.`entry`, `f`.`item`, `f`.`ChanceOrQuestChance`, `f`.`groupid`, `f`.`mincountOrRef`, `f`.`maxcount`, `f`.`condition_id`, `f`.`patch_min`, `f`.`patch_max`
FROM `fishing_loot_template` `f`
JOIN (SELECT 5561 AS `entry`, 45 AS `donor` UNION ALL SELECT 5581, 45 UNION ALL SELECT 5602, 45
      UNION ALL SELECT 5179, 357 UNION ALL SELECT 5642, 618) `z` ON `z`.`donor` = `f`.`entry`
WHERE `f`.`ChanceOrQuestChance` >= 0;
DELETE FROM `skill_fishing_base_level` WHERE `entry` IN (5561, 5581, 5602, 5179, 5642);
REPLACE INTO `skill_fishing_base_level` (`entry`, `skill`) VALUES
(5561, 130), (5581, 130), (5602, 130), (5179, 205), (5642, 330);

-- ==============================================
-- FILE: t1181_20261214105502_onu_is_meditating_one_quest_at_a_time.sql
-- ==============================================
-- Onu is meditating: one quest at a time
-- Thorsten42/vmangos (tortoise-1181), migration 20261214105502_world.
-- Onu (3616) offers two quests named "Onu is meditating", which hand out
-- another Phial of Scrying: 961 while The Master's Glaive (944) is active,
-- 960 after it until The Twilight Camp (949) is done. Turtle's world has
-- 960 on Onu without those limits, so he offers it to everyone at any time
-- and both at once during 944. Values from VMaNGOS migration
-- 20201211155325, which Turtle's world took only in part.
UPDATE `quest_template` SET `SpecialFlags` = 1, `RequiredCondition` = 949, `PrevQuestId` = 944, `OfferRewardText` = 'I am meditating on your task, $N.  Meditating on reasons why the Twilight\'s Hammer and naga are here.$B$BWhen you are ready, use the phial of scrying to create a scrying bowl.  Then, contact me through the bowl.$B$BIf you have lost your phial of scrying, then here is another.' WHERE `entry` = 960;

-- ==============================================
-- FILE: t1181_20261214125411_tortoisewow_kalimdor_s_clock_runs_twelve_hours_a.sql
-- ==============================================
-- TortoiseWoW: Kalimdor's clock runs twelve hours ahead
-- Thorsten42/vmangos (tortoise-1181), migration 20261214125411_world.
-- TortoiseWoW's per-map clock: seconds a map's time is ahead of the realm's,
-- for the time the client shows there and CONDITION_LOCAL_TIME. Kalimdor
-- runs twelve hours ahead (Turtle's only offset; a dump built since copies
-- the column from Turtle's world).
ALTER TABLE `map_template` ADD COLUMN IF NOT EXISTS `time_offset` int(11) NOT NULL DEFAULT 0 COMMENT 'seconds' AFTER `script_name`;
UPDATE `map_template` SET `time_offset`=43200 WHERE `entry`=1;

-- ==============================================
-- FILE: t1181_20261216140552_fishing_levels_for_tel_abim_and_five_more_zones_.sql
-- ==============================================
-- Fishing levels for Tel'Abim and five more zones, sea fish on Moonwhisper Coast
-- Thorsten42/vmangos (tortoise-1181), migration 20261216140552_world.
-- Six more zones have no fishing skill level in TortoiseWoW's world, so any
-- skill caught something on every cast there, and every cast logged that the
-- area is not defined. The levels are the ones UpsetLobster read from the
-- 1.18.1 database pages ("Fishing skill required"):
-- - Blackrock Mountain, Gillijim's Isle and Lapidis Isle: 205;
-- - Tel'Abim, The Great Sea and North Sea: 330.
DELETE FROM `skill_fishing_base_level` WHERE `entry` IN (25, 408, 409, 5121, 214, 5027);
REPLACE INTO `skill_fishing_base_level` (`entry`, `skill`) VALUES
(25, 205), (408, 205), (409, 205), (5121, 330), (214, 330), (5027, 330);

-- The Great Sea and North Sea have no fishing loot either. Until Turtle's
-- own tables are known, both fish like Azshara's sea.
DELETE FROM `fishing_loot_template` WHERE `entry` IN (214, 5027);
REPLACE INTO `fishing_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `patch_min`, `patch_max`)
SELECT `z`.`entry`, `f`.`item`, `f`.`ChanceOrQuestChance`, `f`.`groupid`, `f`.`mincountOrRef`, `f`.`maxcount`, `f`.`condition_id`, `f`.`patch_min`, `f`.`patch_max`
FROM `fishing_loot_template` `f`
JOIN (SELECT 214 AS `entry` UNION ALL SELECT 5027) `z`
WHERE `f`.`entry` = 16 AND `f`.`ChanceOrQuestChance` >= 0;

-- ==============================================
-- FILE: t1181_20261216141831_fishing_levels_for_tel_abim_and_five_more_zones_.sql
-- ==============================================
-- Fishing levels for Tel'Abim and five more zones, sea fish on Moonwhisper Coast
-- Thorsten42/vmangos (tortoise-1181), migration 20261216141831_world.
-- Moonwhisper Coast fished like Winterspring, a lake. It is the coast north
-- of Azshara, and Turtle spawned Azshara's kinds of fishing pools along it
-- (Oily Blackmouth, Firefin Snapper, Stonescale Eel, wreckage), so the zone
-- now fishes like Azshara's sea, as UpsetLobster's realm does. The skill
-- level stays 330. Shimmerstar Lake, the zone's inland lake, keeps the
-- Winterspring fish as a subzone of its own.
DELETE FROM `fishing_loot_template` WHERE `entry` = 5650;
REPLACE INTO `fishing_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `patch_min`, `patch_max`)
SELECT 5650, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `patch_min`, `patch_max`
FROM `fishing_loot_template` WHERE `entry` = 618 AND `ChanceOrQuestChance` >= 0;
DELETE FROM `skill_fishing_base_level` WHERE `entry` = 5650;
REPLACE INTO `skill_fishing_base_level` (`entry`, `skill`) VALUES (5650, 330);

DELETE FROM `fishing_loot_template` WHERE `entry` = 5642;
REPLACE INTO `fishing_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `patch_min`, `patch_max`)
SELECT 5642, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `patch_min`, `patch_max`
FROM `fishing_loot_template` WHERE `entry` = 16 AND `ChanceOrQuestChance` >= 0;

-- ==============================================
-- FILE: t1181_20261218110000_stable_masters_in_northwind_the_grim_reaches_and.sql
-- ==============================================
-- Stable masters in Northwind, the Grim Reaches and Moonwhisper Coast open their stables
-- Thorsten42/vmangos (tortoise-1181), migration 20261218110000_world.
-- Four stable masters of Turtle's new zones have no NPC flag at all, so a
-- hunter cannot open their stables (nor talk to them): Leander Hering
-- (Ambershire, Northwind), Farwyn Barleynight (Dun Kithas, Grim Reaches),
-- Badel Wildlance (Narvalis Point) and Hula Swiftmane (Moonhoof Village, both
-- Moonwhisper Coast). They get the stable master flag (8192) that every other
-- stable master of Turtle's has; none of them has a gossip menu.
UPDATE `creature_template` SET `npc_flags` = `npc_flags` | 8192
WHERE `entry` IN (62161, 62401, 62909, 63058);

-- ==============================================
-- FILE: t1181_20261219200000_loot_rare_world_drops_no_longer_fall_from_every_.sql
-- ==============================================
-- Loot: rare world drops no longer fall from every kill
-- Thorsten42/vmangos (tortoise-1181), migration 20261219200000_world.
-- Rare items that drop from every kill, second form: TortoiseWoW's loot
-- rebuild (20260511053220_world.sql) also kept some world-drop groups as a
-- reference of their own (901185, 901303: the ten level 50 rares; 901175: the
-- Dire Maul class books and Foror's Compendium) whose items share 100%, and
-- rolls that reference at 100% where the base data rolled it at 0.01% to 2%.
-- A Diseased Wolf drops one of the ten blues with every kill. Each reference
-- gets the chance back that VMaNGOS's world has for the same group on the same
-- creature (30105 and 30322 there). Onyxia keeps her 100%: VMaNGOS has it too.
-- TortoiseWoW issue #484; found again in herzeleid1337's fork (1992010).
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.01 WHERE `entry` = 1817 AND `item` = 901185 AND `mincountOrRef` = -901185 AND `ChanceOrQuestChance` = 100; -- Diseased Wolf
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.01 WHERE `entry` = 9879 AND `item` = 901185 AND `mincountOrRef` = -901185 AND `ChanceOrQuestChance` = 100; -- Entropic Horror
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.025 WHERE `entry` = 7135 AND `item` = 901185 AND `mincountOrRef` = -901185 AND `ChanceOrQuestChance` = 100; -- Infernal Bodyguard
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 2 WHERE `entry` = 11490 AND `item` = 901175 AND `mincountOrRef` = -901175 AND `ChanceOrQuestChance` = 100; -- Zevrim Thornhoof
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 2 WHERE `entry` = 13280 AND `item` = 901175 AND `mincountOrRef` = -901175 AND `ChanceOrQuestChance` = 100; -- Hydrospawn
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 2 WHERE `entry` = 14354 AND `item` = 901175 AND `mincountOrRef` = -901175 AND `ChanceOrQuestChance` = 100; -- Pusillin
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = 0.05 WHERE `entry` = 11583 AND `item` = 901303 AND `mincountOrRef` = -901303 AND `ChanceOrQuestChance` = 100; -- Nefarian

-- ==============================================
-- FILE: t1181_20261219200100_loch_modan_91_spawns_tortoisewow_s_grim_reaches_.sql
-- ==============================================
-- Loch Modan: 91 spawns TortoiseWoW's Grim Reaches update deleted come back
-- Thorsten42/vmangos (tortoise-1181), migration 20261219200100_world.
-- 91 spawns of Loch Modan that TortoiseWoW's world lost: the Stonesplinter
-- troggs of Ironband's Excavation Site with Boss Galgosh and Magosh, the
-- troggs on the island in the Loch, and the kobolds of the Silver Stream Mine
-- and its hills. TortoiseWoW's Grim Reaches update (20260513233443_world.sql)
-- deleted 293 Loch Modan spawns with the zone's old ones, and a later update
-- brought back only a part. The rows are VMaNGOS's own, with its guids, its
-- later position corrections and the four patrol paths; the 26 casters among
-- them start with full mana, as the core asks of a creature that regenerates.
-- TortoiseWoW issues #554 and #579; found by aloofbit (fix/loch-modan-spawns).
INSERT IGNORE INTO `creature` (`guid`, `id`, `id2`, `id3`, `id4`, `id5`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`, `visibility_mod`, `patch_min`, `patch_max`) VALUES
(8398, 1176, 1202, 0, 0, 0, 0, -4944.64, -3014.24, 328.92, 5.39307, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(8670, 1176, 1202, 0, 0, 0, 0, -4941.14, -3014.38, 328.43, 3.94444, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(8705, 1164, 1197, 0, 0, 0, 0, -4926.93, -3443.27, 308.106, 0, 300, 300, 2, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8719, 1164, 1197, 0, 0, 0, 0, -4930.67, -3433.89, 306.905, 3.79954, 300, 300, 2, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8813, 1164, 1197, 0, 0, 0, 0, -4921.13, -3425.57, 304.782, 5.09156, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8830, 1164, 1197, 0, 0, 0, 0, -4907.48, -3458.91, 304.411, 5.49455, 300, 300, 3, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8831, 1164, 1197, 0, 0, 0, 0, -4888.36, -3432.79, 303.619, 4.20377, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8833, 1164, 1197, 0, 0, 0, 0, -4965.43, -3487.44, 306.511, 5.97182, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8834, 1164, 1197, 0, 0, 0, 0, -4948.27, -3482.3, 309.246, 0.706451, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8835, 1164, 1197, 0, 0, 0, 0, -4973.42, -3497.37, 305.514, 3.14159, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8838, 1164, 1197, 0, 0, 0, 0, -4978.94, -3494.52, 305.486, 5.25344, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8839, 1164, 1197, 0, 0, 0, 0, -4984.19, -3498.63, 304.627, 2.19064, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8841, 1164, 1197, 0, 0, 0, 0, -4948.08, -3446.67, 311.698, 0.0807142, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8843, 1164, 1197, 0, 0, 0, 0, -4987.33, -3484.19, 305.565, 5.35816, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8848, 1164, 1197, 0, 0, 0, 0, -4983.01, -3451.66, 303.11, 4.49438, 300, 300, 10, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8853, 1164, 1197, 0, 0, 0, 0, -4942.25, -3432.56, 309.054, 2.22332, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8854, 1164, 1197, 0, 0, 0, 0, -4937.5, -3420.83, 304.898, 2.53821, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8859, 1165, 1167, 1393, 0, 0, 0, -5697.53, -3869.47, 331.662, 4.13643, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8860, 1165, 1167, 1393, 0, 0, 0, -5702.59, -3869.02, 331.645, 5.20108, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8880, 1165, 1167, 1393, 0, 0, 0, -5702.67, -3898.59, 328.454, 2.98451, 300, 300, 0, 100, 100, 2, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8881, 1165, 1167, 1393, 0, 0, 0, -5710.49, -3923.7, 345.97, 0.349066, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8882, 1165, 1167, 1393, 0, 0, 0, -5703.36, -3927.25, 347.21, 1.71042, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8883, 1165, 1167, 1393, 0, 0, 0, -5702.33, -3903.39, 329.172, 2.37951, 300, 300, 2, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8885, 1165, 1167, 1393, 0, 0, 0, -5639.52, -3876.94, 328.173, 6.24308, 300, 300, 2, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8886, 1165, 1167, 1393, 0, 0, 0, -5572.51, -3875.15, 327.93, 3.66519, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8888, 1165, 1167, 1393, 0, 0, 0, -5590.77, -3941.31, 325.722, 2.40855, 300, 300, 3, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8889, 1165, 1167, 1393, 0, 0, 0, -5578.88, -3914.01, 330.469, 3.35814, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8890, 1165, 1167, 1393, 0, 0, 0, -5591.12, -3893.31, 329.295, 0.10472, 300, 300, 3, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8932, 1164, 1197, 0, 0, 0, 0, -4983.78, -3515.88, 301.373, 1.37228, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(8944, 1163, 1166, 0, 0, 0, 0, -6021.62, -2764.05, 410.318, 5.46288, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Skullthumper */,
(8945, 1176, 1202, 0, 0, 0, 0, -4944.1, -3018.56, 328.308, 0.88845, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(8951, 1176, 1202, 0, 0, 0, 0, -4937.69, -3023.38, 326.916, 3.63028, 300, 300, 5, 100, 0, 1, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(8954, 1165, 1167, 1393, 0, 0, 0, -5656.39, -3947.77, 319.839, 2.37365, 300, 300, 3, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8955, 1165, 1167, 1393, 0, 0, 0, -5669.92, -3948.64, 319.831, 5.32325, 300, 300, 3, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8956, 1165, 1167, 1393, 0, 0, 0, -5679.24, -3942.09, 325.242, 2.49582, 300, 300, 3, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8957, 1165, 1167, 1393, 0, 0, 0, -5640.41, -3926.52, 324.876, 5.41248, 300, 300, 3, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8977, 1165, 1167, 1393, 0, 0, 0, -5723.6, -3907.66, 322.167, 4.72984, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8979, 1165, 1167, 1393, 0, 0, 0, -5701.61, -3950.38, 327.559, 5.03043, 300, 300, 3, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8980, 1165, 1167, 1393, 0, 0, 0, -5748.18, -3957.81, 324.184, 0, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8982, 1165, 1167, 1393, 0, 0, 0, -5716.1, -3996.91, 330.267, 3.66477, 300, 300, 2, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8985, 1165, 1167, 1393, 0, 0, 0, -5742.98, -3987.34, 329.758, 2.65743, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8987, 1172, 1173, 0, 0, 0, 0, -4872.63, -3076.58, 317.647, 1.0277, 300, 300, 10, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(8988, 1165, 1167, 1393, 0, 0, 0, -5668.78, -3992.98, 326.047, 1.67066, 300, 300, 0, 100, 100, 2, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8989, 1165, 1167, 1393, 0, 0, 0, -5678.14, -3994.95, 327.453, 2.13359, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8991, 1172, 1173, 0, 0, 0, 0, -4963.79, -3026.27, 330.502, 3.77455, 300, 300, 5, 100, 0, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(8993, 1165, 1167, 1393, 0, 0, 0, -5727.37, -3928.48, 318.979, 3.05433, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8994, 1165, 1167, 1393, 0, 0, 0, -5652.04, -3897.33, 322.784, 1.11157, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(8996, 1165, 1167, 1393, 0, 0, 0, -5748.5, -3970.06, 326.133, 4.34239, 300, 300, 3, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(9001, 1165, 1167, 1393, 0, 0, 0, -5651.75, -3899.96, 322.93, 4.5754, 300, 300, 0, 100, 100, 2, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(9007, 1165, 1167, 1393, 0, 0, 0, -5583.34, -3849.97, 324.309, 2.16602, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Stonesplinter Geomancer */,
(9029, 1398, 0, 0, 0, 0, 0, -5700.31, -3871.31, 331.594, 4.64258, 19800, 19800, 5, 100, 0, 1, 0, 0, 0, 10) /* Boss Galgosh */,
(9066, 1172, 1173, 0, 0, 0, 0, -4749.98, -3049.89, 309.84, 0.457527, 300, 300, 10, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9077, 1164, 1197, 0, 0, 0, 0, -6071.49, -3028.8, 401.674, 0.645772, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Stonesplinter Bonesnapper */,
(9089, 1172, 1173, 0, 0, 0, 0, -4909.39, -3059.63, 318.172, 3.81279, 300, 300, 10, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9096, 1172, 1173, 0, 0, 0, 0, -5250.22, -2748.44, 350.905, 5.33417, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9104, 1172, 1173, 0, 0, 0, 0, -5250.52, -2731.25, 348.862, 0.587931, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9108, 1172, 1173, 0, 0, 0, 0, -5030.43, -3014.49, 330.606, 3.33267, 300, 300, 10, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9152, 1172, 1173, 0, 0, 0, 0, -4824.12, -3002.2, 317.248, 1.74943, 300, 300, 3, 100, 0, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9178, 1399, 0, 0, 0, 0, 0, -5708.75, -3927.99, 347.076, 0.942478, 19800, 19800, 5, 100, 100, 1, 0, 0, 0, 10) /* Magosh */,
(9208, 1178, 1179, 1181, 0, 0, 0, -5082.26, -4080.96, 311.608, 1.07957, 300, 300, 10, 100, 100, 1, 0, 0, 0, 10) /* Mo'grosh Ogre */,
(9231, 1172, 1173, 0, 0, 0, 0, -4949.72, -3083.95, 314.532, 4.60378, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9232, 1172, 1173, 0, 0, 0, 0, -4916.9, -3107.57, 321.002, 3.19499, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9234, 1172, 1173, 0, 0, 0, 0, -4960.75, -3053.7, 325.869, 4.0141, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9235, 1172, 1173, 0, 0, 0, 0, -4991.56, -3042.33, 326.521, 2.21588, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9238, 1172, 1173, 0, 0, 0, 0, -4985.68, -3014.22, 334.093, 4.39272, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9286, 1172, 1173, 0, 0, 0, 0, -5117.31, -2651.05, 333.796, 0, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9293, 1176, 1202, 0, 0, 0, 0, -4793.43, -2981.48, 323.409, 1.5708, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(9296, 1172, 1173, 0, 0, 0, 0, -4948, -2998.16, 343.712, 6.24414, 300, 300, 0, 100, 0, 2, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9297, 1176, 1202, 0, 0, 0, 0, -4802.39, -2971.73, 321.723, 3.29461, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(9298, 1176, 1202, 0, 0, 0, 0, -4787.6, -2966.72, 322.022, 0.077542, 300, 300, 3, 100, 0, 1, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(9299, 1176, 1202, 0, 0, 0, 0, -4780.72, -2974.3, 322.913, 6.16999, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(9301, 1176, 1202, 0, 0, 0, 0, -4801.65, -2964.45, 321.83, 5.72468, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(9302, 1176, 1202, 0, 0, 0, 0, -4919.13, -2995.94, 332.209, 3.9968, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(9303, 1172, 1173, 0, 0, 0, 0, -4771.95, -2973.05, 321.272, 4.39453, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9304, 1172, 1173, 0, 0, 0, 0, -4979.77, -2982.26, 347.959, 3.72959, 300, 300, 3, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9306, 1176, 1202, 0, 0, 0, 0, -4725.19, -3082.21, 307.571, 2.44224, 300, 300, 5, 100, 0, 1, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(9307, 1176, 1202, 0, 0, 0, 0, -4791.95, -3028.05, 302.162, 0.575959, 300, 300, 5, 100, 0, 1, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(9309, 1176, 1202, 0, 0, 0, 0, -4714.69, -3091.47, 307.43, 2.49346, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(9310, 1176, 1202, 0, 0, 0, 0, -4789.48, -3023.86, 301.603, 4.60767, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(9314, 1176, 1202, 0, 0, 0, 0, -4709.32, -3077.75, 309.233, 2.48772, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Forager */,
(9330, 1172, 1173, 0, 0, 0, 0, -5012.29, -2637.54, 326.401, 1.03891, 300, 300, 5, 100, 0, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9331, 1172, 1173, 0, 0, 0, 0, -5016.86, -2616.37, 331.446, 0, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9338, 1172, 1173, 0, 0, 0, 0, -4967.21, -2646.91, 331.664, 0.271854, 300, 300, 2, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9343, 1172, 1173, 0, 0, 0, 0, -5033.7, -2674.35, 319.349, 4.15388, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9348, 1172, 1173, 0, 0, 0, 0, -5049.4, -2648.89, 326.651, 0, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9349, 1172, 1173, 0, 0, 0, 0, -5083.36, -2684.34, 335.893, 0, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9350, 1172, 1173, 0, 0, 0, 0, -5043.02, -2679.03, 319.376, 6.16101, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9351, 1172, 1173, 0, 0, 0, 0, -5039.53, -2674.9, 319.4, 5.23599, 300, 300, 0, 100, 100, 0, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9352, 1172, 1173, 0, 0, 0, 0, -5083.45, -2750.25, 337.7, 2.61587, 300, 300, 10, 100, 0, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9353, 1172, 1173, 0, 0, 0, 0, -5032.69, -2680.43, 319.468, 2.80998, 300, 300, 0, 100, 0, 0, 0, 0, 0, 10) /* Tunnel Rat Vermin */,
(9356, 1172, 1173, 0, 0, 0, 0, -5016.45, -2683.57, 323.994, 0, 300, 300, 5, 100, 100, 1, 0, 0, 0, 10) /* Tunnel Rat Vermin */;

INSERT IGNORE INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`) VALUES
(8880, 1, -5703.52, -3897.29, 328.294, 0, 0, 0, 0),
(8880, 2, -5703.36, -3894.39, 329.129, 0, 0, 0, 0),
(8880, 3, -5701.95, -3881.83, 331.257, 0, 0, 0, 0),
(8880, 4, -5702.98, -3896.73, 328.409, 0, 0, 0, 0),
(8880, 5, -5711.47, -3901.45, 326.625, 0, 0, 0, 0),
(8880, 6, -5719.42, -3907, 322.179, 0, 0, 0, 0),
(8880, 7, -5723.74, -3911.06, 322.103, 0, 0, 0, 0),
(8880, 8, -5730.81, -3915.64, 322.072, 0, 0, 0, 0),
(8880, 9, -5730.82, -3922.35, 317.824, 0, 0, 0, 0),
(8880, 10, -5730.17, -3915.38, 322.12, 0, 0, 0, 0),
(8880, 11, -5726.58, -3911.59, 322.148, 0, 0, 0, 0),
(8880, 12, -5719.82, -3907.02, 322.124, 0, 0, 0, 0),
(8880, 13, -5710.98, -3901.74, 326.723, 0, 0, 0, 0),
(8988, 1, -5669.22, -3993.59, 326.198, 0, 0, 0, 0),
(8988, 2, -5668.54, -3985.14, 325.227, 0, 0, 0, 0),
(8988, 3, -5668.41, -3975.16, 323.487, 0, 0, 0, 0),
(8988, 4, -5668.13, -3966.5, 320.754, 0, 0, 0, 0),
(8988, 5, -5667.58, -3956.09, 319.609, 0, 0, 0, 0),
(8988, 6, -5667.11, -3945.56, 319.609, 0, 0, 0, 0),
(8988, 7, -5669.62, -3937.75, 324.623, 0, 0, 0, 0),
(8988, 8, -5668.35, -3945.58, 319.606, 0, 0, 0, 0),
(8988, 9, -5667.65, -3956.12, 319.608, 0, 0, 0, 0),
(8988, 10, -5668.93, -3966.45, 320.753, 0, 0, 0, 0),
(8988, 11, -5668.53, -3976.45, 323.395, 0, 0, 0, 0),
(8988, 12, -5669.16, -3984.7, 325.321, 0, 0, 0, 0),
(9001, 1, -5650.79, -3897.21, 322.9, 0, 0, 0, 0),
(9001, 2, -5650.23, -3889.39, 322.711, 0, 0, 0, 0),
(9001, 3, -5649.47, -3874.46, 321.882, 0, 0, 0, 0),
(9001, 4, -5648.43, -3855.44, 320.914, 0, 0, 0, 0),
(9001, 5, -5649.98, -3880.01, 322.413, 0, 0, 0, 0),
(9001, 6, -5650.39, -3897.93, 322.884, 0, 0, 0, 0),
(9001, 7, -5649.13, -3904.53, 322.859, 0, 0, 0, 0),
(9001, 8, -5641.76, -3924.1, 324.404, 0, 0, 0, 0),
(9001, 9, -5650.04, -3904.89, 323.005, 0, 0, 0, 0),
(9296, 1, -4949.16, -2998.01, 344.444, 0, 0, 0, 0),
(9296, 2, -4943.57, -2997.72, 342.574, 0, 0, 0, 0),
(9296, 3, -4936.51, -2997.12, 338.424, 0, 0, 0, 0),
(9296, 4, -4932.05, -2996.77, 336.772, 0, 0, 0, 0),
(9296, 5, -4925.72, -2997.35, 333.616, 0, 0, 0, 0),
(9296, 6, -4922.83, -3002.15, 330.406, 0, 0, 0, 0),
(9296, 7, -4927.37, -3006.6, 328.894, 0, 0, 0, 0),
(9296, 8, -4923.84, -3003.84, 329.685, 0, 0, 0, 0),
(9296, 9, -4920.83, -2996.81, 331.624, 0, 0, 0, 0),
(9296, 10, -4926.62, -2995.36, 334.889, 0, 0, 0, 0),
(9296, 11, -4934.09, -2997.24, 337.454, 0, 0, 0, 0),
(9296, 12, -4940.4, -2997.71, 340.403, 0, 0, 0, 0),
(9296, 13, -4949.81, -2997.58, 345.003, 0, 0, 0, 0),
(9296, 14, -4957.51, -2996.39, 347.401, 0, 0, 0, 0),
(9296, 15, -4963.75, -2993.9, 347.431, 0, 0, 0, 0),
(9296, 16, -4968.34, -2989.5, 347.083, 0, 0, 0, 0),
(9296, 17, -4962.86, -2992.67, 347, 0, 0, 0, 0),
(9296, 18, -4957.82, -2996.76, 347.257, 0, 0, 0, 0),
(9296, 19, -4951.73, -2998.51, 345.413, 0, 0, 0, 0);

-- ==============================================
-- FILE: t1181_20261219200200_zalsu_the_wanderer_the_withered_cross_and_moonfe.sql
-- ==============================================
-- Zalsu the Wanderer, the Withered Cross and Moonfeather get their spawns
-- Thorsten42/vmangos (tortoise-1181), migration 20261219200200_world.
-- Three spawns the 1.18.1 world lost. TortoiseWoW's world has their
-- templates and quests, but no spawn:
-- - Zalsu the Wanderer (62726) starts and ends The Farraki Ancient (41811).
--   He wanders by a pool in Tanaris.
-- - The Withered Cross (2020241) ends After All This Time (41859), at the
--   graves west of the Fargodeep Mine in Elwynn Forest.
-- - Moonfeather (61789), a rare of the Thalassian Highlands, has two spawn
--   points in The Farstride; a pool keeps one of them alive at a time.
-- The positions and respawn times are those of the original server as
-- pfQuest-turtle's database has them (Zalsu 38.9, 34.4 in Tanaris; the cross
-- 39.0, 91.2 in Elwynn Forest; Moonfeather 26.5, 58.4 and 35.3, 48.2 in the
-- Thalassian Highlands), converted with the client's WorldMapArea.dbc. The
-- heights are the server's terrain; the facings are herzeleid1337's.
-- TortoiseWoW issues #664 (Thaldran), #673 (Thaldran) and #572 (Cellial);
-- herzeleid1337's fork has the same three (fd7eec0, a42a778).
INSERT IGNORE INTO `creature` (`guid`, `id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `movement_type`) VALUES
(2598101, 62726, 1, -7457.4, -2902.8, 8.7906, 3.45544, 300, 300, 5, 1), -- Zalsu the Wanderer
(2598102, 61789, 0, 3748.4, -1821.7, 8.444, 0.018766, 7300, 7300, 10, 1), -- Moonfeather
(2598103, 61789, 0, 3958.6, -2092.9, 7.1318, 0.018766, 10000, 10000, 10, 1); -- Moonfeather

-- (Pool 43525 here: the next free pool id in the range the core reads; the port uses 61789.)
INSERT IGNORE INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(43525, 1, 'Moonfeather');
INSERT IGNORE INTO `pool_creature` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(2598102, 43525, 0, 'Moonfeather'),
(2598103, 43525, 0, 'Moonfeather');

INSERT IGNORE INTO `gameobject` (`guid`, `id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecsmin`, `spawntimesecsmax`, `animprogress`, `state`) VALUES
(5039001, 2020241, 0, -10050.5, 181.8, 28.0587, 2.24407, 0, 0, 0.900985, 0.43385, 300, 300, 100, 1); -- Withered Cross

-- ==============================================
-- FILE: t1181_20261219200300_no_mercy_for_the_wicked_the_shadowforge_cage_hol.sql
-- ==============================================
-- No Mercy For The Wicked: the Shadowforge Cage holds a High Elf Refugee and counts for the quest
-- Thorsten42/vmangos (tortoise-1181), migration 20261219200300_world.
-- No Mercy For The Wicked (41906): a High Elf Refugee (80209) stands in the
-- Shadowforge Cage (3000203) at the Dark Iron camp east of the Farstrider
-- Lodge. go_shadowforge_cage lets the refugee out and counts the cage for the
-- quest. The spawn is back 25 seconds after it left, when the cage closes.
-- TortoiseWoW issue #556 (Dryfree; Michael Serajnik's video of the original);
-- the spawn point is herzeleid1337's (1992010), the height the terrain's.
INSERT IGNORE INTO `creature` (`guid`, `id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `movement_type`) VALUES
(2598104, 80209, 0, -5887.58, -4132.51, 388.694, 0.246151, 25, 25, 0, 0); -- High Elf Refugee

-- ==============================================
-- FILE: t1181_20261219200400_nine_trainers_who_taught_nothing_teach_again.sql
-- ==============================================
-- Nine trainers who taught nothing teach again
-- Thorsten42/vmangos (tortoise-1181), migration 20261219200400_world.
-- Trainers of the new zones that teach nothing. TortoiseWoW's zone updates
-- for the Grim Reaches and Moonwhisper Coast took the trainer flag (16) from
-- five class trainers and added two more without it, and its trainer rebuild
-- (20260508064255_world.sql) left two without a list:
-- - Ragnaz (62428), Mhulf Nighthorn (62976), Sprite of Aessina (63075), Ortak
--   Runetotem (63084) and Ornak Starstrider (63097) get the flag and their
--   own lists back. TortoiseWoW's world still has those lists; the dump build
--   drops the list of a creature without the flag, as the core ignores it.
-- - Elder Krasheen (62863) gets the flag and the list every full mage trainer
--   shares (Archmage Shymm's), Twinkie Boomstick (80856) the list of the
--   low-level hunter trainers (Grif Wildheart's).
-- - Horsekeeper Geringt (62183) gets the flag and the riding list of the
--   other horse riding trainers (trainer template 1).
-- - Mayten Boomrifle (80105) teaches Mail at level 40 like the other hunter
--   trainers.
-- All as Capybara Paradise has them, a mirror of the original 1.18.1 world.
-- Ported from Michael Serajnik's TortoiseWoW fork (mserajnik/tortoise-wow,
-- pre-hardfork) 1983056 and 46aecdc.
UPDATE `creature_template` SET `npc_flags` = `npc_flags` | 16 WHERE `entry` IN (62183, 62428, 62863, 62976, 63075, 63084, 63097);
UPDATE `creature_template` SET `trainer_id` = 1 WHERE `entry` = 62183 AND `trainer_id` = 0;

INSERT IGNORE INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`, `build_min`, `build_max`)
SELECT 62863, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`, `build_min`, `build_max` FROM `npc_trainer` WHERE `entry` = 3047;
INSERT IGNORE INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`, `build_min`, `build_max`)
SELECT 80856, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`, `build_min`, `build_max` FROM `npc_trainer` WHERE `entry` = 1231;
INSERT IGNORE INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`, `build_min`, `build_max`)
SELECT 80105, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`, `build_min`, `build_max` FROM `npc_trainer` WHERE `entry` = 1231 AND `spell` = 8738;

-- Ragnaz, warrior (104 spells), TortoiseWoW's rows
INSERT IGNORE INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`) VALUES
(62428, 797, 4000, 0, 0, 20), (62428, 798, 10000, 0, 0, 26), (62428, 1055, 11000, 0, 0, 28), (62428, 1065, 1500, 0, 0, 14), (62428, 1229, 100, 0, 0, 6), (62428, 1343, 100, 0, 0, 6),
(62428, 1344, 3000, 0, 0, 18), (62428, 1423, 100, 0, 0, 4), (62428, 1424, 1100, 0, 0, 10), (62428, 1482, 1200, 0, 0, 54), (62428, 1606, 200, 0, 0, 8), (62428, 1607, 2000, 0, 0, 16),
(62428, 1610, 8000, 0, 0, 24), (62428, 1611, 14000, 0, 0, 32), (62428, 1646, 3000, 0, 0, 18), (62428, 1675, 1000, 0, 0, 12), (62428, 1676, 14000, 0, 0, 32), (62428, 1677, 54000, 0, 0, 52),
(62428, 1685, 18000, 0, 0, 36), (62428, 1716, 200, 0, 0, 8), (62428, 1722, 42000, 0, 0, 50), (62428, 1738, 100, 0, 0, 4), (62428, 2570, 2000, 0, 0, 16), (62428, 2688, 600, 0, 0, 10),
(62428, 3128, 200, 0, 0, 8), (62428, 3433, 12000, 0, 0, 30), (62428, 3434, 22000, 0, 0, 40), (62428, 3435, 42000, 0, 0, 50), (62428, 5243, 1000, 0, 0, 12), (62428, 5247, 6000, 0, 0, 20),
(62428, 5283, 8000, 0, 0, 24), (62428, 6158, 22000, 0, 0, 40), (62428, 6176, 14000, 0, 0, 32), (62428, 6177, 22000, 0, 0, 40), (62428, 6180, 10000, 0, 0, 26), (62428, 6191, 8000, 0, 0, 24),
(62428, 6193, 6000, 0, 0, 22), (62428, 6543, 14000, 0, 0, 32), (62428, 6549, 600, 0, 0, 10), (62428, 6550, 4000, 0, 0, 20), (62428, 6551, 12000, 0, 0, 30), (62428, 6553, 2000, 0, 0, 38),
(62428, 6573, 1500, 0, 0, 14), (62428, 6575, 8000, 0, 0, 24), (62428, 6674, 10, 0, 0, 1), (62428, 7109, 22000, 0, 0, 0), (62428, 7374, 14000, 0, 0, 32), (62428, 7375, 56000, 0, 0, 54),
(62428, 7380, 16000, 0, 0, 34), (62428, 7382, 2000, 0, 0, 16), (62428, 7385, 1000, 0, 0, 12), (62428, 7401, 10000, 0, 0, 26), (62428, 7403, 18000, 0, 0, 36), (62428, 7406, 6000, 0, 0, 22),
(62428, 7889, 11000, 0, 0, 28), (62428, 8206, 11000, 0, 0, 28), (62428, 8207, 20000, 0, 0, 38), (62428, 8381, 16000, 0, 0, 34), (62428, 8821, 20000, 0, 0, 54), (62428, 11552, 32000, 0, 0, 42),
(62428, 11553, 54000, 0, 0, 52), (62428, 11557, 16000, 0, 0, 34), (62428, 11558, 34000, 0, 0, 44), (62428, 11559, 56000, 0, 0, 54), (62428, 11570, 40000, 0, 0, 48), (62428, 11571, 58000, 0, 0, 56),
(62428, 11575, 22000, 0, 0, 40), (62428, 11576, 42000, 0, 0, 50), (62428, 11577, 62000, 0, 0, 60), (62428, 11579, 36000, 0, 0, 46), (62428, 11582, 40000, 0, 0, 48), (62428, 11583, 60000, 0, 0, 58),
(62428, 11586, 34000, 0, 0, 44), (62428, 11587, 62000, 0, 0, 60), (62428, 11598, 36000, 0, 0, 46), (62428, 11599, 60000, 0, 0, 58), (62428, 11602, 34000, 0, 0, 44), (62428, 11603, 56000, 0, 0, 54),
(62428, 11606, 36000, 0, 0, 54), (62428, 11607, 56000, 0, 0, 54), (62428, 18556, 14000, 0, 0, 32), (62428, 20561, 36000, 0, 0, 46), (62428, 20562, 58000, 0, 0, 56), (62428, 20571, 62000, 0, 0, 60),
(62428, 20621, 32000, 0, 0, 42), (62428, 20622, 54000, 0, 0, 52), (62428, 20703, 40000, 0, 0, 48), (62428, 20704, 58000, 0, 0, 56), (62428, 20724, 4000, 0, 0, 20), (62428, 21555, 200, 0, 0, 48),
(62428, 21557, 2800, 0, 0, 54), (62428, 21558, 3100, 0, 0, 60), (62428, 23898, 2000, 0, 0, 48), (62428, 23899, 2800, 0, 0, 54), (62428, 23900, 3100, 0, 0, 60), (62428, 23926, 200, 0, 0, 38),
(62428, 23927, 2800, 0, 0, 46), (62428, 23928, 3100, 0, 0, 54), (62428, 47277, 2200, 0, 0, 60), (62428, 47294, 36000, 0, 0, 54), (62428, 47340, 400, 0, 0, 10), (62428, 51603, 28000, 0, 0, 48),
(62428, 51604, 36000, 0, 0, 54), (62428, 51605, 50000, 0, 0, 60);
-- Mhulf Nighthorn, priest (176 spells), TortoiseWoW's rows
INSERT IGNORE INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`) VALUES
(62976, 1252, 800, 0, 0, 12), (62976, 1253, 10000, 0, 0, 30), (62976, 1254, 18000, 0, 0, 40), (62976, 1255, 10, 0, 0, 1), (62976, 1256, 800, 0, 0, 12), (62976, 1257, 5000, 0, 0, 24),
(62976, 1258, 100, 0, 0, 4), (62976, 1259, 300, 0, 0, 10), (62976, 1260, 2000, 0, 0, 18), (62976, 1261, 6000, 0, 0, 26), (62976, 1265, 200, 0, 0, 8), (62976, 1268, 1200, 0, 0, 14),
(62976, 1269, 11000, 0, 0, 32), (62976, 1275, 100, 0, 0, 6), (62976, 1276, 1200, 0, 0, 14), (62976, 1277, 800, 0, 0, 12), (62976, 1278, 2000, 0, 0, 18), (62976, 1279, 10000, 0, 0, 30),
(62976, 1280, 22000, 0, 0, 42), (62976, 1283, 2000, 0, 0, 18), (62976, 1284, 14000, 0, 0, 36), (62976, 1287, 10000, 0, 0, 30), (62976, 1288, 18000, 0, 0, 40), (62976, 1293, 10000, 0, 0, 30),
(62976, 1298, 5000, 0, 0, 24), (62976, 1300, 4000, 0, 0, 22), (62976, 1301, 10000, 0, 0, 30), (62976, 1425, 3000, 0, 0, 20), (62976, 2013, 300, 0, 0, 10), (62976, 2016, 4000, 0, 0, 22),
(62976, 2049, 30000, 0, 0, 50), (62976, 2056, 100, 0, 0, 4), (62976, 2057, 300, 0, 0, 10), (62976, 2058, 1600, 0, 0, 16), (62976, 2059, 4000, 0, 0, 22), (62976, 2065, 18000, 0, 0, 40),
(62976, 2066, 3000, 0, 0, 20), (62976, 2067, 38000, 0, 0, 52), (62976, 2068, 44000, 0, 0, 58), (62976, 2069, 26000, 0, 0, 46), (62976, 2097, 4000, 0, 0, 22), (62976, 2793, 14000, 0, 0, 36),
(62976, 2799, 12000, 0, 0, 34), (62976, 2851, 100, 0, 0, 6), (62976, 3046, 400, 0, 0, 28), (62976, 6062, 16000, 0, 0, 38), (62976, 6067, 10000, 0, 0, 30), (62976, 6068, 14000, 0, 0, 36),
(62976, 6071, 8000, 0, 0, 28), (62976, 6072, 12000, 0, 0, 34), (62976, 6073, 200, 0, 0, 8), (62976, 6079, 1200, 0, 0, 14), (62976, 6080, 3000, 0, 0, 20), (62976, 6081, 6000, 0, 0, 26),
(62976, 6082, 11000, 0, 0, 32), (62976, 6083, 16000, 0, 0, 38), (62976, 6386, 18000, 0, 0, 40), (62976, 6492, 12000, 0, 0, 34), (62976, 7130, 3000, 0, 0, 20), (62976, 7378, 400, 0, 0, 28),
(62976, 8093, 300, 0, 0, 10), (62976, 8107, 1600, 0, 0, 16), (62976, 8108, 4000, 0, 0, 22), (62976, 8109, 8000, 0, 0, 28), (62976, 8110, 12000, 0, 0, 34), (62976, 8111, 18000, 0, 0, 40),
(62976, 8123, 1200, 0, 0, 14), (62976, 8125, 8000, 0, 0, 28), (62976, 8126, 3000, 0, 0, 20), (62976, 8130, 5000, 0, 0, 24), (62976, 8132, 11000, 0, 0, 32), (62976, 8193, 14000, 0, 0, 36),
(62976, 9475, 6000, 0, 0, 26), (62976, 9476, 11000, 0, 0, 32), (62976, 9477, 16000, 0, 0, 38), (62976, 9486, 18000, 0, 0, 40), (62976, 9580, 3000, 0, 0, 20), (62976, 9581, 10000, 0, 0, 30),
(62976, 9593, 18000, 0, 0, 40), (62976, 10877, 18000, 0, 0, 40), (62976, 10878, 28000, 0, 0, 48), (62976, 10879, 42000, 0, 0, 56), (62976, 10882, 12000, 0, 0, 34), (62976, 10883, 26000, 0, 0, 46),
(62976, 10889, 22000, 0, 0, 42), (62976, 10891, 42000, 0, 0, 56), (62976, 10895, 22000, 0, 0, 42), (62976, 10896, 30000, 0, 0, 50), (62976, 10897, 44000, 0, 0, 58), (62976, 10902, 22000, 0, 0, 42),
(62976, 10903, 28000, 0, 0, 48), (62976, 10904, 40000, 0, 0, 54), (62976, 10905, 46000, 0, 0, 60), (62976, 10910, 24000, 0, 0, 44), (62976, 10913, 24000, 0, 0, 44), (62976, 10914, 44000, 0, 0, 58),
(62976, 10918, 24000, 0, 0, 44), (62976, 10919, 30000, 0, 0, 50), (62976, 10920, 42000, 0, 0, 56), (62976, 10930, 24000, 0, 0, 44), (62976, 10931, 30000, 0, 0, 50), (62976, 10932, 42000, 0, 0, 56),
(62976, 10935, 26000, 0, 0, 46), (62976, 10936, 40000, 0, 0, 54), (62976, 10939, 28000, 0, 0, 48), (62976, 10940, 46000, 0, 0, 60), (62976, 10943, 30000, 0, 0, 50), (62976, 10944, 46000, 0, 0, 60),
(62976, 10948, 26000, 0, 0, 46), (62976, 10949, 38000, 0, 0, 52), (62976, 10950, 44000, 0, 0, 58), (62976, 10954, 38000, 0, 0, 52), (62976, 10956, 46000, 0, 0, 60), (62976, 10959, 42000, 0, 0, 56),
(62976, 10962, 46000, 0, 0, 60), (62976, 11025, 30000, 0, 0, 50), (62976, 11026, 46000, 0, 0, 60), (62976, 14820, 30000, 0, 0, 50), (62976, 15434, 700, 0, 0, 36), (62976, 15452, 5000, 0, 0, 24),
(62976, 15454, 10000, 0, 0, 30), (62976, 15455, 14000, 0, 0, 36), (62976, 15457, 22000, 0, 0, 42), (62976, 15459, 28000, 0, 0, 48), (62976, 15460, 40000, 0, 0, 54), (62976, 17316, 700, 0, 0, 36),
(62976, 17317, 1200, 0, 0, 44), (62976, 17318, 1900, 0, 0, 52), (62976, 18806, 46000, 0, 0, 60), (62976, 18808, 2300, 0, 0, 60), (62976, 19313, 400, 0, 0, 28), (62976, 19314, 700, 0, 0, 36),
(62976, 19315, 1200, 0, 0, 44), (62976, 19316, 1900, 0, 0, 52), (62976, 19317, 2300, 0, 0, 60), (62976, 19320, 200, 0, 0, 20), (62976, 19321, 500, 0, 0, 30), (62976, 19322, 900, 0, 0, 40),
(62976, 19323, 1500, 0, 0, 50), (62976, 19324, 2070, 0, 0, 60), (62976, 19329, 1500, 0, 0, 50), (62976, 19330, 2300, 0, 0, 60), (62976, 19334, 1000, 0, 0, 44), (62976, 19335, 1200, 0, 0, 52),
(62976, 19336, 2300, 0, 0, 60), (62976, 19337, 3000, 0, 0, 20), (62976, 19342, 1100, 0, 0, 42), (62976, 19343, 1500, 0, 0, 50), (62976, 19344, 2200, 0, 0, 58), (62976, 19354, 1100, 0, 0, 42),
(62976, 19355, 1500, 0, 0, 50), (62976, 19356, 2200, 0, 0, 58), (62976, 20771, 44000, 0, 0, 58), (62976, 27796, 3000, 0, 0, 20), (62976, 27821, 1200, 0, 0, 44), (62976, 27822, 1900, 0, 0, 52),
(62976, 27823, 2300, 0, 0, 60), (62976, 27843, 46000, 0, 0, 60), (62976, 27845, 46000, 0, 0, 60), (62976, 47271, 2300, 0, 0, 60), (62976, 47285, 10000, 0, 0, 30), (62976, 47324, 10000, 0, 0, 30),
(62976, 47326, 10000, 0, 0, 30), (62976, 51494, 1200, 0, 0, 50), (62976, 51495, 2300, 0, 0, 60), (62976, 52641, 10000, 0, 0, 32), (62976, 52643, 23000, 0, 0, 44), (62976, 52645, 44000, 0, 0, 58),
(62976, 52952, 2200, 0, 0, 20), (62976, 52954, 8000, 0, 0, 30), (62976, 52956, 18000, 0, 0, 40), (62976, 52958, 30000, 0, 0, 50), (62976, 52960, 50000, 0, 0, 60), (62976, 57700, 18000, 0, 0, 40),
(62976, 57703, 30000, 0, 0, 50), (62976, 57706, 46000, 0, 0, 60);
-- Sprite of Aessina, druid (190 spells), TortoiseWoW's rows
INSERT IGNORE INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`) VALUES
(63075, 499, 2000, 0, 0, 20), (63075, 1151, 4500, 0, 0, 26), (63075, 1414, 1900, 0, 0, 18), (63075, 1415, 6000, 0, 0, 30), (63075, 1416, 16000, 0, 0, 42), (63075, 1420, 100, 0, 0, 6),
(63075, 1421, 900, 0, 0, 14), (63075, 1422, 4000, 0, 0, 24), (63075, 1428, 100, 0, 0, 4), (63075, 1429, 300, 0, 0, 10), (63075, 1431, 1800, 0, 0, 16), (63075, 1432, 4000, 0, 0, 24),
(63075, 1433, 10000, 0, 0, 34), (63075, 1435, 200, 0, 0, 8), (63075, 1436, 1900, 0, 0, 18), (63075, 1439, 6000, 0, 0, 30), (63075, 1441, 6000, 0, 0, 30), (63075, 1445, 2000, 0, 0, 20),
(63075, 1448, 2000, 0, 0, 20), (63075, 1736, 300, 0, 0, 10), (63075, 1737, 2000, 0, 0, 20), (63075, 1827, 4000, 0, 0, 24), (63075, 1828, 10000, 0, 0, 34), (63075, 1829, 18000, 0, 0, 44),
(63075, 2092, 3000, 0, 0, 22), (63075, 2093, 5000, 0, 0, 28), (63075, 2788, 4000, 0, 0, 24), (63075, 2889, 28000, 0, 0, 54), (63075, 2897, 4500, 0, 0, 26), (63075, 2910, 3000, 0, 0, 22),
(63075, 2914, 2000, 0, 0, 20), (63075, 2919, 5000, 0, 0, 28), (63075, 2920, 12000, 0, 0, 38), (63075, 3030, 5000, 0, 0, 28), (63075, 3139, 1800, 0, 0, 16), (63075, 3628, 10000, 0, 0, 34),
(63075, 3739, 300, 0, 0, 30), (63075, 5181, 100, 0, 0, 6), (63075, 5182, 900, 0, 0, 14), (63075, 5183, 3000, 0, 0, 22), (63075, 5184, 6000, 0, 0, 30), (63075, 5190, 200, 0, 0, 8),
(63075, 5192, 900, 0, 0, 14), (63075, 5193, 2000, 0, 0, 20), (63075, 5194, 4500, 0, 0, 26), (63075, 5203, 12000, 0, 0, 38), (63075, 5204, 22000, 0, 0, 48), (63075, 5210, 5000, 0, 0, 28),
(63075, 5212, 900, 0, 0, 14), (63075, 5216, 2000, 0, 0, 20), (63075, 5218, 4000, 0, 0, 24), (63075, 5222, 3000, 0, 0, 22), (63075, 5226, 8000, 0, 0, 32), (63075, 5228, 800, 0, 0, 12),
(63075, 5230, 95, 0, 0, 18), (63075, 5231, 10, 0, 0, 1), (63075, 5233, 300, 0, 0, 10), (63075, 5235, 2000, 0, 0, 20), (63075, 5299, 1900, 0, 0, 18), (63075, 6779, 8000, 0, 0, 32),
(63075, 6781, 12000, 0, 0, 38), (63075, 6782, 6000, 0, 0, 30), (63075, 6784, 14000, 0, 0, 40), (63075, 6786, 8000, 0, 0, 32), (63075, 6790, 16000, 0, 0, 42), (63075, 6794, 11000, 0, 0, 36),
(63075, 6799, 6000, 0, 0, 30), (63075, 6801, 6000, 0, 0, 30), (63075, 6811, 1900, 0, 0, 18), (63075, 6812, 4500, 0, 0, 26), (63075, 8904, 12000, 0, 0, 38), (63075, 8906, 20000, 0, 0, 46),
(63075, 8908, 14000, 0, 0, 40), (63075, 8911, 14000, 0, 0, 40), (63075, 8915, 10000, 0, 0, 34), (63075, 8920, 14000, 0, 0, 40), (63075, 8922, 100, 0, 0, 4), (63075, 8930, 300, 0, 0, 10),
(63075, 8931, 1800, 0, 0, 16), (63075, 8932, 3000, 0, 0, 22), (63075, 8933, 5000, 0, 0, 28), (63075, 8934, 10000, 0, 0, 34), (63075, 8935, 14000, 0, 0, 40), (63075, 8937, 800, 0, 0, 12),
(63075, 8942, 1900, 0, 0, 18), (63075, 8943, 4000, 0, 0, 24), (63075, 8944, 6000, 0, 0, 30), (63075, 8945, 11000, 0, 0, 36), (63075, 8952, 4500, 0, 0, 26), (63075, 8953, 10000, 0, 0, 34),
(63075, 8954, 16000, 0, 0, 42), (63075, 8956, 12000, 0, 0, 38), (63075, 8973, 10000, 0, 0, 34), (63075, 8984, 20000, 0, 0, 46), (63075, 8993, 12000, 0, 0, 38), (63075, 8999, 5000, 0, 0, 28),
(63075, 9001, 14000, 0, 0, 40), (63075, 9006, 11000, 0, 0, 36), (63075, 9491, 8000, 0, 0, 32), (63075, 9494, 5000, 0, 0, 28), (63075, 9495, 11000, 0, 0, 36), (63075, 9746, 16000, 0, 0, 42),
(63075, 9748, 16000, 0, 0, 42), (63075, 9751, 16000, 0, 0, 42), (63075, 9753, 18000, 0, 0, 44), (63075, 9755, 18000, 0, 0, 44), (63075, 9757, 18000, 0, 0, 44), (63075, 9759, 18000, 0, 0, 44),
(63075, 9822, 20000, 0, 0, 46), (63075, 9825, 20000, 0, 0, 46), (63075, 9828, 30000, 0, 0, 56), (63075, 9831, 20000, 0, 0, 46), (63075, 9832, 28000, 0, 0, 54), (63075, 9836, 20000, 0, 0, 46),
(63075, 9837, 26000, 0, 0, 52), (63075, 9838, 32000, 0, 0, 58), (63075, 9842, 20000, 0, 0, 46), (63075, 9843, 26000, 0, 0, 52), (63075, 9844, 32000, 0, 0, 58), (63075, 9847, 22000, 0, 0, 48),
(63075, 9848, 34000, 0, 0, 60), (63075, 9851, 32000, 0, 0, 58), (63075, 9854, 22000, 0, 0, 48), (63075, 9855, 32000, 0, 0, 58), (63075, 9859, 22000, 0, 0, 48), (63075, 9860, 28000, 0, 0, 54),
(63075, 9861, 34000, 0, 0, 60), (63075, 9864, 23000, 0, 0, 50), (63075, 9865, 34000, 0, 0, 60), (63075, 9868, 23000, 0, 0, 50), (63075, 9869, 32000, 0, 0, 58), (63075, 9877, 23000, 0, 0, 50),
(63075, 9878, 32000, 0, 0, 58), (63075, 9882, 23000, 0, 0, 50), (63075, 9883, 32000, 0, 0, 58), (63075, 9886, 23000, 0, 0, 50), (63075, 9887, 34000, 0, 0, 60), (63075, 9890, 23000, 0, 0, 50),
(63075, 9891, 30000, 0, 0, 56), (63075, 9893, 26000, 0, 0, 52), (63075, 9895, 26000, 0, 0, 52), (63075, 9897, 34000, 0, 0, 60), (63075, 9899, 26000, 0, 0, 52), (63075, 9902, 28000, 0, 0, 54),
(63075, 9905, 28000, 0, 0, 54), (63075, 9909, 28000, 0, 0, 54), (63075, 9911, 28000, 0, 0, 54), (63075, 9914, 34000, 0, 0, 60), (63075, 10343, 28000, 0, 0, 54), (63075, 11594, 14000, 0, 0, 40),
(63075, 16915, 23000, 0, 0, 50), (63075, 17373, 250, 0, 0, 28), (63075, 17374, 600, 0, 0, 38), (63075, 17375, 1100, 0, 0, 48), (63075, 17376, 1600, 10, 0, 58), (63075, 17396, 800, 0, 0, 42),
(63075, 17397, 1400, 0, 0, 54), (63075, 17406, 34000, 0, 0, 60), (63075, 18659, 12000, 0, 0, 38), (63075, 18660, 32000, 0, 0, 58), (63075, 20485, 2000, 0, 0, 20), (63075, 20722, 14000, 0, 0, 40),
(63075, 20744, 6000, 0, 0, 30), (63075, 20745, 14000, 0, 0, 40), (63075, 20749, 23000, 0, 0, 50), (63075, 20750, 34000, 0, 0, 60), (63075, 22569, 8000, 0, 0, 32), (63075, 22826, 18000, 0, 0, 44),
(63075, 22830, 14000, 0, 0, 40), (63075, 22831, 22000, 0, 0, 48), (63075, 22832, 30000, 0, 0, 56), (63075, 22894, 11000, 0, 0, 36), (63075, 22897, 20000, 0, 0, 46), (63075, 22898, 30000, 0, 0, 56),
(63075, 24922, 14000, 0, 0, 40), (63075, 24978, 1500, 0, 0, 30), (63075, 24979, 2000, 0, 0, 40), (63075, 24980, 3000, 0, 0, 50), (63075, 24981, 3500, 0, 0, 60), (63075, 29167, 14000, 0, 0, 40),
(63075, 47313, 1000, 0, 0, 20), (63075, 47325, 56000, 0, 0, 58), (63075, 47329, 6000, 0, 0, 25), (63075, 47380, 50000, 0, 0, 0), (63075, 51418, 34000, 0, 0, 60), (63075, 51453, 23000, 0, 0, 44),
(63075, 51454, 32000, 0, 0, 52), (63075, 51455, 50000, 0, 0, 60), (63075, 51457, 700, 0, 0, 40), (63075, 51587, 5000, 0, 0, 24);
-- Ortak Runetotem, druid (190 spells), TortoiseWoW's rows
INSERT IGNORE INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`) VALUES
(63084, 499, 2000, 0, 0, 20), (63084, 1151, 4500, 0, 0, 26), (63084, 1414, 1900, 0, 0, 18), (63084, 1415, 6000, 0, 0, 30), (63084, 1416, 16000, 0, 0, 42), (63084, 1420, 100, 0, 0, 6),
(63084, 1421, 900, 0, 0, 14), (63084, 1422, 4000, 0, 0, 24), (63084, 1428, 100, 0, 0, 4), (63084, 1429, 300, 0, 0, 10), (63084, 1431, 1800, 0, 0, 16), (63084, 1432, 4000, 0, 0, 24),
(63084, 1433, 10000, 0, 0, 34), (63084, 1435, 200, 0, 0, 8), (63084, 1436, 1900, 0, 0, 18), (63084, 1439, 6000, 0, 0, 30), (63084, 1441, 6000, 0, 0, 30), (63084, 1445, 2000, 0, 0, 20),
(63084, 1448, 2000, 0, 0, 20), (63084, 1736, 300, 0, 0, 10), (63084, 1737, 2000, 0, 0, 20), (63084, 1827, 4000, 0, 0, 24), (63084, 1828, 10000, 0, 0, 34), (63084, 1829, 18000, 0, 0, 44),
(63084, 2092, 3000, 0, 0, 22), (63084, 2093, 5000, 0, 0, 28), (63084, 2788, 4000, 0, 0, 24), (63084, 2889, 28000, 0, 0, 54), (63084, 2897, 4500, 0, 0, 26), (63084, 2910, 3000, 0, 0, 22),
(63084, 2914, 2000, 0, 0, 20), (63084, 2919, 5000, 0, 0, 28), (63084, 2920, 12000, 0, 0, 38), (63084, 3030, 5000, 0, 0, 28), (63084, 3139, 1800, 0, 0, 16), (63084, 3628, 10000, 0, 0, 34),
(63084, 3739, 300, 0, 0, 30), (63084, 5181, 100, 0, 0, 6), (63084, 5182, 900, 0, 0, 14), (63084, 5183, 3000, 0, 0, 22), (63084, 5184, 6000, 0, 0, 30), (63084, 5190, 200, 0, 0, 8),
(63084, 5192, 900, 0, 0, 14), (63084, 5193, 2000, 0, 0, 20), (63084, 5194, 4500, 0, 0, 26), (63084, 5203, 12000, 0, 0, 38), (63084, 5204, 22000, 0, 0, 48), (63084, 5210, 5000, 0, 0, 28),
(63084, 5212, 900, 0, 0, 14), (63084, 5216, 2000, 0, 0, 20), (63084, 5218, 4000, 0, 0, 24), (63084, 5222, 3000, 0, 0, 22), (63084, 5226, 8000, 0, 0, 32), (63084, 5228, 800, 0, 0, 12),
(63084, 5230, 95, 0, 0, 18), (63084, 5231, 10, 0, 0, 1), (63084, 5233, 300, 0, 0, 10), (63084, 5235, 2000, 0, 0, 20), (63084, 5299, 1900, 0, 0, 18), (63084, 6779, 8000, 0, 0, 32),
(63084, 6781, 12000, 0, 0, 38), (63084, 6782, 6000, 0, 0, 30), (63084, 6784, 14000, 0, 0, 40), (63084, 6786, 8000, 0, 0, 32), (63084, 6790, 16000, 0, 0, 42), (63084, 6794, 11000, 0, 0, 36),
(63084, 6799, 6000, 0, 0, 30), (63084, 6801, 6000, 0, 0, 30), (63084, 6811, 1900, 0, 0, 18), (63084, 6812, 4500, 0, 0, 26), (63084, 8904, 12000, 0, 0, 38), (63084, 8906, 20000, 0, 0, 46),
(63084, 8908, 14000, 0, 0, 40), (63084, 8911, 14000, 0, 0, 40), (63084, 8915, 10000, 0, 0, 34), (63084, 8920, 14000, 0, 0, 40), (63084, 8922, 100, 0, 0, 4), (63084, 8930, 300, 0, 0, 10),
(63084, 8931, 1800, 0, 0, 16), (63084, 8932, 3000, 0, 0, 22), (63084, 8933, 5000, 0, 0, 28), (63084, 8934, 10000, 0, 0, 34), (63084, 8935, 14000, 0, 0, 40), (63084, 8937, 800, 0, 0, 12),
(63084, 8942, 1900, 0, 0, 18), (63084, 8943, 4000, 0, 0, 24), (63084, 8944, 6000, 0, 0, 30), (63084, 8945, 11000, 0, 0, 36), (63084, 8952, 4500, 0, 0, 26), (63084, 8953, 10000, 0, 0, 34),
(63084, 8954, 16000, 0, 0, 42), (63084, 8956, 12000, 0, 0, 38), (63084, 8973, 10000, 0, 0, 34), (63084, 8984, 20000, 0, 0, 46), (63084, 8993, 12000, 0, 0, 38), (63084, 8999, 5000, 0, 0, 28),
(63084, 9001, 14000, 0, 0, 40), (63084, 9006, 11000, 0, 0, 36), (63084, 9491, 8000, 0, 0, 32), (63084, 9494, 5000, 0, 0, 28), (63084, 9495, 11000, 0, 0, 36), (63084, 9746, 16000, 0, 0, 42),
(63084, 9748, 16000, 0, 0, 42), (63084, 9751, 16000, 0, 0, 42), (63084, 9753, 18000, 0, 0, 44), (63084, 9755, 18000, 0, 0, 44), (63084, 9757, 18000, 0, 0, 44), (63084, 9759, 18000, 0, 0, 44),
(63084, 9822, 20000, 0, 0, 46), (63084, 9825, 20000, 0, 0, 46), (63084, 9828, 30000, 0, 0, 56), (63084, 9831, 20000, 0, 0, 46), (63084, 9832, 28000, 0, 0, 54), (63084, 9836, 20000, 0, 0, 46),
(63084, 9837, 26000, 0, 0, 52), (63084, 9838, 32000, 0, 0, 58), (63084, 9842, 20000, 0, 0, 46), (63084, 9843, 26000, 0, 0, 52), (63084, 9844, 32000, 0, 0, 58), (63084, 9847, 22000, 0, 0, 48),
(63084, 9848, 34000, 0, 0, 60), (63084, 9851, 32000, 0, 0, 58), (63084, 9854, 22000, 0, 0, 48), (63084, 9855, 32000, 0, 0, 58), (63084, 9859, 22000, 0, 0, 48), (63084, 9860, 28000, 0, 0, 54),
(63084, 9861, 34000, 0, 0, 60), (63084, 9864, 23000, 0, 0, 50), (63084, 9865, 34000, 0, 0, 60), (63084, 9868, 23000, 0, 0, 50), (63084, 9869, 32000, 0, 0, 58), (63084, 9877, 23000, 0, 0, 50),
(63084, 9878, 32000, 0, 0, 58), (63084, 9882, 23000, 0, 0, 50), (63084, 9883, 32000, 0, 0, 58), (63084, 9886, 23000, 0, 0, 50), (63084, 9887, 34000, 0, 0, 60), (63084, 9890, 23000, 0, 0, 50),
(63084, 9891, 30000, 0, 0, 56), (63084, 9893, 26000, 0, 0, 52), (63084, 9895, 26000, 0, 0, 52), (63084, 9897, 34000, 0, 0, 60), (63084, 9899, 26000, 0, 0, 52), (63084, 9902, 28000, 0, 0, 54),
(63084, 9905, 28000, 0, 0, 54), (63084, 9909, 28000, 0, 0, 54), (63084, 9911, 28000, 0, 0, 54), (63084, 9914, 34000, 0, 0, 60), (63084, 10343, 28000, 0, 0, 54), (63084, 11594, 14000, 0, 0, 40),
(63084, 16915, 23000, 0, 0, 50), (63084, 17373, 250, 0, 0, 28), (63084, 17374, 600, 0, 0, 38), (63084, 17375, 1100, 0, 0, 48), (63084, 17376, 1600, 10, 0, 58), (63084, 17396, 800, 0, 0, 42),
(63084, 17397, 1400, 0, 0, 54), (63084, 17406, 34000, 0, 0, 60), (63084, 18659, 12000, 0, 0, 38), (63084, 18660, 32000, 0, 0, 58), (63084, 20485, 2000, 0, 0, 20), (63084, 20722, 14000, 0, 0, 40),
(63084, 20744, 6000, 0, 0, 30), (63084, 20745, 14000, 0, 0, 40), (63084, 20749, 23000, 0, 0, 50), (63084, 20750, 34000, 0, 0, 60), (63084, 22569, 8000, 0, 0, 32), (63084, 22826, 18000, 0, 0, 44),
(63084, 22830, 14000, 0, 0, 40), (63084, 22831, 22000, 0, 0, 48), (63084, 22832, 30000, 0, 0, 56), (63084, 22894, 11000, 0, 0, 36), (63084, 22897, 20000, 0, 0, 46), (63084, 22898, 30000, 0, 0, 56),
(63084, 24922, 14000, 0, 0, 40), (63084, 24978, 1500, 0, 0, 30), (63084, 24979, 2000, 0, 0, 40), (63084, 24980, 3000, 0, 0, 50), (63084, 24981, 3500, 0, 0, 60), (63084, 29167, 14000, 0, 0, 40),
(63084, 47313, 1000, 0, 0, 20), (63084, 47325, 56000, 0, 0, 58), (63084, 47329, 6000, 0, 0, 25), (63084, 47380, 50000, 0, 0, 0), (63084, 51418, 34000, 0, 0, 60), (63084, 51453, 23000, 0, 0, 44),
(63084, 51454, 32000, 0, 0, 52), (63084, 51455, 50000, 0, 0, 60), (63084, 51457, 700, 0, 0, 40), (63084, 51587, 5000, 0, 0, 24);
-- Ornak Starstrider, priest (164 spells), TortoiseWoW's rows
INSERT IGNORE INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`) VALUES
(63097, 1252, 800, 0, 0, 12), (63097, 1253, 10000, 0, 0, 30), (63097, 1254, 18000, 0, 0, 40), (63097, 1255, 10, 0, 0, 1), (63097, 1256, 800, 0, 0, 12), (63097, 1257, 5000, 0, 0, 24),
(63097, 1258, 100, 0, 0, 4), (63097, 1259, 300, 0, 0, 10), (63097, 1260, 2000, 0, 0, 18), (63097, 1261, 6000, 0, 0, 26), (63097, 1265, 200, 0, 0, 8), (63097, 1268, 1200, 0, 0, 14),
(63097, 1269, 11000, 0, 0, 32), (63097, 1275, 100, 0, 0, 6), (63097, 1276, 1200, 0, 0, 14), (63097, 1277, 800, 0, 0, 12), (63097, 1278, 2000, 0, 0, 18), (63097, 1279, 10000, 0, 0, 30),
(63097, 1280, 22000, 0, 0, 42), (63097, 1283, 2000, 0, 0, 18), (63097, 1284, 14000, 0, 0, 36), (63097, 1287, 10000, 0, 0, 30), (63097, 1288, 18000, 0, 0, 40), (63097, 1293, 10000, 0, 0, 30),
(63097, 1298, 5000, 0, 0, 24), (63097, 1300, 4000, 0, 0, 22), (63097, 1301, 10000, 0, 0, 30), (63097, 1425, 3000, 0, 0, 20), (63097, 2013, 300, 0, 0, 10), (63097, 2016, 4000, 0, 0, 22),
(63097, 2049, 30000, 0, 0, 50), (63097, 2056, 100, 0, 0, 4), (63097, 2057, 300, 0, 0, 10), (63097, 2058, 1600, 0, 0, 16), (63097, 2059, 4000, 0, 0, 22), (63097, 2065, 18000, 0, 0, 40),
(63097, 2066, 3000, 0, 0, 20), (63097, 2067, 38000, 0, 0, 52), (63097, 2068, 44000, 0, 0, 58), (63097, 2069, 26000, 0, 0, 46), (63097, 2097, 4000, 0, 0, 22), (63097, 2793, 14000, 0, 0, 36),
(63097, 2799, 12000, 0, 0, 34), (63097, 2851, 100, 0, 0, 6), (63097, 3046, 400, 0, 0, 28), (63097, 6062, 16000, 0, 0, 38), (63097, 6067, 10000, 0, 0, 30), (63097, 6068, 14000, 0, 0, 36),
(63097, 6071, 8000, 0, 0, 28), (63097, 6072, 12000, 0, 0, 34), (63097, 6073, 200, 0, 0, 8), (63097, 6079, 1200, 0, 0, 14), (63097, 6080, 3000, 0, 0, 20), (63097, 6081, 6000, 0, 0, 26),
(63097, 6082, 11000, 0, 0, 32), (63097, 6083, 16000, 0, 0, 38), (63097, 6386, 18000, 0, 0, 40), (63097, 6492, 12000, 0, 0, 34), (63097, 7130, 3000, 0, 0, 20), (63097, 7378, 400, 0, 0, 28),
(63097, 8093, 300, 0, 0, 10), (63097, 8107, 1600, 0, 0, 16), (63097, 8108, 4000, 0, 0, 22), (63097, 8109, 8000, 0, 0, 28), (63097, 8110, 12000, 0, 0, 34), (63097, 8111, 18000, 0, 0, 40),
(63097, 8123, 1200, 0, 0, 14), (63097, 8125, 8000, 0, 0, 28), (63097, 8126, 3000, 0, 0, 20), (63097, 8130, 5000, 0, 0, 24), (63097, 8132, 11000, 0, 0, 32), (63097, 8193, 14000, 0, 0, 36),
(63097, 9475, 6000, 0, 0, 26), (63097, 9476, 11000, 0, 0, 32), (63097, 9477, 16000, 0, 0, 38), (63097, 9486, 18000, 0, 0, 40), (63097, 9580, 3000, 0, 0, 20), (63097, 9581, 10000, 0, 0, 30),
(63097, 9593, 18000, 0, 0, 40), (63097, 10877, 18000, 0, 0, 40), (63097, 10878, 28000, 0, 0, 48), (63097, 10879, 42000, 0, 0, 56), (63097, 10882, 12000, 0, 0, 34), (63097, 10883, 26000, 0, 0, 46),
(63097, 10889, 22000, 0, 0, 42), (63097, 10891, 42000, 0, 0, 56), (63097, 10895, 22000, 0, 0, 42), (63097, 10896, 30000, 0, 0, 50), (63097, 10897, 44000, 0, 0, 58), (63097, 10902, 22000, 0, 0, 42),
(63097, 10903, 28000, 0, 0, 48), (63097, 10904, 40000, 0, 0, 54), (63097, 10905, 46000, 0, 0, 60), (63097, 10910, 24000, 0, 0, 44), (63097, 10913, 24000, 0, 0, 44), (63097, 10914, 44000, 0, 0, 58),
(63097, 10918, 24000, 0, 0, 44), (63097, 10919, 30000, 0, 0, 50), (63097, 10920, 42000, 0, 0, 56), (63097, 10930, 24000, 0, 0, 44), (63097, 10931, 30000, 0, 0, 50), (63097, 10932, 42000, 0, 0, 56),
(63097, 10935, 26000, 0, 0, 46), (63097, 10936, 40000, 0, 0, 54), (63097, 10939, 28000, 0, 0, 48), (63097, 10940, 46000, 0, 0, 60), (63097, 10943, 30000, 0, 0, 50), (63097, 10944, 46000, 0, 0, 60),
(63097, 10948, 26000, 0, 0, 46), (63097, 10949, 38000, 0, 0, 52), (63097, 10950, 44000, 0, 0, 58), (63097, 10954, 38000, 0, 0, 52), (63097, 10959, 42000, 0, 0, 56), (63097, 10962, 46000, 0, 0, 60),
(63097, 11025, 30000, 0, 0, 50), (63097, 11026, 46000, 0, 0, 60), (63097, 14820, 30000, 0, 0, 50), (63097, 15434, 700, 0, 0, 36), (63097, 15452, 5000, 0, 0, 24), (63097, 15454, 10000, 0, 0, 30),
(63097, 15455, 14000, 0, 0, 36), (63097, 15457, 22000, 0, 0, 42), (63097, 15459, 28000, 0, 0, 48), (63097, 15460, 40000, 0, 0, 54), (63097, 17316, 700, 0, 0, 36), (63097, 17317, 1200, 0, 0, 44),
(63097, 17318, 1900, 0, 0, 52), (63097, 18806, 46000, 0, 0, 60), (63097, 18808, 2300, 0, 0, 60), (63097, 19326, 150, 0, 0, 20), (63097, 19327, 500, 0, 0, 30), (63097, 19328, 900, 0, 0, 40),
(63097, 19329, 1500, 0, 0, 50), (63097, 19330, 2300, 0, 0, 60), (63097, 19332, 400, 0, 0, 28), (63097, 19333, 700, 0, 0, 36), (63097, 19334, 1000, 0, 0, 44), (63097, 19335, 1200, 0, 0, 52),
(63097, 19336, 2300, 0, 0, 60), (63097, 19337, 3000, 0, 0, 20), (63097, 20771, 44000, 0, 0, 58), (63097, 27796, 3000, 0, 0, 20), (63097, 27821, 1200, 0, 0, 44), (63097, 27822, 1900, 0, 0, 52),
(63097, 27823, 2300, 0, 0, 60), (63097, 27843, 46000, 0, 0, 60), (63097, 27845, 46000, 0, 0, 60), (63097, 47271, 2300, 0, 0, 60), (63097, 47285, 10000, 0, 0, 30), (63097, 47324, 10000, 0, 0, 30),
(63097, 47326, 10000, 0, 0, 30), (63097, 51494, 1200, 0, 0, 50), (63097, 51495, 2300, 0, 0, 60), (63097, 52641, 10000, 0, 0, 32), (63097, 52643, 23000, 0, 0, 44), (63097, 52645, 44000, 0, 0, 58),
(63097, 52952, 2200, 0, 0, 20), (63097, 52954, 8000, 0, 0, 30), (63097, 52956, 18000, 0, 0, 40), (63097, 52958, 30000, 0, 0, 50), (63097, 52960, 50000, 0, 0, 60), (63097, 57700, 18000, 0, 0, 40),
(63097, 57703, 30000, 0, 0, 50), (63097, 57706, 46000, 0, 0, 60);

-- Plate Mail and Reshift come without a level in these lists too (see
-- 20261211170000_world.sql): 40 and 60, as on the other trainers.
UPDATE `npc_trainer` SET `reqlevel` = 40 WHERE `reqlevel` = 0 AND `spell` = 7109 AND `entry` = 62428;
UPDATE `npc_trainer` SET `reqlevel` = 60 WHERE `reqlevel` = 0 AND `spell` = 47380 AND `entry` IN (63075, 63084);

-- A level equal to the spell's own is the default and is written as 0, as the
-- dump build does for every other trainer row (LoadTrainers: "redundant reqlevel").
UPDATE `npc_trainer` n JOIN `spell_template` s ON s.`entry` = n.`spell` AND s.`build` = (SELECT MAX(s2.`build`) FROM `spell_template` s2 WHERE s2.`entry` = s.`entry` AND s2.`build` <= 5875)
SET n.`reqlevel` = 0 WHERE n.`entry` IN (62428, 62976, 63075, 63084, 63097) AND n.`reqlevel` <> 0 AND n.`reqlevel` = s.`spellLevel`;

-- ==============================================
-- FILE: t1181_20261222012000_stormwind_gate_patrol_the_guard_no_longer_cuts_t.sql
-- ==============================================
-- Stormwind gate patrol: the guard no longer cuts through the deck's edge
-- Thorsten42/vmangos (tortoise-1181), migration 20261222012000_world.
-- Stormwind City Guard 79859 patrols from the gate's deck down the stone
-- abutment to the lake shore (waypoints 4 to 5). The deck stays level for
-- 3.3 yards behind waypoint 4 before the slope begins, and the path the core
-- builds from a waypoint starts with one 8 yard step, so the guard cut
-- through that edge: up to 0.9 yards inside the stone for 6 yards on every
-- descent. A waypoint on the edge makes the path bend there.
-- The later waypoints move up one place, unless the new waypoint 5 is there already.
UPDATE `creature_movement` SET `point` = `point` + 1 WHERE `id` = 79859 AND `point` >= 5
  AND (SELECT `n` FROM (SELECT COUNT(*) AS `n` FROM `creature_movement` WHERE `id` = 79859 AND `point` = 5 AND ABS(`position_x` + 9028.85) < 0.01) `t`) = 0
  ORDER BY `point` DESC;
INSERT IGNORE INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `path_id`, `straight_path`) VALUES
(79859, 5, -9028.85, 448.83, 93.2955, 5.28532, 0, 0, 0, 0, 0);

-- ==============================================
-- FILE: t1181_20261222111900_stormwind_s_gate_the_quest_s_signal_flare_is_not.sql
-- ==============================================
-- Stormwind's gate: the quest's signal flare is not a permanent object
-- Thorsten42/vmangos (tortoise-1181), migration 20261222111900_world.
-- Flare of Justice 181987 is summoned for 10 seconds by the script of
-- Stormwind Rendezvous (quest 6402). Tortoise's 20260821154713_world.sql added
-- eight permanent spawns at the coordinates of that script, so the flare
-- went off for everyone who came near the outer gate.
DELETE FROM `gameobject` WHERE `id` = 181987 AND `guid` IN (5041169, 5041245, 5041305, 5041484, 5041650, 5041830, 5041960, 5042061);

-- ==============================================
-- FILE: t1181_20261222120544_twelve_creatures_on_the_moonwhisper_coast_no_lon.sql
-- ==============================================
-- Twelve creatures on the Moonwhisper Coast no longer spawn inside the ground
-- Thorsten42/vmangos (tortoise-1181), migration 20261222120544_world.
-- Twelve creatures on the Moonwhisper Coast (map 1) spawn 1.3 to 3.6 yards
-- inside the terrain, so nothing walkable is under them and they find no path
-- to an attacker. Each one goes up to the terrain height at its position.
UPDATE `creature` SET `position_z` = 12.00 WHERE `guid` = 2592652; -- Blackroot Warrior, was 10.66
UPDATE `creature` SET `position_z` = 11.84 WHERE `guid` = 2592606; -- Blackroot Warrior, was 10.40
UPDATE `creature` SET `position_z` = 13.51 WHERE `guid` = 2592601; -- Blackroot Forager, was 11.63
UPDATE `creature` SET `position_z` = 10.98 WHERE `guid` = 2592646; -- Blackroot Tracker, was 9.00
UPDATE `creature` SET `position_z` = 8.07 WHERE `guid` = 2592699; -- Blackroot Ursa, was 5.73
UPDATE `creature` SET `position_z` = 16.52 WHERE `guid` = 2592686; -- Blackroot Pathfinder, was 14.04
UPDATE `creature` SET `position_z` = 22.10 WHERE `guid` = 2592683; -- Blackroot Pathfinder, was 19.32
UPDATE `creature` SET `position_z` = 32.34 WHERE `guid` = 2593387; -- Arcane Infused Gardener, was 29.62
UPDATE `creature` SET `position_z` = 10.95 WHERE `guid` = 2593463; -- Moonstrider Fledgling, was 7.33
UPDATE `creature` SET `position_z` = 12.33 WHERE `guid` = 2593460; -- Moonstrider Fledgling, was 9.19
UPDATE `creature` SET `position_z` = 15.98 WHERE `guid` = 2593433; -- Moonstrider Fledgling, was 14.56
UPDATE `creature` SET `position_z` = 18.25 WHERE `guid` = 2593444; -- Nightpelt Cub, was 16.76

-- ==============================================
-- FILE: t1181_20261223124600_stockade_jailbreak_seven_rioters_who_leave_again.sql
-- ==============================================
-- Stockade jailbreak: seven rioters who leave again
-- Thorsten42/vmangos (tortoise-1181), migration 20261223124600_world.
-- Stockade jailbreak: TortoiseWoW's world holds every row of Warden
-- Thelwater's summon script and of the rioters' walk scripts twice, so 14
-- Defias rioters came instead of 7. They also stayed until something killed
-- them (despawn type 6). VMaNGOS's rows: 7 rioters, gone after 20 seconds out
-- of combat.
DELETE FROM `creature_ai_scripts` WHERE `id` = 171902;
REPLACE INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(171902,0,0,10,5043,20000,0,0,0,0,0,0,1,504301,-1,1,-8716.43,884.722,76.3504,3.84802,0,'jailbreak - summon middle lane 1'),
(171902,0,0,10,5043,20000,0,0,0,0,0,0,1,504301,-1,1,-8712.94,887.305,76.3511,3.84802,0,'jailbreak - summon middle lane 3'),
(171902,0,0,10,5043,20000,0,0,0,0,0,0,1,504302,-1,1,-8713.28,884.912,76.351,3.84802,0,'jailbreak - summon left lane 1'),
(171902,0,0,10,5043,20000,0,0,0,0,0,0,1,504303,-1,1,-8715.18,887.661,76.3511,3.84802,0,'jailbreak - summon right lane 1'),
(171902,0,0,10,5043,20000,0,0,0,0,0,0,1,504301,-1,1,-8714.18,886.399,76.3511,3.84802,0,'jailbreak - summon middle lane 2'),
(171902,0,0,10,5043,20000,0,0,0,0,0,0,1,504302,-1,1,-8711.87,885.939,76.3511,3.84802,0,'jailbreak - summon left lane 2'),
(171902,0,0,10,5043,20000,0,0,0,0,0,0,1,504303,-1,1,-8714.06,888.635,76.3511,3.84802,0,'jailbreak - summon right lane 2');
DELETE FROM `generic_scripts` WHERE `id` IN (504301, 504302, 504303);
REPLACE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(504302,0,0,60,3,0,0,0,0,0,0,0,0,504302,0,0,0,0,0,0,0,'jailbreak - left lane move'),
(504301,0,0,60,3,0,0,0,0,0,0,0,0,504301,0,0,0,0,0,0,0,'jailbreak - middle lane move'),
(504303,0,0,60,3,0,0,0,0,0,0,0,0,504303,0,0,0,0,0,0,0,'jailbreak - right lane move');

-- ==============================================
-- FILE: t1181_20261223124700_enticing_negolash_the_feast_lies_on_the_lifeboat.sql
-- ==============================================
-- Enticing Negolash: the feast lies on the lifeboat
-- Thorsten42/vmangos (tortoise-1181), migration 20261223124700_world.
-- Enticing Negolash (619): the food the quest lays out on the Ruined Lifeboat
-- never appeared. TortoiseWoW's world lost its 20 objects, and the script
-- respawns object 0 twenty times. VMaNGOS's objects and script; one object
-- gets a new guid, 20983 is a Ticket Master Tent in Turtle's world.
REPLACE INTO `gameobject` (`guid`, `id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecsmin`, `spawntimesecsmax`, `animprogress`, `state`, `spawn_flags`, `visibility_mod`, `patch_min`, `patch_max`) VALUES
(21001,2562,0,-14656.1,148.367,3.51564,5.63741,0,0,-0.317305,0.948324,-120,-120,100,1,0,0,0,10),
(21000,2562,0,-14652.4,145.753,3.25464,2.93214,0,0,0.994521,0.104535,-120,-120,100,1,0,0,0,10),
(20999,2562,0,-14653.8,146.204,2.14631,4.88692,0,0,-0.642787,0.766045,-120,-120,100,1,0,0,0,10),
(20998,2333,0,-14657.2,148.228,2.88632,1.53589,0,0,0.694658,0.71934,-120,-120,100,1,0,0,0,10),
(20997,2333,0,-14653,145.389,2.852,4.85202,0,0,-0.656058,0.75471,-120,-120,100,1,0,0,0,10),
(20996,2333,0,-14656.5,147.595,3.12908,1.58825,0,0,0.71325,0.70091,-120,-120,100,1,0,0,0,10),
(20995,2333,0,-14655.7,148.978,4.0564,3.47321,0,0,-0.986285,0.16505,-120,-120,100,1,0,0,0,10),
(20994,2333,0,-14656.8,147.434,3.10207,3.01941,0,0,0.998135,0.0610518,-120,-120,100,1,0,0,0,10),
(20993,2332,0,-14653,145.138,2.65327,5.84685,0,0,-0.216439,0.976296,-120,-120,100,1,0,0,0,10),
(20992,2332,0,-14654.9,147.278,2.42524,5.88176,0,0,-0.199367,0.979925,-120,-120,100,1,0,0,0,10),
(20991,2332,0,-14654,147.306,2.46731,0.942477,0,0,0.45399,0.891007,-120,-120,100,1,0,0,0,10),
(20990,2332,0,-14653,146.524,2.35559,6.00393,0,0,-0.139173,0.990268,-120,-120,100,1,0,0,0,10),
(20989,2332,0,-14654.5,147.324,2.45636,1.81514,0,0,0.788011,0.615662,-120,-120,100,1,0,0,0,10),
(20988,2332,0,-14656.2,147.096,2.38777,0.174532,0,0,0.0871553,0.996195,-120,-120,100,1,0,0,0,10),
(20987,2332,0,-14652.4,146.512,3.50118,0.349065,0,0,0.173648,0.984808,-120,-120,100,1,0,0,0,10),
(20986,2332,0,-14654.7,146.142,2.08906,2.37364,0,0,0.927183,0.374608,-120,-120,100,1,0,0,0,10),
(20985,2332,0,-14652.9,146.867,2.50691,2.94959,0,0,0.995396,0.0958512,-120,-120,100,1,0,0,0,10),
(20984,2332,0,-14655.3,147.802,2.63972,6.16101,0,0,-0.0610485,0.998135,-120,-120,100,1,0,0,0,10),
(7023983,2332,0,-14656.8,148.893,3.28866,5.09636,0,0,-0.559193,0.829038,-120,-120,100,1,0,0,0,10),
(20982,2332,0,-14655.1,146.671,2.23095,2.65289,0,0,0.970295,0.241925,-120,-120,100,1,0,0,0,10);
DELETE FROM `quest_end_scripts` WHERE `id` = 619;
REPLACE INTO `quest_end_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(619,0,0,10,1494,120000,0,0,0,0,0,0,0,1494,-1,1,-14598.6,76.0563,-11.249,0.925025,0,'Enticing Negolash: Ruined Lifeboat - Summon Creature Negolash'),
(619,0,0,9,20984,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Barbequed Buzzard Wings'),
(619,0,0,9,7023983,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Barbequed Buzzard Wings'),
(619,0,0,9,20982,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Barbequed Buzzard Wings'),
(619,0,0,9,20987,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Barbequed Buzzard Wings'),
(619,0,0,9,20986,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Barbequed Buzzard Wings'),
(619,0,0,9,20985,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Barbequed Buzzard Wings'),
(619,0,0,9,20988,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Barbequed Buzzard Wings'),
(619,0,0,9,20989,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Barbequed Buzzard Wings'),
(619,0,0,9,20990,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Barbequed Buzzard Wings'),
(619,0,0,9,20991,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Barbequed Buzzard Wings'),
(619,0,0,9,20992,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Barbequed Buzzard Wings'),
(619,0,0,9,20993,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Barbequed Buzzard Wings'),
(619,0,0,9,20994,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Stranglevine Wine'),
(619,0,0,9,20995,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Stranglevine Wine'),
(619,0,0,9,20996,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Stranglevine Wine'),
(619,0,0,9,20997,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Stranglevine Wine'),
(619,0,0,9,20998,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Stranglevine Wine'),
(619,0,0,9,20999,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Baked Bread'),
(619,0,0,9,21000,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Baked Bread'),
(619,0,0,9,21001,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Enticing Negolash: Ruined Lifeboat - Respawn GameObject Baked Bread');

-- ==============================================
-- FILE: t1181_zz_spell_affect_masks.sql
-- ==============================================
-- Spell modifiers: the class masks from `spell_affect` reach the spells
-- The core reads a modifier's class mask from `spell_template`.`effectItemTypeN`
-- (SpellMgr::GetSpellAffectMask) and never loads `spell_affect`. TortoiseWoW keeps
-- its masks in `spell_affect`, so its changed and new talents (Piercing Ice, Ice
-- Shards, Arcane Focus, ...) did not reach the spells TortoiseWoW added to them.
-- Each value below is the `spell_affect` mask of that spell and effect, and the
-- value Thorsten42/vmangos (tortoise-1181) carries in the same column.

UPDATE `spell_template` SET `effectItemType1` = 103079215840 WHERE `entry` = 11151; -- Piercing Ice
UPDATE `spell_template` SET `effectItemType1` = 103079215840 WHERE `entry` = 11207; -- Ice Shards
UPDATE `spell_template` SET `effectItemType1` = 9666035712 WHERE `entry` = 11222; -- Arcane Focus
UPDATE `spell_template` SET `effectItemType1` = 12887003136 WHERE `entry` = 11242; -- Arcane Impact
UPDATE `spell_template` SET `effectItemType1` = 12887003136 WHERE `entry` = 12467; -- Arcane Impact
UPDATE `spell_template` SET `effectItemType1` = 12887003136 WHERE `entry` = 12469; -- Arcane Impact
UPDATE `spell_template` SET `effectItemType1` = 103079215840 WHERE `entry` = 12672; -- Ice Shards
UPDATE `spell_template` SET `effectItemType1` = 9666035712 WHERE `entry` = 12839; -- Arcane Focus
UPDATE `spell_template` SET `effectItemType1` = 9666035712 WHERE `entry` = 12840; -- Arcane Focus
UPDATE `spell_template` SET `effectItemType1` = 9666035712 WHERE `entry` = 12841; -- Arcane Focus
UPDATE `spell_template` SET `effectItemType1` = 9666035712 WHERE `entry` = 12842; -- Arcane Focus
UPDATE `spell_template` SET `effectItemType1` = 103079215840 WHERE `entry` = 12952; -- Piercing Ice
UPDATE `spell_template` SET `effectItemType1` = 103079215840 WHERE `entry` = 12953; -- Piercing Ice
UPDATE `spell_template` SET `effectItemType2` = 137438953472 WHERE `entry` = 13710; -- Throwing Weapon Specialization
UPDATE `spell_template` SET `effectItemType2` = 137438953472 WHERE `entry` = 13859; -- Throwing Weapon Specialization
UPDATE `spell_template` SET `effectItemType1` = 103079215840 WHERE `entry` = 15047; -- Ice Shards
UPDATE `spell_template` SET `effectItemType1` = 103079215840 WHERE `entry` = 15052; -- Ice Shards
UPDATE `spell_template` SET `effectItemType1` = 103079215840 WHERE `entry` = 15053; -- Ice Shards
UPDATE `spell_template` SET `effectItemType1` = 1073741824 WHERE `entry` = 16038; -- Call of Flame
UPDATE `spell_template` SET `effectItemType2` = 4294967296 WHERE `entry` = 16043; -- Earth's Grasp
UPDATE `spell_template` SET `effectItemType2` = 4294967296 WHERE `entry` = 16130; -- Earth's Grasp
UPDATE `spell_template` SET `effectItemType1` = 1073741824 WHERE `entry` = 16160; -- Call of Flame
UPDATE `spell_template` SET `effectItemType1` = 1073741824 WHERE `entry` = 16161; -- Call of Flame
UPDATE `spell_template` SET `effectItemType1` = 24576 WHERE `entry` = 16187; -- Restorative Totems
UPDATE `spell_template` SET `effectItemType2` = 4504149383184384 WHERE `entry` = 16187; -- Restorative Totems
UPDATE `spell_template` SET `effectItemType1` = 4504286822137856 WHERE `entry` = 16189; -- Totemic Mastery
UPDATE `spell_template` SET `effectItemType2` = 281474976710656 WHERE `entry` = 16189; -- Totemic Mastery
UPDATE `spell_template` SET `effectItemType1` = 24576 WHERE `entry` = 16205; -- Restorative Totems
UPDATE `spell_template` SET `effectItemType2` = 4504149383184384 WHERE `entry` = 16205; -- Restorative Totems
UPDATE `spell_template` SET `effectItemType1` = 24576 WHERE `entry` = 16206; -- Restorative Totems
UPDATE `spell_template` SET `effectItemType2` = 4504149383184384 WHERE `entry` = 16206; -- Restorative Totems
UPDATE `spell_template` SET `effectItemType1` = 24576 WHERE `entry` = 16207; -- Restorative Totems
UPDATE `spell_template` SET `effectItemType2` = 4504149383184384 WHERE `entry` = 16207; -- Restorative Totems
UPDATE `spell_template` SET `effectItemType1` = 24576 WHERE `entry` = 16208; -- Restorative Totems
UPDATE `spell_template` SET `effectItemType2` = 4504149383184384 WHERE `entry` = 16208; -- Restorative Totems
UPDATE `spell_template` SET `effectItemType1` = 65536 WHERE `entry` = 16259; -- Enhancing Totems
UPDATE `spell_template` SET `effectItemType2` = 131072 WHERE `entry` = 16259; -- Enhancing Totems
UPDATE `spell_template` SET `effectItemType1` = 9895604651008 WHERE `entry` = 16261; -- Stable Shields
UPDATE `spell_template` SET `effectItemType2` = 9895604651008 WHERE `entry` = 16261; -- Stable Shields
UPDATE `spell_template` SET `effectItemType1` = 8388608 WHERE `entry` = 16266; -- Elemental Weapons
UPDATE `spell_template` SET `effectItemType2` = 2097152 WHERE `entry` = 16266; -- Elemental Weapons
UPDATE `spell_template` SET `effectItemType1` = 9895604651008 WHERE `entry` = 16290; -- Stable Shields
UPDATE `spell_template` SET `effectItemType2` = 9895604651008 WHERE `entry` = 16290; -- Stable Shields
UPDATE `spell_template` SET `effectItemType1` = 9895604651008 WHERE `entry` = 16291; -- Stable Shields
UPDATE `spell_template` SET `effectItemType2` = 9895604651008 WHERE `entry` = 16291; -- Stable Shields
UPDATE `spell_template` SET `effectItemType1` = 65536 WHERE `entry` = 16295; -- Enhancing Totems
UPDATE `spell_template` SET `effectItemType2` = 131072 WHERE `entry` = 16295; -- Enhancing Totems
UPDATE `spell_template` SET `effectItemType1` = 34359861248 WHERE `entry` = 16513; -- Vile Poisons
UPDATE `spell_template` SET `effectItemType1` = 34359861248 WHERE `entry` = 16514; -- Vile Poisons
UPDATE `spell_template` SET `effectItemType1` = 34359861248 WHERE `entry` = 16515; -- Vile Poisons
UPDATE `spell_template` SET `effectItemType1` = 34359861248 WHERE `entry` = 16719; -- [Deprecated] Vile Poisons
UPDATE `spell_template` SET `effectItemType1` = 34359861248 WHERE `entry` = 16720; -- [Deprecated] Vile Poisons
UPDATE `spell_template` SET `effectItemType1` = 34360262816 WHERE `entry` = 16757; -- Arctic Reach
UPDATE `spell_template` SET `effectItemType1` = 34360262816 WHERE `entry` = 16758; -- Arctic Reach
UPDATE `spell_template` SET `effectItemType1` = 150338796287 WHERE `entry` = 16870; -- Clearcasting
UPDATE `spell_template` SET `effectItemType1` = 137438955520 WHERE `entry` = 16934; -- Ferocity
UPDATE `spell_template` SET `effectItemType1` = 137438955520 WHERE `entry` = 16935; -- Ferocity
UPDATE `spell_template` SET `effectItemType1` = 137438955520 WHERE `entry` = 16936; -- Ferocity
UPDATE `spell_template` SET `effectItemType1` = 137438955520 WHERE `entry` = 16937; -- Ferocity
UPDATE `spell_template` SET `effectItemType1` = 137438955520 WHERE `entry` = 16938; -- Ferocity
UPDATE `spell_template` SET `effectItemType1` = 109223936 WHERE `entry` = 17322; -- Shadow Reach
UPDATE `spell_template` SET `effectItemType1` = 109223936 WHERE `entry` = 17323; -- Shadow Reach
UPDATE `spell_template` SET `effectItemType1` = 109223936 WHERE `entry` = 17325; -- [Deprecated] Shadow Reach
UPDATE `spell_template` SET `effectItemType1` = 6447531034 WHERE `entry` = 18174; -- Suppression
UPDATE `spell_template` SET `effectItemType1` = 6447531034 WHERE `entry` = 18175; -- Suppression
UPDATE `spell_template` SET `effectItemType1` = 6447531034 WHERE `entry` = 18176; -- Suppression
UPDATE `spell_template` SET `effectItemType1` = 6447531034 WHERE `entry` = 18177; -- Suppression
UPDATE `spell_template` SET `effectItemType1` = 6447531034 WHERE `entry` = 18178; -- Suppression
UPDATE `spell_template` SET `effectItemType1` = 6447547418 WHERE `entry` = 18218; -- Grim Reach
UPDATE `spell_template` SET `effectItemType1` = 6447547418 WHERE `entry` = 18219; -- Grim Reach
UPDATE `spell_template` SET `effectItemType2` = 4295492618 WHERE `entry` = 18271; -- Shadow Mastery
UPDATE `spell_template` SET `effectItemType2` = 4295492618 WHERE `entry` = 18272; -- Shadow Mastery
UPDATE `spell_template` SET `effectItemType2` = 4295492618 WHERE `entry` = 18273; -- Shadow Mastery
UPDATE `spell_template` SET `effectItemType2` = 4295492618 WHERE `entry` = 18274; -- Shadow Mastery
UPDATE `spell_template` SET `effectItemType2` = 4295492618 WHERE `entry` = 18275; -- Shadow Mastery
UPDATE `spell_template` SET `effectItemType1` = 10737549314 WHERE `entry` = 18427; -- Aggression
UPDATE `spell_template` SET `effectItemType1` = 10737549314 WHERE `entry` = 18428; -- Aggression
UPDATE `spell_template` SET `effectItemType1` = 10737549314 WHERE `entry` = 18429; -- Aggression
UPDATE `spell_template` SET `effectItemType3` = 549755813888 WHERE `entry` = 18709; -- Master Summoner
UPDATE `spell_template` SET `effectItemType3` = 549755813888 WHERE `entry` = 18710; -- Master Summoner
UPDATE `spell_template` SET `effectItemType1` = 283467841536 WHERE `entry` = 19159; -- Savage Strikes
UPDATE `spell_template` SET `effectItemType1` = 283467841536 WHERE `entry` = 19160; -- Savage Strikes
UPDATE `spell_template` SET `effectItemType1` = 68719999488 WHERE `entry` = 19416; -- Efficiency
UPDATE `spell_template` SET `effectItemType1` = 68719999488 WHERE `entry` = 19417; -- Efficiency
UPDATE `spell_template` SET `effectItemType1` = 68719999488 WHERE `entry` = 19418; -- Efficiency
UPDATE `spell_template` SET `effectItemType1` = 68719999488 WHERE `entry` = 19419; -- Efficiency
UPDATE `spell_template` SET `effectItemType1` = 68719999488 WHERE `entry` = 19420; -- Efficiency
UPDATE `spell_template` SET `effectItemType1` = 68719999489 WHERE `entry` = 19498; -- Hawk Eye
UPDATE `spell_template` SET `effectItemType1` = 68719999489 WHERE `entry` = 19499; -- Hawk Eye
UPDATE `spell_template` SET `effectItemType2` = 1649267441664 WHERE `entry` = 19590; -- Bestial Discipline
UPDATE `spell_template` SET `effectItemType2` = 1649267441664 WHERE `entry` = 19592; -- Bestial Discipline
UPDATE `spell_template` SET `effectItemType1` = 3221250048 WHERE `entry` = 20205; -- Spiritual Focus
UPDATE `spell_template` SET `effectItemType1` = 3221250048 WHERE `entry` = 20206; -- Spiritual Focus
UPDATE `spell_template` SET `effectItemType1` = 68853695488 WHERE `entry` = 20224; -- Improved Seal of Righteousness
UPDATE `spell_template` SET `effectItemType1` = 68853695488 WHERE `entry` = 20225; -- Improved Seal of Righteousness
UPDATE `spell_template` SET `effectItemType1` = 68853695488 WHERE `entry` = 20330; -- Improved Seal of Righteousness
UPDATE `spell_template` SET `effectItemType1` = 68853695488 WHERE `entry` = 20331; -- Improved Seal of Righteousness
UPDATE `spell_template` SET `effectItemType1` = 68853695488 WHERE `entry` = 20332; -- Improved Seal of Righteousness
UPDATE `spell_template` SET `effectItemType1` = 9663676416 WHERE `entry` = 20504; -- Battlefield Mobility
UPDATE `spell_template` SET `effectItemType1` = 9663676416 WHERE `entry` = 20505; -- Battlefield Mobility
UPDATE `spell_template` SET `effectItemType1` = 9663676416 WHERE `entry` = 22738; -- Intercept Cooldown Reduction
UPDATE `spell_template` SET `effectItemType1` = 8589938688 WHERE `entry` = 23566; -- Improved Volley and Multishot
UPDATE `spell_template` SET `effectItemType1` = 34359738368 WHERE `entry` = 24431; -- Improved Whirlwind
UPDATE `spell_template` SET `effectItemType2` = 576 WHERE `entry` = 24465; -- Improved Concussive Shot
UPDATE `spell_template` SET `effectItemType1` = 13961003008 WHERE `entry` = 24544; -- Arcane Potency
UPDATE `spell_template` SET `effectItemType2` = 13961003008 WHERE `entry` = 24544; -- Arcane Potency
UPDATE `spell_template` SET `effectItemType1` = 9663676416 WHERE `entry` = 26111; -- Battlegear of Unyielding Strength Intercept Bonus
UPDATE `spell_template` SET `effectItemType1` = 10738466944 WHERE `entry` = 27789; -- Holy Reach
UPDATE `spell_template` SET `effectItemType1` = 10738466944 WHERE `entry` = 27790; -- Holy Reach
UPDATE `spell_template` SET `effectItemType1` = 8589938688 WHERE `entry` = 28539; -- Multi-Shot Damage Increase
UPDATE `spell_template` SET `effectItemType1` = 135168 WHERE `entry` = 28751; -- Multi-Shot
UPDATE `spell_template` SET `effectItemType1` = 8589934592 WHERE `entry` = 28787; -- Cleanse
UPDATE `spell_template` SET `effectItemType1` = 17465351744 WHERE `entry` = 28808; -- Reduced Threat
UPDATE `spell_template` SET `effectItemType1` = 549764202496 WHERE `entry` = 28811; -- Reduced Threat
UPDATE `spell_template` SET `effectItemType1` = 1024 WHERE `entry` = 28821; -- Water Shield Bonus
UPDATE `spell_template` SET `effectItemType1` = 4294984768 WHERE `entry` = 28842; -- Increased Hit Chance
UPDATE `spell_template` SET `effectItemType1` = 2499 WHERE `entry` = 29063; -- Focused Casting
UPDATE `spell_template` SET `effectItemType1` = 8388608 WHERE `entry` = 29079; -- Elemental Weapons
UPDATE `spell_template` SET `effectItemType2` = 2097152 WHERE `entry` = 29079; -- Elemental Weapons
UPDATE `spell_template` SET `effectItemType1` = 8388608 WHERE `entry` = 29080; -- Elemental Weapons
UPDATE `spell_template` SET `effectItemType2` = 2097152 WHERE `entry` = 29080; -- Elemental Weapons
UPDATE `spell_template` SET `effectItemType1` = 8589934592 WHERE `entry` = 29192; -- Improved Weapon Totems
UPDATE `spell_template` SET `effectItemType1` = 8589934592 WHERE `entry` = 29193; -- Improved Weapon Totems
UPDATE `spell_template` SET `effectItemType1` = 34372846327 WHERE `entry` = 29438; -- Elemental Precision
UPDATE `spell_template` SET `effectItemType1` = 34372846327 WHERE `entry` = 29439; -- Elemental Precision
UPDATE `spell_template` SET `effectItemType1` = 34372846327 WHERE `entry` = 29440; -- Elemental Precision
UPDATE `spell_template` SET `effectItemType1` = 34359738368 WHERE `entry` = 30441; --  Increased Spell Hit Chance
UPDATE `spell_template` SET `effectItemType1` = 34359754816 WHERE `entry` = 41361; -- Reduced Ability Costs
UPDATE `spell_template` SET `effectItemType1` = 6599486734339 WHERE `entry` = 45542; -- Clearcasting
UPDATE `spell_template` SET `effectItemType1` = 68719476736 WHERE `entry` = 45721; -- Blood Frenzy
UPDATE `spell_template` SET `effectItemType3` = 68720001024 WHERE `entry` = 45721; -- Blood Frenzy
UPDATE `spell_template` SET `effectItemType1` = 68719476736 WHERE `entry` = 45722; -- Blood Frenzy
UPDATE `spell_template` SET `effectItemType3` = 68720001024 WHERE `entry` = 45722; -- Blood Frenzy
UPDATE `spell_template` SET `effectItemType1` = 68719476736 WHERE `entry` = 45864; -- Hex Mastery
UPDATE `spell_template` SET `effectItemType1` = 137438953472 WHERE `entry` = 45865; -- Surging Sea
UPDATE `spell_template` SET `effectItemType1` = 17179869184 WHERE `entry` = 45921; -- Demonic Aegis
UPDATE `spell_template` SET `effectItemType1` = 17179869184 WHERE `entry` = 45922; -- Demonic Aegis
UPDATE `spell_template` SET `effectItemType1` = 17179869184 WHERE `entry` = 45923; -- Demonic Aegis
UPDATE `spell_template` SET `effectItemType1` = 4294967296 WHERE `entry` = 46000; -- Improved Mending Light Heal
UPDATE `spell_template` SET `effectItemType1` = 562950221856768 WHERE `entry` = 46110; -- Molten Core
UPDATE `spell_template` SET `effectItemType1` = 562950221856768 WHERE `entry` = 46113; -- Molten Blast Cast Time Reduction
UPDATE `spell_template` SET `effectItemType1` = 1125899906842624 WHERE `entry` = 46114; -- Improved Earthquake
UPDATE `spell_template` SET `effectItemType2` = 2251799813685248 WHERE `entry` = 46114; -- Improved Earthquake
UPDATE `spell_template` SET `effectItemType1` = 6599486734339 WHERE `entry` = 46761; -- Clearcasting
UPDATE `spell_template` SET `effectItemType1` = 17592186044416 WHERE `entry` = 46870; -- Improved Aquatic Form
UPDATE `spell_template` SET `effectItemType1` = 274877906944 WHERE `entry` = 47357; -- Calming River
UPDATE `spell_template` SET `effectItemType2` = 274877906944 WHERE `entry` = 47357; -- Calming River
UPDATE `spell_template` SET `effectItemType1` = 274877906944 WHERE `entry` = 47359; -- Improved Barkskin
UPDATE `spell_template` SET `effectItemType1` = 6442467328 WHERE `entry` = 51149; -- Libram of Radiance
UPDATE `spell_template` SET `effectItemType1` = 38654705664 WHERE `entry` = 51242; -- Holy Strike Crusader Strike Cooldown Reduction
UPDATE `spell_template` SET `effectItemType2` = 137438953472 WHERE `entry` = 51317; -- Blessed Strikes
UPDATE `spell_template` SET `effectItemType3` = 137438953472 WHERE `entry` = 51317; -- Blessed Strikes
UPDATE `spell_template` SET `effectItemType2` = 137438953472 WHERE `entry` = 51318; -- Blessed Strikes
UPDATE `spell_template` SET `effectItemType3` = 137438953472 WHERE `entry` = 51318; -- Blessed Strikes
UPDATE `spell_template` SET `effectItemType2` = 137438953472 WHERE `entry` = 51319; -- Blessed Strikes
UPDATE `spell_template` SET `effectItemType3` = 137438953472 WHERE `entry` = 51319; -- Blessed Strikes
UPDATE `spell_template` SET `effectItemType2` = 137438953472 WHERE `entry` = 51320; -- Blessed Strikes
UPDATE `spell_template` SET `effectItemType3` = 137438953472 WHERE `entry` = 51320; -- Blessed Strikes
UPDATE `spell_template` SET `effectItemType2` = 137438953472 WHERE `entry` = 51321; -- Blessed Strikes
UPDATE `spell_template` SET `effectItemType3` = 137438953472 WHERE `entry` = 51321; -- Blessed Strikes
UPDATE `spell_template` SET `effectItemType1` = 274877906944 WHERE `entry` = 51334; -- Improved Hand of Reckoning
UPDATE `spell_template` SET `effectItemType1` = 274877906944 WHERE `entry` = 51335; -- Improved Hand of Reckoning
UPDATE `spell_template` SET `effectItemType2` = 4294967296 WHERE `entry` = 51341; -- Righteous Strikes
UPDATE `spell_template` SET `effectItemType3` = 4294967296 WHERE `entry` = 51341; -- Righteous Strikes
UPDATE `spell_template` SET `effectItemType2` = 4294967296 WHERE `entry` = 51342; -- Righteous Strikes
UPDATE `spell_template` SET `effectItemType3` = 4294967296 WHERE `entry` = 51342; -- Righteous Strikes
UPDATE `spell_template` SET `effectItemType2` = 4294967296 WHERE `entry` = 51343; -- Righteous Strikes
UPDATE `spell_template` SET `effectItemType3` = 4294967296 WHERE `entry` = 51343; -- Righteous Strikes
UPDATE `spell_template` SET `effectItemType2` = 4294967296 WHERE `entry` = 51344; -- Righteous Strikes
UPDATE `spell_template` SET `effectItemType3` = 4294967296 WHERE `entry` = 51344; -- Righteous Strikes
UPDATE `spell_template` SET `effectItemType2` = 4294967296 WHERE `entry` = 51345; -- Righteous Strikes
UPDATE `spell_template` SET `effectItemType3` = 4294967296 WHERE `entry` = 51345; -- Righteous Strikes
UPDATE `spell_template` SET `effectItemType2` = 34359738368 WHERE `entry` = 51355; -- Vengeful Strikes
UPDATE `spell_template` SET `effectItemType3` = 549755813888 WHERE `entry` = 51355; -- Vengeful Strikes
UPDATE `spell_template` SET `effectItemType2` = 34359738368 WHERE `entry` = 51356; -- Vengeful Strikes
UPDATE `spell_template` SET `effectItemType3` = 549755813888 WHERE `entry` = 51356; -- Vengeful Strikes
UPDATE `spell_template` SET `effectItemType2` = 34359738368 WHERE `entry` = 51357; -- Vengeful Strikes
UPDATE `spell_template` SET `effectItemType3` = 549755813888 WHERE `entry` = 51357; -- Vengeful Strikes
UPDATE `spell_template` SET `effectItemType2` = 34359738368 WHERE `entry` = 51358; -- Vengeful Strikes
UPDATE `spell_template` SET `effectItemType3` = 549755813888 WHERE `entry` = 51358; -- Vengeful Strikes
UPDATE `spell_template` SET `effectItemType2` = 34359738368 WHERE `entry` = 51359; -- Vengeful Strikes
UPDATE `spell_template` SET `effectItemType3` = 549755813888 WHERE `entry` = 51359; -- Vengeful Strikes
UPDATE `spell_template` SET `effectItemType1` = 68719607808 WHERE `entry` = 51515; -- Improved Marksmanship
UPDATE `spell_template` SET `effectItemType1` = 68719607808 WHERE `entry` = 51516; -- Improved Marksmanship
UPDATE `spell_template` SET `effectItemType1` = 420906795330 WHERE `entry` = 51570; -- Resourcefulness
UPDATE `spell_template` SET `effectItemType1` = 420906795330 WHERE `entry` = 51571; -- Resourcefulness
UPDATE `spell_template` SET `effectItemType1` = 420906795330 WHERE `entry` = 51572; -- Resourcefulness
UPDATE `spell_template` SET `effectItemType1` = 420906795330 WHERE `entry` = 51573; -- Resourcefulness
UPDATE `spell_template` SET `effectItemType1` = 420906795330 WHERE `entry` = 51574; -- Resourcefulness
UPDATE `spell_template` SET `effectItemType2` = 4 WHERE `entry` = 51586; -- Untamed Trapper
UPDATE `spell_template` SET `effectItemType1` = 4328521728 WHERE `entry` = 51598; -- Improved Shield Slam
UPDATE `spell_template` SET `effectItemType1` = 4328521728 WHERE `entry` = 51599; -- Improved Shield Slam
UPDATE `spell_template` SET `effectItemType1` = 34359738368 WHERE `entry` = 51616; -- Ravager
UPDATE `spell_template` SET `effectItemType1` = 34359738368 WHERE `entry` = 51617; -- Ravager
UPDATE `spell_template` SET `effectItemType1` = 34359738368 WHERE `entry` = 51618; -- Ravager
UPDATE `spell_template` SET `effectItemType1` = 34401681408 WHERE `entry` = 51709; -- Nether Studies
UPDATE `spell_template` SET `effectItemType1` = 34401681408 WHERE `entry` = 51710; -- Nether Studies
UPDATE `spell_template` SET `effectItemType1` = 34401681408 WHERE `entry` = 51711; -- Nether Studies
UPDATE `spell_template` SET `effectItemType1` = 137438953472 WHERE `entry` = 51712; -- Improved Stones
UPDATE `spell_template` SET `effectItemType2` = 68719476736 WHERE `entry` = 51712; -- Improved Stones
UPDATE `spell_template` SET `effectItemType1` = 137438953472 WHERE `entry` = 51713; -- Improved Stones
UPDATE `spell_template` SET `effectItemType2` = 68719476736 WHERE `entry` = 51713; -- Improved Stones
UPDATE `spell_template` SET `effectItemType1` = 10737418240 WHERE `entry` = 51789; -- Oracle Chastise Duration
UPDATE `spell_template` SET `effectItemType1` = 17179870208 WHERE `entry` = 51818; -- Improved Judgement Righteous Command 1
UPDATE `spell_template` SET `effectItemType1` = 17179870208 WHERE `entry` = 51819; -- Improved Judgement Righteous Command 2
UPDATE `spell_template` SET `effectItemType1` = 1099511627776 WHERE `entry` = 51822; -- Exorcism Hit Chance Bonus
UPDATE `spell_template` SET `effectItemType1` = 1099511627776 WHERE `entry` = 51823; -- Exorcism Cooldown Reduction
UPDATE `spell_template` SET `effectItemType1` = 2199023255552 WHERE `entry` = 51832; -- Holy Might Strength Bonus
UPDATE `spell_template` SET `effectItemType1` = 6597069766656 WHERE `entry` = 51841; -- Stormstrike Lightning Strike Cooldown Bonus
UPDATE `spell_template` SET `effectItemType1` = 70368744177664 WHERE `entry` = 51894; -- Improved Spirit Link
UPDATE `spell_template` SET `effectItemType1` = 0 WHERE `entry` = 51979; -- Accelerated Arcana (Part 2)
UPDATE `spell_template` SET `effectItemType1` = 10737418240 WHERE `entry` = 51980; -- Accelerated Arcana (Part 3)
UPDATE `spell_template` SET `effectItemType1` = 1099511627776 WHERE `entry` = 52342; -- Improved Balance of All Things
UPDATE `spell_template` SET `effectItemType1` = 8589934592 WHERE `entry` = 52346; -- Swiftmend Reduced Cooldown
UPDATE `spell_template` SET `effectItemType1` = 68719476736 WHERE `entry` = 52351; -- Tiger's Fury Reduced Cost
UPDATE `spell_template` SET `effectItemType1` = 137438953472 WHERE `entry` = 52355; -- Savage Bite Cost Reduction
UPDATE `spell_template` SET `effectItemType1` = 34359738368 WHERE `entry` = 52363; -- Druid Taunt Hit Chance Bonus
UPDATE `spell_template` SET `effectItemType1` = 34360262656 WHERE `entry` = 52500; -- Flash Freeze
UPDATE `spell_template` SET `effectItemType2` = 34360262656 WHERE `entry` = 52500; -- Flash Freeze
UPDATE `spell_template` SET `effectItemType2` = 268558336 WHERE `entry` = 52531; -- Envenom
UPDATE `spell_template` SET `effectItemType3` = 268558336 WHERE `entry` = 52531; -- Envenom
UPDATE `spell_template` SET `effectItemType1` = 274877906944 WHERE `entry` = 52598; -- Improved Resonance Cascade
UPDATE `spell_template` SET `effectItemType1` = 4294967298 WHERE `entry` = 52601; -- Nemesis Corruption and Siphon Life
UPDATE `spell_template` SET `effectItemType1` = 8589938688 WHERE `entry` = 52602; -- Multishot and Carve Cooldown
UPDATE `spell_template` SET `effectItemType1` = 274877906944 WHERE `entry` = 52604; -- Dark Harvest Cooldown
UPDATE `spell_template` SET `effectItemType1` = 10737418240 WHERE `entry` = 52605; -- Improved Curse of Doom
UPDATE `spell_template` SET `effectItemType2` = 10737418240 WHERE `entry` = 52605; -- Improved Curse of Doom
UPDATE `spell_template` SET `effectItemType3` = 10737418240 WHERE `entry` = 52605; -- Improved Curse of Doom
UPDATE `spell_template` SET `effectItemType2` = 4294967296 WHERE `entry` = 52628; -- Improved Siphon Life
UPDATE `spell_template` SET `effectItemType1` = 68719476738 WHERE `entry` = 52684; -- Steady Shot and Raptor Strike Crit Bonus
UPDATE `spell_template` SET `effectItemType1` = 4398046511104 WHERE `entry` = 52698; -- T2.5 Set Bonus - Hammer of Wrath
UPDATE `spell_template` SET `effectItemType1` = 274877906944 WHERE `entry` = 52868; -- Idol of Brambleskin
UPDATE `spell_template` SET `effectItemType1` = 2199023255552 WHERE `entry` = 52871; -- Totem of Thundercall
UPDATE `spell_template` SET `effectItemType1` = 2251799813685248 WHERE `entry` = 52879; -- Totem of Distant Tremors
UPDATE `spell_template` SET `effectItemType2` = 2251799813685248 WHERE `entry` = 52879; -- Totem of Distant Tremors
UPDATE `spell_template` SET `effectItemType1` = 34359738368 WHERE `entry` = 52888; -- Improved Enlightened
UPDATE `spell_template` SET `effectItemType1` = 5497558138880 WHERE `entry` = 52936; -- Searing Radiance Passive
UPDATE `spell_template` SET `effectItemType2` = 10737418240 WHERE `entry` = 52940; -- Blessed Wildfire - Chastise
UPDATE `spell_template` SET `effectItemType1` = 34359738368 WHERE `entry` = 53204; -- Whirlwind Extra Targets
UPDATE `spell_template` SET `effectItemType1` = 206158430208 WHERE `entry` = 53206; -- Sweeping Strikes Death Wish Cost Reduction
UPDATE `spell_template` SET `effectItemType1` = 1099511627776 WHERE `entry` = 58238; -- Call of Earth
UPDATE `spell_template` SET `effectItemType1` = 1099511627776 WHERE `entry` = 58239; -- Call of Earth
UPDATE `spell_template` SET `effectItemType1` = 9007267974219776 WHERE `entry` = 58240; -- Ancient Rites (Cooldown)
UPDATE `spell_template` SET `effectItemType1` = 9007199254740992 WHERE `entry` = 58241; -- Ancient Rites (Totemic Slam)

-- ==============================================
-- FILE: t1181_zz_transport_177233_period.sql
-- ==============================================
-- Feathermoon's boat (transport 177233): the period that the path generator computes
-- Thorsten42/vmangos (tortoise-1181), commit "Transports: Tortoise path ids and the client's path length".
-- The generator stops at the first non-consecutive TaxiPathNode record, as the client does, so the
-- path of this boat is shorter than the old computation made it. The core compares the two at load.
UPDATE `transports` SET `period` = 255387 WHERE `entry` = 177233;

