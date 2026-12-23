-- Moonwhisper Coast (map 1): the scripts of mod-zone-moonwhisper-coast as rows -- the three site credits of quest 41970
-- "The Missing Caravans", and Elder Starstrider's 63083 celebration at the accept of quest 42085 "The Moonhoof
-- Celebration". From fork/1181dev ad8d142a7.
--
-- The C++ keeps its names (npc_elder_starstrider, at_moonwhisper_missing_caravans and the player script
-- player_moonwhisper_missing_caravans): mod-zone-moonwhisper-coast is the switch, read once as the world starts
-- (mod_zone_moonwhisper_coast_loader.cpp:15, mod-zone-moonwhisper-coast.Enable). Loaded, the core still runs 42085's
-- start script after the module's accept hook (Player.cpp:14993, :15001-15003), so the script ends at its first step
-- (condition 230121, SCRIPT_LOADED reversed on Starstrider: true only while no script holds his name). The trigger script
-- returns true on each credit, so the core skips the trigger rows then (MiscHandler.cpp:799-804). Both the module's update
-- hook and the tick credit the first caravan: the objective holds 1, so the second credit finds it full. Not loaded, the rows
-- run. Nothing here touches a template or a script name. One quest flag is set, at the end: 42085's SpecialFlags 2.
--
-- The C++ (moonwhisper_coast.cpp:438-487): a living non-GM player, not stealthed, with 41970 incomplete, gets credit 51691
-- within 5 yd (2D) of (8495.28, -5853.27) and 5 yd of z 0.197, 51692 at trigger 5660 and 51693 at trigger 5661.
-- (:105-436): accepting 42085 from Starstrider sets his npc flags to 0, makes him passive and invulnerable and he yells
-- 2593100. Eight celebrators 63093 appear at eight points over 0-15 s (drawn), passive and invulnerable. With the last
-- he emotes 2593101. 8 s later the ancestor 63202 appears, 1 s later he channels 51187 on it, then three random celebrators
-- each say one of 2593102-2593104, 1 s apart. The ancestor says 2593105-2593114 (2593107 a text emote) over 98 s, bows 8 s
-- after the last, and goes 10 s later as the channel stops. The celebrators go one a second in a shuffled order, then his
-- npc flags, unit flags and react state come back, and the player who accepted, still on the map with 42085 incomplete,
-- gets it complete (moonwhisper_coast.cpp:356-361 at 8bb8a7b11). 42085 has no objective: as an event quest
-- (SpecialFlags 2) it waits for that credit, where without the flag the core would complete it at the accept.
-- As rows:
--   map_player_script (map 1, tick every 250 ms, alive and not GM, condition 6300007) -> generic script 6300001: credit 51691.
--   areatrigger_generic_script 5660 -> 6300002 (51692) and 5661 -> 6300003 (51693), alive and not GM, condition 6300008.
--   quest_start_scripts 42085: the gate (no module, no celebration running: 6300014), the flags, the yell, the summons
--   every 2 s from 0 to 14 (each timed to go in the C++ order's seconds), Starstrider's mark (his data 0 = 42085) while
--   it runs, the emote at 14, the ancestor at 22 (gone at 143), the channel at 23, the celebrator lines at 24-26, the
--   ancestor's lines at 27-125, each after a check that ends the event at once with no ancestor there (6300017: the
--   end script 6300041, then the rest stops), the bow at 133, the channel's end at 143, the flags back, the credit
--   and the mark cleared at 152.
--   generic script 6300040: each summon's own, passive and invulnerable, marked as the celebration's (data 0 = 6300040).
--   generic script 6300041: the early end, as FinishEvent: the credit, the flags back, the channel stopped, the
--   marked summons gone (6300042, each found summon despawns) and the mark cleared.
--   conditions 6300001 (41970 incomplete), 6300002 (no stealth aura), 6300003 (the spot), 6300004 and 6300005 (the
--   height band), 6300006, 6300007 and 6300008 (their ANDs), 6300009 (42085 incomplete), 6300010 (the player on
--   Starstrider's map), 6300011 (their AND, the credit's), 6300012 (a marked summon), 6300013 and 6300014 (no
--   celebration runs, the gate), 6300015-6300017 (no ancestor, alive or dead, within 30 yd of Starstrider).
-- Known differences from the C++ are in the README.
--
-- Ids: 6300001-6300099: free in the line's sql/, modules/ and src/. Quest start script 42085 is the quest's number, which its
-- StartScript names already.
-- Load: run into the world database, then restart the world server (the rule tables are read at start). Each id is
-- deleted before it is inserted, so it is safe to run twice. moonwhisper_coast_restore.sql puts back what it changes.

DELETE FROM `conditions` WHERE `condition_entry` IN (6300001, 6300002, 6300003, 6300004, 6300005, 6300006, 6300007, 6300008, 6300009, 6300010, 6300011, 6300012, 6300013, 6300014, 6300015, 6300016, 6300017);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(6300001, 9, 41970, 1, 0, 0, 0),
(6300002, 77, 16, 0, 0, 0, 3),
(6300003, 66, 849528, -585327, 5, 0, 0),
(6300004, 68, -5, 0, 0, 0, 0),
(6300005, 68, 5, 1, 0, 0, 0),
(6300006, -1, 6300003, 6300004, 6300001, 6300002, 0),
(6300007, -1, 6300006, 6300005, 0, 0, 0),
(6300008, -1, 6300001, 6300002, 0, 0, 0),
(6300009, 9, 42085, 1, 0, 0, 0),
(6300010, 25, 0, 60000, 0, 0, 1),
(6300011, -1, 6300009, 6300010, 0, 0, 0),
(6300012, 71, 0, 6300040, 0, 0, 0),
(6300013, 71, 0, 42085, 0, 0, 3),
(6300014, -1, 230121, 6300013, 0, 0, 0),
(6300015, 20, 63202, 30, 0, 0, 2),
(6300016, 20, 63202, 30, 1, 0, 2),
(6300017, -2, 6300015, 6300016, 0, 0, 1);
-- the shared condition other rows migrations write under the same entry: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3);

DELETE FROM `generic_scripts` WHERE `id` IN (6300001, 6300002, 6300003, 6300040, 6300041, 6300042);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(6300001, 0, 0, 8, 51691, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first caravan: credit 51691 (moonwhisper_coast.cpp:458)'),
(6300002, 0, 0, 8, 51692, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the second caravan, trigger 5660: credit 51692 (moonwhisper_coast.cpp:477-479)'),
(6300003, 0, 0, 8, 51693, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the third caravan, trigger 5661: credit 51693 (moonwhisper_coast.cpp:480-482)'),
(6300040, 0, 0, 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the summon passive (moonwhisper_coast.cpp:217, :242, :367)'),
(6300040, 0, 1, 4, 46, 197376, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the summon immune to players and to NPCs, not attackable, pacified (moonwhisper_coast.cpp:369)'),
(6300040, 0, 2, 114, 0, 6300040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the summon marked as the celebration''s (moonwhisper_coast.cpp:231, :256)'),
(6300041, 0, 0, 7, 42085, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6300011, 'the early end credit: 42085 complete for the accepting player while incomplete, on this map (moonwhisper_coast.cpp:358-361)'),
(6300041, 0, 1, 4, 147, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gossip and quest giver back (moonwhisper_coast.cpp:387)'),
(6300041, 0, 2, 4, 46, 197376, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the four unit flags off (moonwhisper_coast.cpp:388)'),
(6300041, 0, 3, 59, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'react state back to aggressive (moonwhisper_coast.cpp:389)'),
(6300041, 0, 4, 5, 0, 51187, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the channel stopped (moonwhisper_coast.cpp:390)'),
(6300041, 0, 5, 68, 6300042, 2, 63093, 0, 0, 0, 0, 0, 6300012, 0, 0, 0, 0, 0, 0, 0, 0, 'the celebration''s celebrators gone (moonwhisper_coast.cpp:365, :428-431)'),
(6300041, 0, 6, 68, 6300042, 2, 63202, 0, 0, 0, 0, 0, 6300012, 0, 0, 0, 0, 0, 0, 0, 0, 'the celebration''s ancestor gone (moonwhisper_coast.cpp:365, :424-425)'),
(6300041, 0, 7, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the mark cleared: no celebration runs (moonwhisper_coast.cpp:375)'),
(6300042, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a marked summon of the celebration gone (moonwhisper_coast.cpp:425, :430)');

DELETE FROM `map_player_script` WHERE `map_id` = 1 AND `event` = 2 AND `script_id` = 6300001;
INSERT INTO `map_player_script`
(`map_id`, `event`, `script_id`, `condition_id`, `flags`, `interval`, `comment`)
VALUES
(1, 2, 6300001, 6300007, 3, 250, 'Moonwhisper Coast: the first caravan, credit 51691 within 5 yd of the spot (every 250 ms)');

DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` IN (5660, 5661) AND `script_id` IN (6300002, 6300003);
INSERT INTO `areatrigger_generic_script`
(`trigger_id`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(5660, 6300002, 6300008, 3, 'Moonwhisper Coast: the second caravan, credit 51692'),
(5661, 6300003, 6300008, 3, 'Moonwhisper Coast: the third caravan, credit 51693');

DELETE FROM `quest_start_scripts` WHERE `id` = 42085;
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(42085, 0, 0, 32, 6300014, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_elder_starstrider (its C++ runs the event, moonwhisper_coast.cpp:427-436) or while a celebration runs (moonwhisper_coast.cpp:136-137)'),
(42085, 0, 1, 4, 147, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no gossip and no quest giver flag for the event (moonwhisper_coast.cpp:140)'),
(42085, 0, 2, 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'passive (moonwhisper_coast.cpp:141, :367)'),
(42085, 0, 3, 4, 46, 197376, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'immune to players and to NPCs, not attackable, pacified (moonwhisper_coast.cpp:369)'),
(42085, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 2593100, 0, 0, 0, 0, 0, 0, 0, 0, 'Elder Starstrider yells 2593100 (moonwhisper_coast.cpp:142)'),
(42085, 0, 5, 10, 63093, 144000, 0, 0, 0, 0, 0, 0, 0, 6300040, -1, 3, 8313.31, -5285.33, 48.9957, 5.5832, 0, 'Moonhoof Celebrator 1 of 8 at its point, gone at second 144, its script passive (moonwhisper_coast.cpp:214-218, :334)'),
(42085, 0, 6, 114, 0, 42085, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Starstrider marked: a celebration runs (moonwhisper_coast.cpp:142)'),
(42085, 2, 0, 10, 63093, 143000, 0, 0, 0, 0, 0, 0, 0, 6300040, -1, 3, 8321.75, -5288.21, 48.9053, 5.2376, 0, 'Moonhoof Celebrator 2 of 8 at its point, gone at second 145, its script passive (moonwhisper_coast.cpp:214-218, :334)'),
(42085, 4, 0, 10, 63093, 142000, 0, 0, 0, 0, 0, 0, 0, 6300040, -1, 3, 8314.87, -5290.64, 47.803, 5.8228, 0, 'Moonhoof Celebrator 3 of 8 at its point, gone at second 146, its script passive (moonwhisper_coast.cpp:214-218, :334)'),
(42085, 6, 0, 10, 63093, 141000, 0, 0, 0, 0, 0, 0, 0, 6300040, -1, 3, 8317.51, -5298.32, 46.5656, 5.9995, 0, 'Moonhoof Celebrator 4 of 8 at its point, gone at second 147, its script passive (moonwhisper_coast.cpp:214-218, :334)'),
(42085, 8, 0, 10, 63093, 140000, 0, 0, 0, 0, 0, 0, 0, 6300040, -1, 3, 8307.52, -5302.32, 47.6486, 6.239, 0, 'Moonhoof Celebrator 5 of 8 at its point, gone at second 148, its script passive (moonwhisper_coast.cpp:214-218, :334)'),
(42085, 10, 0, 10, 63093, 139000, 0, 0, 0, 0, 0, 0, 0, 6300040, -1, 3, 8311.91, -5302.39, 47.381, 0.0304, 0, 'Moonhoof Celebrator 6 of 8 at its point, gone at second 149, its script passive (moonwhisper_coast.cpp:214-218, :334)'),
(42085, 12, 0, 10, 63093, 138000, 0, 0, 0, 0, 0, 0, 0, 6300040, -1, 3, 8317.24, -5305.32, 47.3404, 0.1404, 0, 'Moonhoof Celebrator 7 of 8 at its point, gone at second 150, its script passive (moonwhisper_coast.cpp:214-218, :334)'),
(42085, 14, 0, 10, 63093, 137000, 0, 0, 0, 0, 0, 0, 0, 6300040, -1, 3, 8321.42, -5309.38, 47.65074, 0.7569, 0, 'Moonhoof Celebrator 8 of 8 at its point, gone at second 151, its script passive (moonwhisper_coast.cpp:214-218, :334)'),
(42085, 14, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 2593101, 0, 0, 0, 0, 0, 0, 0, 0, 'Starstrider emotes 2593101 after the last summon (moonwhisper_coast.cpp:229)'),
(42085, 22, 0, 10, 63202, 121000, 0, 0, 0, 0, 0, 0, 0, 6300040, -1, 3, 8327.3, -5299.56, 46.6297, 2.854, 0, 'the Embodiment of Ancestors 8 s later, gone at second 143, its script passive (moonwhisper_coast.cpp:231, :240-243, :315)'),
(42085, 23, 0, 15, 51187, 0, 0, 0, 63202, 30, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Starstrider channels 51187 on the ancestor (moonwhisper_coast.cpp:247, :252-253)'),
(42085, 24, 0, 0, 0, 0, 0, 0, 63093, 27, 26, 2, 2593102, 2593103, 2593104, 0, 0, 0, 0, 0, 0, 'a random celebrator says one of 2593102-2593104 (moonwhisper_coast.cpp:259-266)'),
(42085, 25, 0, 0, 0, 0, 0, 0, 63093, 27, 26, 2, 2593102, 2593103, 2593104, 0, 0, 0, 0, 0, 0, 'a random celebrator says one of 2593102-2593104 (moonwhisper_coast.cpp:259-266)'),
(42085, 26, 0, 0, 0, 0, 0, 0, 63093, 27, 26, 2, 2593102, 2593103, 2593104, 0, 0, 0, 0, 0, 0, 'a random celebrator says one of 2593102-2593104 (moonwhisper_coast.cpp:259-266)'),
(42085, 27, 0, 39, 6300041, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 6300017, 'no ancestor there: the event ends at once (moonwhisper_coast.cpp:283-287)'),
(42085, 27, 1, 32, 6300017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no ancestor there: the rest of the celebration stops (moonwhisper_coast.cpp:286-287)'),
(42085, 27, 2, 0, 0, 0, 0, 0, 63202, 30, 8, 2, 2593105, 0, 0, 0, 0, 0, 0, 0, 0, 'the ancestor says 2593105 (moonwhisper_coast.cpp:279)'),
(42085, 37, 0, 39, 6300041, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 6300017, 'no ancestor there: the event ends at once (moonwhisper_coast.cpp:283-287)'),
(42085, 37, 1, 32, 6300017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no ancestor there: the rest of the celebration stops (moonwhisper_coast.cpp:286-287)'),
(42085, 37, 2, 0, 0, 0, 0, 0, 63202, 30, 8, 2, 2593106, 0, 0, 0, 0, 0, 0, 0, 0, 'the ancestor says 2593106 (moonwhisper_coast.cpp:289)'),
(42085, 47, 0, 39, 6300041, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 6300017, 'no ancestor there: the event ends at once (moonwhisper_coast.cpp:283-287)'),
(42085, 47, 1, 32, 6300017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no ancestor there: the rest of the celebration stops (moonwhisper_coast.cpp:286-287)'),
(42085, 47, 2, 0, 2, 0, 0, 0, 63202, 30, 8, 2, 2593107, 0, 0, 0, 0, 0, 0, 0, 0, 'the ancestor emotes 2593107 (moonwhisper_coast.cpp:286-287)'),
(42085, 52, 0, 39, 6300041, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 6300017, 'no ancestor there: the event ends at once (moonwhisper_coast.cpp:283-287)'),
(42085, 52, 1, 32, 6300017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no ancestor there: the rest of the celebration stops (moonwhisper_coast.cpp:286-287)'),
(42085, 52, 2, 0, 0, 0, 0, 0, 63202, 30, 8, 2, 2593108, 0, 0, 0, 0, 0, 0, 0, 0, 'the ancestor says 2593108 (moonwhisper_coast.cpp:289)'),
(42085, 67, 0, 39, 6300041, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 6300017, 'no ancestor there: the event ends at once (moonwhisper_coast.cpp:283-287)'),
(42085, 67, 1, 32, 6300017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no ancestor there: the rest of the celebration stops (moonwhisper_coast.cpp:286-287)'),
(42085, 67, 2, 0, 0, 0, 0, 0, 63202, 30, 8, 2, 2593109, 0, 0, 0, 0, 0, 0, 0, 0, 'the ancestor says 2593109 (moonwhisper_coast.cpp:289)'),
(42085, 77, 0, 39, 6300041, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 6300017, 'no ancestor there: the event ends at once (moonwhisper_coast.cpp:283-287)'),
(42085, 77, 1, 32, 6300017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no ancestor there: the rest of the celebration stops (moonwhisper_coast.cpp:286-287)'),
(42085, 77, 2, 0, 0, 0, 0, 0, 63202, 30, 8, 2, 2593110, 0, 0, 0, 0, 0, 0, 0, 0, 'the ancestor says 2593110 (moonwhisper_coast.cpp:289)'),
(42085, 92, 0, 39, 6300041, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 6300017, 'no ancestor there: the event ends at once (moonwhisper_coast.cpp:283-287)'),
(42085, 92, 1, 32, 6300017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no ancestor there: the rest of the celebration stops (moonwhisper_coast.cpp:286-287)'),
(42085, 92, 2, 0, 0, 0, 0, 0, 63202, 30, 8, 2, 2593111, 0, 0, 0, 0, 0, 0, 0, 0, 'the ancestor says 2593111 (moonwhisper_coast.cpp:289)'),
(42085, 102, 0, 39, 6300041, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 6300017, 'no ancestor there: the event ends at once (moonwhisper_coast.cpp:283-287)'),
(42085, 102, 1, 32, 6300017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no ancestor there: the rest of the celebration stops (moonwhisper_coast.cpp:286-287)'),
(42085, 102, 2, 0, 0, 0, 0, 0, 63202, 30, 8, 2, 2593112, 0, 0, 0, 0, 0, 0, 0, 0, 'the ancestor says 2593112 (moonwhisper_coast.cpp:289)'),
(42085, 117, 0, 39, 6300041, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 6300017, 'no ancestor there: the event ends at once (moonwhisper_coast.cpp:283-287)'),
(42085, 117, 1, 32, 6300017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no ancestor there: the rest of the celebration stops (moonwhisper_coast.cpp:286-287)'),
(42085, 117, 2, 0, 0, 0, 0, 0, 63202, 30, 8, 2, 2593113, 0, 0, 0, 0, 0, 0, 0, 0, 'the ancestor says 2593113 (moonwhisper_coast.cpp:289)'),
(42085, 125, 0, 39, 6300041, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 6300017, 'no ancestor there: the event ends at once (moonwhisper_coast.cpp:283-287)'),
(42085, 125, 1, 32, 6300017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no ancestor there: the rest of the celebration stops (moonwhisper_coast.cpp:286-287)'),
(42085, 125, 2, 0, 0, 0, 0, 0, 63202, 30, 8, 2, 2593114, 0, 0, 0, 0, 0, 0, 0, 0, 'the ancestor says 2593114 (moonwhisper_coast.cpp:289)'),
(42085, 133, 0, 1, 2, 0, 0, 0, 63202, 30, 8, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the ancestor bows (moonwhisper_coast.cpp:298-299, :306)'),
(42085, 143, 0, 5, 0, 51187, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the channel stops as the ancestor goes (moonwhisper_coast.cpp:309, :315-318)'),
(42085, 152, 0, 4, 147, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gossip and quest giver back, the last celebrator gone a second before (moonwhisper_coast.cpp:340, :374)'),
(42085, 152, 1, 4, 46, 197376, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the four unit flags off (moonwhisper_coast.cpp:375)'),
(42085, 152, 2, 59, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'react state back to aggressive, the default the C++ stored (moonwhisper_coast.cpp:83, :376)'),
(42085, 152, 3, 5, 0, 51187, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the channel stopped again (moonwhisper_coast.cpp:377)'),
(42085, 152, 4, 7, 42085, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6300011, 'the end credit: 42085 complete for the accepting player while it is incomplete and he is on this map (moonwhisper_coast.cpp:356-361)'),
(42085, 152, 5, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the mark cleared: no celebration runs (moonwhisper_coast.cpp:375)');

-- 42085 an event quest: complete only by the credit at the end (the C++ worlds need this flag too, so the restore
-- leaves it). Only while it holds the flags 20260507165648 wrote.
UPDATE `quest_template` SET `SpecialFlags` = `SpecialFlags` | 2
WHERE `entry` = 42085 AND `StartScript` = 42085 AND `SpecialFlags` = 0;
