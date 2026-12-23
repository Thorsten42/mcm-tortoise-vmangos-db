-- Blackrock Depths (map 230), its bosses, the arena, the Tomb of Seven and its objects: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/blackrock_depths.py from d6_world; blackrock_depths_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names (AM1). The world picks the mode, not a switch on a running world (BRD2 item 30):
-- with mod-blackrock-depths loaded (its conf's Enable, read at start) the C++ runs -- a script found by name comes
-- first -- and these rows stay idle; without it the names find no script and the creatures run these rows (their
-- ai_name). `module unload` on a running world is not the switch: the map keeps the store it was made with.
--
-- Map 230 runs these rows as a whole since B289 box 2: without the module the map gets the generic store (AC7)
-- and instance_blackrock_depths, Grimstone and the Ring of Law are rows too. A rule of a creature with a script
-- name runs only on such a map (condition 43001, 63: the rows' store); the objects' rows wait for their own C++
-- script to be absent (230000, 62 reversed), so neither runs beside the C++ (BRD2 items 32, 33).
-- The Tomb dwarves' reached-home rows wrote slot 4, the Lyceum;
-- they write the Tomb (3) now, and only while it is in progress. A failed Tomb sets the seven back with
-- IMMUNE_TO_PLAYER again, as the C++ now does (BRD2 item 4); a call still due when the Tomb was started again
-- within 30 s runs with the new one. A dwarf fails the Tomb as it reaches home (the C++ also checked the last one
-- called for a victim). The Emperor's Hand of Thaurissan goes at a random player but the top of his threat list,
-- none when he has only one, as the C++ now does (BRD2 item 8); Doomgrip drinks his potion himself (BRD2 item 17).
-- The braziers do not repeat the Lyceum's yell once it is done; the portrait's keeper, the
-- relic coffer's Doomgrip and the kegs' Hurley come once (the C++ could summon more after). The bridge's
-- second guardsman runs at the player too (the C++ had him follow the first); Angerforge's Anvilrage follow
-- the nearest general within 100 yd. Gnashjaw and the voidwalkers fight as summons do.
-- The Grim Guzzler: Rocknot's 1.5 s pauses are 2 s, his and Nagmara's potion casts are tried once (the C++
-- retried them until they took); Nagmara follows him and is looked for every second within 5 yd in 3D (the
-- C++ measured 2D); she marks the Nagmara slot (32) special as she arrives and in progress 9 s on, where the
-- C++ set it after her cast and Rocknot set it in progress; done comes at 9 s, so the first kiss is at 9 s as
-- in the C++, and the kisses need her within 3 yd of the stair spot. Rocknot skips waypoint 1 (the spot of
-- waypoint 0); with Nagmara gone on the stair path he stops rather than falls back. Plugger's pick-pocket
-- yell comes 5 s on unless he is in combat by then. Phalanx is woken once (his gossip flag the mark), his
-- points are 1 and 2 (the C++ 0 and 1), and the patrol is called 10 s on only if he still lives.
-- The counters are the rows' own slots (kegs 42, ales 44, thefts 45, coffers 46; 43 is Flamelash's), read as at least 3 (12), where
-- the C++ read exactly 3; Plugger's death turns the patrons within 150 yd of him hostile (all 68 stand within 80
-- of his spawn) and their wander is set now, not made their default, so one that evades walks home and stands.
-- The jail break (quest 4322): the first escort as rows -- each leg a path of creature_movement_template, the
-- C++'s waypoint n the rule on MOVEMENT_INFORM (2, n), a stop a 3 s wait plus a script that idles him and sets
-- his home on the spot, the way on a rule that polls every second out of combat. A leg fails on a map event
-- (Windsor 230038, Reginald 230039): its escortee dead or gone, or -- out of combat -- every member lost, dead
-- or 100 yd off (Windsor's leg: or off the quest; Reginald's, as in the C++, ignores the quest). The doors are
-- read from the doors (open or shut), not from the C++'s bools. Approximations: Windsor, Dughal and Tobias
-- despawn for a week where the C++ made them invisible, and the supply crate is despawned, not deleted. A leg
-- is judged every second, not every 5 s; the members are the group when the leg began (one who joins later is
-- not counted, one who leaves counts while near and alive); a solo starter who abandons the quest fails the
-- escort (the C++'s solo test ignored the quest); a starter logged out no longer blocks the fail forever, but
-- with him gone the failure scripts have no target and do nothing. A leg ends after 4 h like a lost group.
-- After a fight the return point is the last waypoint reached, not where the fight began; no 40 yd assist of the
-- player (the escortee fights what attacks him). The credit goes to the members in the instance, alive, with
-- Reginald alive within 74 yd. A cell door used again reads as shut. Windsor's aggro lines all name the player
-- (only the third did in the C++; the others have no name in them). A cell opened while Reginald waits at it,
-- and a cell found open on his arrival, both set the guards on him; with only one of Jaz and Ograbisi alive he
-- waits, as the C++ did.
-- B289 box 2 (the instance and Grimstone as rows; Claude outputs/b289-blackrock-depths-rows-spec.md section 17):
-- the save layout of the C++ instance is not read (Q1); the tomb chest respawns in 3600 s (Q2); Theldren's group
-- comes whatever the Ring does (Q3); spell 27517 is one hook, event 2, its caster a player by condition 26906, as
-- the C++ (Q4); the coffers count to 46 (Q5); a player back after a wipe sets the boss on him by ATTACK_START (Q6);
-- the Flamelash spirit retry differs (Q7). Slot 55 is the rows' own: a fight is on, so the wipe poll runs; it is
-- cleared on the eighth mob's and the boss's death, so the 10 s and 5 s gaps are not read as a wipe. Grimstone is
-- despawned at the end of his path (the C++ DisappearAndDie). Theldren mode ends on Theldren's death only.
-- The ring also ends when its boss (or Theldren) despawns alive, as the C++'s `!boss` (BRD2 item 10): a
-- SUMMONED_JUST_DESPAWN rule per boss, run only while slot 51 is 1; the death rule sets it to 2, so a dead
-- boss's corpse leaving later does not end it twice. The kegs (42) and coffers (46) are saved, as the C++ now
-- keeps its two counts (BRD2 item 1); the ales and mugs start from 0 on a reload, as in the C++.
-- SUMMONED_JUST_DIED and SUMMONED_JUST_DESPAWN need one rule per summon entry.

CREATE TABLE IF NOT EXISTS `instance_hook_script` (
  `map` int unsigned NOT NULL COMMENT 'map_template.entry, a dungeon or raid',
  `event` tinyint unsigned NOT NULL DEFAULT 0 COMMENT '0 creature create (source and target the creature), 1 creature death (source the creature, target its killer), 2 custom spell cast (source the caster, target the target)',
  `entry` int unsigned NOT NULL COMMENT 'creature_template.entry (events 0 and 1) or spell_template.entry (event 2)',
  `script_id` int unsigned NOT NULL COMMENT 'generic_scripts.id',
  `condition_id` int unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry, of the target, the map and the source; 0 always',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`map`, `event`, `entry`, `script_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='Generic script rows started by an instance hook, where no instance script is loaded for the map';

CREATE TABLE IF NOT EXISTS `instance_data_slot` (
  `map` smallint unsigned NOT NULL COMMENT 'map_template.entry, a dungeon or raid',
  `slot` tinyint unsigned NOT NULL COMMENT 'the generic store''s slot, 0-63',
  `flags` int unsigned NOT NULL DEFAULT 0 COMMENT '0x1 IN_PROGRESS back to 0 on load, 0x2 an encounter',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT 'for the tools',
  PRIMARY KEY (`map`, `slot`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='trt E22, AC7: the generic instance store''s slots';

CREATE TABLE IF NOT EXISTS `gameobject_spawn_state` (
  `guid` int unsigned NOT NULL COMMENT 'gameobject.guid',
  `ord` tinyint unsigned NOT NULL DEFAULT 0 COMMENT 'rows apply in this order; later rows win',
  `condition_id` int unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry, map-scoped only; 0 always',
  `state` tinyint NOT NULL DEFAULT -1 COMMENT '-1 keeps the spawn''s own; 0 active (open), 1 ready (closed), 2 alternative',
  `flags_set` int unsigned NOT NULL DEFAULT 0 COMMENT 'GAMEOBJECT_FLAGS to set',
  `flags_clear` int unsigned NOT NULL DEFAULT 0 COMMENT 'GAMEOBJECT_FLAGS to clear',
  `despawn` tinyint unsigned NOT NULL DEFAULT 0 COMMENT '1: not spawned while the condition holds',
  `script_id` int unsigned NOT NULL DEFAULT 0 COMMENT 'generic_scripts.id started at spawn, the object source and target',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`guid`, `ord`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='trt E22, AC3: a gameobject''s state as it spawns';

CREATE TABLE IF NOT EXISTS `areatrigger_generic_script` (
  `trigger_id` int unsigned NOT NULL COMMENT 'areatrigger_template.id',
  `script_id` int unsigned NOT NULL COMMENT 'generic_scripts.id; the player is its source and target',
  `condition_id` int unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry, of the player; 0 always',
  `flags` int unsigned NOT NULL DEFAULT 0 COMMENT '0x1 alive only, 0x2 not for a game master',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`trigger_id`, `script_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='trt E22, AC8: an area trigger starting rows';


UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 8929;
UPDATE `creature_template` SET `spell_list_id` = 0 WHERE `entry` = 8983;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9018;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9019;
UPDATE `creature_template` SET `gossip_menu_id` = 902100 WHERE `entry` = 9021;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `gossip_menu_id` = 902200 WHERE `entry` = 9022;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9023;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9027;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9028;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9031;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9033;
UPDATE `creature_template` SET `gossip_menu_id` = 903700 WHERE `entry` = 9037;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `gossip_menu_id` = 903900 WHERE `entry` = 9039;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9476;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9499;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9500;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9502;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9503;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9537;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9541;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `gossip_menu_id` = 967900 WHERE `entry` = 9679;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9682;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9938;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10076;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10096;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 16049;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 16051;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 16052;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 16053;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 16055;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 16058;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 16059;

DELETE FROM `conditions` WHERE `condition_entry` IN (230004, 230005, 230012, 230014, 230020, 230021, 230022, 230023, 230032, 230033, 230052, 230060, 230080, 230091, 230092, 230093, 230095, 230096, 230097, 230098, 230099, 230100, 230101, 230102, 230103, 230106, 230107, 230108, 230109, 230110, 230111, 230112, 230113, 230114, 230117, 230119, 230120, 230122, 230123, 230124, 230125, 230127, 230128, 230129, 230131, 230132, 230133, 230134, 230135, 230136, 230137, 230138, 230139, 230140, 230141, 230142, 230144, 230145, 230146, 230147, 230148, 230150, 230151, 230152, 230153, 230154, 230155, 230156, 230157, 230158, 230159, 230160, 230161, 230162, 230163, 230164, 230165, 230166, 230167, 230168, 230169, 230170, 230171, 230172, 230173, 230174, 230175, 230176, 230177, 230178, 230179, 230180, 230181, 230182, 230183, 230184, 230185, 230186, 230187, 230188, 230189, 230190, 230191, 230194, 230195, 230197, 230201, 230202, 230203, 230204, 230205, 230206, 230207, 230208, 230210, 230211, 230212, 230213, 230214, 230215, 230217, 230218, 230219, 230220, 230221, 230222, 230223, 230224, 230226, 230227, 230230, 230231, 230233, 230234, 230235, 230236, 230237, 230239, 230241, 230242, 10230024, 10230025, 10230041, 10230051, 10230062, 10230070, 10230209, 10230216, 10230225, 10230228, 10230229, 10230232, 10230238, 10230240);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230004, -1, 116, 230003, 0, 0, 0),
(230005, 20, 9019, 200, 1, 0, 2),
(230012, 34, 3, 2, 0, 0, 0),
(230014, -1, 4623, 1000, 0, 0, 0),
(230020, 17, 14891, 1, 0, 0, 0),
(230021, 8, 4083, 0, 0, 0, 0),
(230022, 8, 4083, 0, 0, 0, 1),
(230023, 7, 186, 230, 0, 0, 0),
(10230024, -1, 3600104, 230021, 230023, 230020, 0),
(10230025, -1, 3600104, 230022, 230023, 0, 0),
(230032, 9, 4001, 1, 0, 0, 0),
(230033, 9, 4342, 1, 0, 0, 0),
(230190, 34, 42, 3, 1, 0, 0),
(10230041, -1, 230000, 230042, 0, 0, 0),
(230191, 34, 46, 12, 1, 0, 0),
(230052, 34, 7, 3, 0, 0, 1),
(10230051, -1, 230000, 230052, 0, 0, 0),
(230060, -1, 230000, 298, 0, 0, 0),
(10230062, -1, 230000, 230063, 230064, 0, 0),
(10230070, -1, 230000, 349003, 0, 0, 0),
(230080, 34, 33, 3, 0, 0, 1),
(230091, 34, 44, 3, 1, 0, 0),
(230092, 34, 44, 3, 1, 0, 1),
(230093, -1, 230090, 230092, 0, 0, 0),
(230095, 34, 32, 1, 0, 0, 1),
(230096, 31, 147, 1, 0, 0, 0),
(230097, 31, 147, 1, 0, 0, 1),
(230098, 20, 9503, 5, 0, 0, 2),
(230099, 34, 32, 0, 0, 0, 0),
(230100, -1, 230097, 230099, 230098, 0, 0),
(230101, 54, 878, -222, -50, 3, 2),
(230102, 34, 32, 3, 0, 0, 0),
(230103, -1, 230102, 230098, 230101, 0, 0),
(230106, 34, 34, 3, 0, 0, 0),
(230107, -2, 230105, 230106, 0, 0, 0),
(230108, -1, 1000, 230096, 0, 0, 0),
(230109, 34, 31, 3, 0, 0, 1),
(230110, -1, 230109, 1000, 0, 0, 0),
(230111, 34, 34, 4, 0, 0, 0),
(230112, 34, 34, 1, 0, 0, 1),
(230113, 34, 34, 3, 0, 0, 1),
(230114, -1, 230000, 230112, 230113, 0, 0),
(230117, 8, 4201, 0, 0, 0, 1),
(230194, 34, 45, 3, 1, 0, 0),
(230119, 50, 15380, 3600101, 0, 0, 0),
(230120, 50, 15380, 800010, 0, 0, 0),
(230122, 34, 38, 0, 0, 0, 0),
(230123, -1, 230121, 230122, 0, 0, 0),
(230124, 36, 230038, 0, 0, 0, 0),
(230125, 9, 4322, 1, 0, 0, 1),
(230127, -2, 230126, 230125, 0, 0, 0),
(230128, 47, 230038, 230127, 0, 0, 0),
(230129, -1, 999, 230128, 0, 0, 0),
(230131, -2, 230130, 230129, 0, 0, 0),
(230132, 50, 15605, 3600101, 0, 0, 0),
(230133, 50, 15605, 800010, 0, 0, 0),
(230134, 34, 39, 0, 0, 0, 0),
(230135, 34, 39, 0, 0, 0, 1),
(230136, -1, 230133, 230134, 0, 0, 0),
(230137, 54, 295, -93, -74, 3, 2),
(230138, 32, 0, 0, 0, 0, 0),
(230139, -1, 230137, 230138, 0, 0, 0),
(230140, -1, 230124, 230138, 230137, 230135, 0),
(230141, -1, 230121, 230124, 230134, 0, 0),
(230142, 9, 4322, 1, 0, 0, 0),
(230144, -1, 230142, 230143, 0, 0, 0),
(230145, 36, 230039, 0, 0, 0, 0),
(230146, 47, 230039, 230126, 0, 0, 0),
(230147, -1, 999, 230146, 0, 0, 0),
(230148, -2, 230130, 230147, 0, 0, 0),
(230150, 20, 9682, 74, 0, 0, 0),
(230151, -1, 116, 230150, 0, 0, 0),
(230152, 16, 9677, 0, 0, 0, 2),
(230153, 16, 9681, 0, 0, 0, 2),
(230154, -2, 230152, 230153, 0, 0, 0),
(230155, 16, 9678, 0, 0, 0, 2),
(230156, 16, 9680, 0, 0, 0, 2),
(230157, 50, 15304, 3600101, 0, 0, 0),
(230158, 50, 15304, 800010, 0, 0, 0),
(230159, 50, 15607, 3600101, 0, 0, 0),
(230160, 50, 15607, 800010, 0, 0, 0),
(230161, 50, 15628, 3600101, 0, 0, 0),
(230162, 50, 15628, 800010, 0, 0, 0),
(230163, 54, 593, -132, -69, 3, 2),
(230164, 54, 635, -153, -70, 3, 2),
(230165, 54, 549, -252, -70, 3, 2),
(230166, -1, 230163, 230138, 0, 0, 0),
(230167, -1, 230164, 230138, 0, 0, 0),
(230168, -1, 230165, 230138, 0, 0, 0),
(230169, 20, 9681, 40, 0, 0, 2),
(230170, 20, 9677, 40, 0, 0, 2),
(230171, 20, 9678, 40, 0, 0, 2),
(230172, 20, 9680, 40, 0, 0, 2),
(230173, 20, 9681, 40, 0, 0, 3),
(230174, 20, 9677, 40, 0, 0, 3),
(230175, 20, 9678, 40, 0, 0, 3),
(230176, 20, 9680, 40, 0, 0, 3),
(230177, -1, 230145, 230166, 230169, 230170, 0),
(230178, -1, 230145, 230167, 230171, 0, 0),
(230179, -1, 230145, 230168, 230172, 0, 0),
(230180, 34, 41, 0, 0, 0, 1),
(230181, 54, 554, -271, -74, 3, 2),
(230182, -1, 230145, 230138, 0, 0, 0),
(230183, -1, 230163, 230173, 230174, 0, 0),
(230184, -1, 230164, 230175, 0, 0, 0),
(230185, -1, 230165, 230176, 0, 0, 0),
(230186, -1, 230181, 230180, 0, 0, 0),
(230187, 50, 15645, 3600101, 0, 0, 0),
(230188, 50, 15645, 800010, 0, 0, 0),
(230189, 34, 38, 3, 0, 0, 0),
(230195, 1, 15064, 0, 0, 0, 2),
(230197, 34, 31, 4, 0, 0, 0),
(230201, -1, 43001, 230012, 0, 0, 0),
(230202, 8, 4362, 0, 0, 0, 1),
(230203, 8, 4003, 0, 0, 0, 1),
(230204, -1, 3, 230202, 0, 0, 0),
(230205, -1, 2, 230203, 0, 0, 0),
(230206, -2, 230204, 230205, 0, 0, 2),
(230207, 34, 53, 0, 0, 0, 0),
(230208, -1, 43001, 230207, 0, 0, 0),
(10230209, -1, 43001, 532003, 0, 0, 0),
(230210, -1, 43001, 33003, 0, 0, 0),
(230211, -1, 43001, 33004, 0, 0, 0),
(230212, -2, 230102, 230106, 0, 0, 0),
(230213, -1, 43001, 230212, 0, 0, 0),
(230214, 34, 47, 0, 0, 0, 0),
(230215, -1, 43001, 230214, 0, 0, 0),
(10230216, -2, 429055, 230215, 0, 0, 0),
(230217, -1, 43001, 230106, 0, 0, 0),
(230218, -1, 43001, 230113, 0, 0, 0),
(230219, 34, 54, 0, 0, 0, 0),
(230220, -1, 1000, 230219, 43001, 0, 0),
(230221, 66, 59578, -18865, 69, 0, 0),
(230222, 68, -39, 0, 0, 0, 2),
(230223, 68, -28, 1, 0, 0, 2),
(230224, -1, 230221, 230222, 230223, 0, 0),
(10230225, -1, 43001, 289388, 0, 0, 0),
(230226, 34, 30, 1, 0, 0, 1),
(230227, -1, 43001, 230226, 0, 0, 0),
(10230228, -1, 43001, 329002, 0, 0, 0),
(10230229, -1, 822002, 289432, 43001, 0, 0),
(230230, 34, 49, 8, 0, 0, 0),
(230231, -1, 43001, 230230, 0, 0, 0),
(10230232, -1, 43001, 289430, 0, 0, 0),
(230233, 34, 50, 0, 0, 0, 0),
(230234, 34, 55, 1, 0, 0, 0),
(230235, -1, 230233, 230234, 43001, 0, 0),
(230236, 34, 51, 0, 0, 0, 0),
(230237, -1, 230233, 230234, 43001, 230236, 0),
(10230238, -1, 289432, 230236, 43001, 0, 0),
(230239, 34, 52, 0, 0, 0, 0),
(10230240, -1, 822002, 230239, 43001, 230234, 0),
(230241, 34, 48, 0, 0, 0, 0),
(230242, -1, 43001, 230241, 26906, 0, 0);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230000, 62, 0, 0, 0, 0, 1),
(230003, 41, 99, 2, 0, 0, 0),
(3600104, 34, 3, 0, 0, 0, 0),
(230040, 34, 6, 3, 0, 0, 0),
(230042, 34, 6, 0, 0, 0, 0),
(230050, 34, 7, 3, 0, 0, 0),
(230063, 34, 4, 1, 0, 0, 1),
(230064, 34, 4, 3, 0, 0, 1),
(349003, 34, 1, 3, 0, 0, 1),
(230090, 34, 2, 3, 0, 0, 1),
(230094, 34, 32, 1, 0, 0, 0),
(3600101, 55, 1, 0, 0, 0, 0),
(230105, 34, 34, 1, 0, 0, 0),
(800010, 55, 0, 0, 0, 0, 0),
(230121, 62, 0, 0, 0, 0, 3),
(230126, 25, 2, 100, 0, 0, 0),
(230130, 25, 1, 0, 0, 0, 0),
(230143, 34, 38, 1, 0, 0, 0),
(230196, 34, 31, 1, 0, 0, 0),
(43001, 63, 0, 0, 0, 0, 1),
(532000, 34, 0, 3, 0, 0, 0),
(10070024, -1, 43001, 532000, 0, 0, 0),
(532003, 34, 3, 3, 0, 0, 0),
(33003, 34, 4, 3, 0, 0, 0),
(33004, 34, 5, 3, 0, 0, 0),
(70026, -1, 43001, 3704, 0, 0, 0),
(429055, 63, 0, 0, 0, 0, 0),
(289388, 34, 30, 1, 0, 0, 0),
(329002, 34, 0, 0, 0, 0, 0),
(822002, 34, 0, 1, 0, 0, 0),
(289432, 34, 52, 1, 0, 0, 0),
(289430, 34, 51, 1, 0, 0, 0),
(509001, 43, 0, 0, 0, 0, 2);

DELETE FROM `broadcast_text` WHERE `entry` IN (230101, 230102, 230103, 230104, 230105, 230106, 230107, 230108, 230109, 230110, 230111, 230112, 230113, 230114, 230115, 230116, 230117, 230118, 230119, 230120, 230121, 230122, 230123, 230124, 230125, 230126, 230127, 230128, 230129, 230130, 230131, 230132, 230133, 230134, 230135, 230136, 230137, 230138, 230139, 230140, 230141, 230142, 230143, 230144, 230145, 230146, 230147, 230148, 230149, 230150, 230151, 230152, 230153, 230154, 230155, 230156, 230157, 230158, 230159, 230160, 230161, 230162, 230163, 230164, 230165, 230166, 230167, 230168, 230169);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(230101, 'Come to aid the Throne!', 'Come to aid the Throne!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230102, 'Don''t let them take the moutain hearth!', 'Don''t let them take the moutain hearth!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230103, 'Violence! Property damage! None shall pass!!', 'Violence! Property damage! None shall pass!!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230104, 'Try the boar! It''s my new recipe!', 'Try the boar! It''s my new recipe!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230105, 'Enjoy! You won''t find better ale anywhere!', 'Enjoy! You won''t find better ale anywhere!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230106, 'Drink up! There''s more where that came from!', 'Drink up! There''s more where that came from!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230107, 'Have you tried the Dark Iron Ale? It''s the best!', 'Have you tried the Dark Iron Ale? It''s the best!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230108, 'Hey, my pockets were picked!', 'Hey, my pockets were picked!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230109, 'What are you doing over there?', 'What are you doing over there?', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230110, 'Hey! Get away from that!', 'Hey! Get away from that!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230111, 'No stealing the goods!', 'No stealing the goods!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230112, 'That''s it! You''re going down!', 'That''s it! You''re going down!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230113, 'That''s it! No more beer until this mess is sorted out!', 'That''s it! No more beer until this mess is sorted out!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230114, 'That one''s empty!!', 'That one''s empty!!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230115, 'Ah, empty again!', 'Ah, empty again!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230116, 'ALE!', 'ALE!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230117, 'Ah, hits the spot!', 'Ah, hits the spot!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230118, 'I want more ale! Give me more ale!', 'I want more ale! Give me more ale!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230119, 'Hey, Rocknot!', 'Hey, Rocknot!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230120, 'Let''s go, honey.', 'Let''s go, honey.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230121, '%s kisses her lover.', '%s kisses her lover.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(230122, '%s kisses Mistress Nagmara', '%s kisses Mistress Nagmara', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(230123, 'Thank you, $N! I''m free!!!', 'Thank you, $N! I''m free!!!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230124, 'You locked up the wrong Marshal. Prepare to be destroyed!', 'You locked up the wrong Marshal. Prepare to be destroyed!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230125, 'I bet you''re sorry now, aren''t you !?!!', 'I bet you''re sorry now, aren''t you !?!!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230126, 'You better hold me back $N or they are going to feel some prison house beatings.', 'You better hold me back $N or they are going to feel some prison house beatings.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230127, 'Let''s get a move on. My gear should be in the storage area up this way...', 'Let''s get a move on. My gear should be in the storage area up this way...', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230128, 'Check that cell, $N. If someone is alive in there, we need to get them out.', 'Check that cell, $N. If someone is alive in there, we need to get them out.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230129, 'Get him out of there!', 'Get him out of there!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230130, 'Good work! We''re almost there, $N. This way.', 'Good work! We''re almost there, $N. This way.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230131, 'This is it, $N. My stuff should be in that room. Cover me, I''m going in!', 'This is it, $N. My stuff should be in that room. Cover me, I''m going in!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230132, 'Ah, there it is!', 'Ah, there it is!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230133, 'Can you feel the power, $N??? It''s time to ROCK!', 'Can you feel the power, $N??? It''s time to ROCK!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230134, 'Now we just have to free Tobias and we can get out of here. This way!', 'Now we just have to free Tobias and we can get out of here. This way!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230135, 'Open it.', 'Open it.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230136, 'I never did like those two. Let''s get moving.', 'I never did like those two. Let''s get moving.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230137, 'Open it and be careful this time!', 'Open it and be careful this time!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230138, 'That intolerant dirtbag finally got what was coming to him. Good riddance!', 'That intolerant dirtbag finally got what was coming to him. Good riddance!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230139, 'Alright, let''s go.', 'Alright, let''s go.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230140, 'Open it. We need to hurry up. I can smell those Dark Irons coming a mile away and I can tell you one thing, they''re COMING!', 'Open it. We need to hurry up. I can smell those Dark Irons coming a mile away and I can tell you one thing, they''re COMING!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230141, 'Administering fists of fury on Crest Killer!', 'Administering fists of fury on Crest Killer!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230142, 'He has to be in the last cell. Unless... they killed him.', 'He has to be in the last cell. Unless... they killed him.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230143, 'Get him out of there!', 'Get him out of there!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230144, 'Excellent work, $N. Let''s find the exit. I think I know the way. Follow me!', 'Excellent work, $N. Let''s find the exit. I think I know the way. Follow me!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230145, 'We made it!', 'We made it!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230146, 'Meet me at Maxwell''s encampment. We''ll go over the next stages of the plan there and figure out a way to decode my tablets without the decryption ring.', 'Meet me at Maxwell''s encampment. We''ll go over the next stages of the plan there and figure out a way to decode my tablets without the decryption ring.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230147, 'Thank you! I will run for safety immediately!', 'Thank you! I will run for safety immediately!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230148, 'Perhaps Ograbisi will use your head as a tiny little hat when I''m through with you.', 'Perhaps Ograbisi will use your head as a tiny little hat when I''m through with you.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230149, 'Where I come from, you get shanked for opening another inmate''s cell door!', 'Where I come from, you get shanked for opening another inmate''s cell door!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230150, 'Administering fists of fury on Shill Dinger!', 'Administering fists of fury on Shill Dinger!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230151, 'Ograbisi needs new hat.', 'Ograbisi needs new hat.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230152, 'Finally!! I can leave this dump.', 'Finally!! I can leave this dump.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230153, 'No!', 'No!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230154, 'I''m out of here!', 'I''m out of here!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230155, 'You''ll pay for that!', 'You''ll pay for that!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230156, 'Oh! Now I''m pissed!', 'Oh! Now I''m pissed!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230157, 'HALT! There were...reports...of a...disturbance.', 'HALT! There were...reports...of a...disturbance.', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230158, 'We...are...investigating.', 'We...are...investigating.', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230159, 'Emperor Thaurissan does not wish to be disturbed! Turn back now or face your doom, weak mortals!', 'Emperor Thaurissan does not wish to be disturbed! Turn back now or face your doom, weak mortals!', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(230160, 'Your efforts are utterly pointless, fools! You will never be able to defeat me!', 'Your efforts are utterly pointless, fools! You will never be able to defeat me!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230161, 'They were just getting in the way anyways.', 'They were just getting in the way anyways.', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230162, 'Is that the best you can do? Do you really expect that you could defeat someone as awe inspiring as me?', 'Is that the best you can do? Do you really expect that you could defeat someone as awe inspiring as me?', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230163, 'Ha! You can''t even begin to imagine the futility of your efforts.', 'Ha! You can''t even begin to imagine the futility of your efforts.', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(230164, 'You have been sentenced to death for crimes against the Dark Iron nation!', 'You have been sentenced to death for crimes against the Dark Iron nation!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230165, 'Haha! I bet you thought you were done!', 'Haha! I bet you thought you were done!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230166, 'But your real punishment lies ahead.', 'But your real punishment lies ahead.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230167, 'The Sons of Thaurissan shall watch you perish in the Ring of the Law!', 'The Sons of Thaurissan shall watch you perish in the Ring of the Law!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230168, 'Unleash the fury and let it be done!', 'Unleash the fury and let it be done!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(230169, 'Good riddance!', 'Good riddance!', 0, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `creature_ai_events` WHERE `id` IN (892901, 892902, 892903, 892911, 892912, 898311, 898312, 898313, 898314, 898315, 901801, 901802, 901803, 901804, 901901, 901911, 901912, 901913, 901914, 901915, 902201, 902202, 902203, 902302, 902308, 902313, 902314, 902315, 902317, 902318, 902319, 902320, 902341, 902342, 902701, 902702, 902711, 902801, 902811, 903101, 903102, 903103, 903104, 903105, 903301, 903311, 903901, 903902, 903903, 903904, 903911, 903921, 903922, 903923, 903924, 915606, 915607, 915608, 915609, 915610, 915611, 915612, 947611, 947612, 947613, 947614, 949901, 949902, 949903, 949904, 949905, 949911, 949912, 949913, 950011, 950012, 950201, 950202, 950203, 950211, 950340, 950342, 950343, 950344, 950345, 950346, 950347, 950348, 950349, 950350, 950351, 950352, 950353, 950354, 950355, 950356, 950357, 950358, 950359, 950360, 950361, 950362, 950363, 950364, 950365, 950366, 950367, 950368, 950369, 950370, 950371, 950372, 950373, 953711, 953712, 953713, 953721, 953722, 953723, 954510, 954710, 955410, 967901, 967905, 968201, 968202, 968208, 968209, 968212, 968213, 968214, 968221, 968222, 968224, 968225, 968232, 968233, 968235, 968241, 968242, 968243, 993801, 993811, 993821, 993822, 993823, 1007601, 1007602, 1007603, 1007611, 1007612, 1009601, 1009602, 1009603, 1009604, 1009605, 1009606, 1009611, 1009612, 1009613, 1009614, 1009615, 1009616, 1009617, 1009621, 1009630, 1009631, 1009632, 1009634, 1009635, 1009641, 1009642, 1009643, 1009644, 1009645, 1009646, 1009647, 1604901, 1605101, 1605102, 1605103, 1605104, 1605201, 1605202, 1605211, 1605212, 1605213, 1605301, 1605302, 1605303, 1605501, 1605502, 1605503, 1605504, 1605505, 1605506, 1605801, 1605802, 1605901, 1605902, 1605903);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(903101, 9031, 0, 0, 0, 100, 1, 7000, 7000, 7000, 7000, 903101, 0, 0, 'Anub''shiah - Shadow Bolt'),
(903102, 9031, 0, 0, 0, 100, 1, 24000, 24000, 18000, 18000, 903102, 0, 0, 'Anub''shiah - Curse of Tongues'),
(903103, 9031, 0, 0, 0, 100, 1, 12000, 12000, 45000, 45000, 903103, 0, 0, 'Anub''shiah - Curse of Weakness'),
(903104, 9031, 0, 0, 0, 100, 1, 3000, 3000, 300000, 300000, 903104, 0, 0, 'Anub''shiah - Demon Armor'),
(903105, 9031, 0, 0, 0, 100, 1, 16000, 16000, 12000, 12000, 903105, 0, 0, 'Anub''shiah - Enveloping Web'),
(902701, 9027, 0, 0, 0, 100, 1, 12000, 12000, 15000, 15000, 902701, 0, 0, 'Gorosh the Dervish - Whirlwind'),
(902702, 9027, 0, 0, 0, 100, 1, 22000, 22000, 15000, 15000, 902702, 0, 0, 'Gorosh the Dervish - Mortal Strike'),
(902801, 9028, 0, 0, 0, 100, 1, 12000, 12000, 8000, 8000, 902801, 0, 0, 'Grizzle - Ground Tremor'),
(901801, 9018, 0, 0, 0, 100, 1, 4000, 4000, 7000, 7000, 901801, 0, 0, 'High Interrogator Gerstahn - Shadow Word: Pain'),
(901802, 9018, 0, 0, 0, 100, 1, 14000, 14000, 10000, 10000, 901802, 0, 0, 'High Interrogator Gerstahn - Mana Burn'),
(901803, 9018, 0, 0, 0, 100, 1, 32000, 32000, 30000, 30000, 901803, 0, 0, 'High Interrogator Gerstahn - Psychic Scream'),
(901804, 9018, 0, 0, 0, 100, 1, 8000, 8000, 25000, 25000, 901804, 0, 0, 'High Interrogator Gerstahn - Shadow Shield'),
(903301, 9033, 0, 0, 0, 100, 9, 5000, 10000, 5000, 15000, 903301, 0, 0, 'General Angerforge - Sunder Armor'),
(993801, 9938, 0, 0, 0, 100, 1, 5000, 5000, 6000, 6000, 993801, 0, 0, 'Magmus - Fiery Burst'),
(901901, 9019, 0, 0, 0, 100, 1, 18000, 18000, 18000, 18000, 901901, 0, 0, 'Emperor Dagran Thaurissan - Avatar of Flame'),
(1605901, 16059, 0, 0, 0, 100, 9, 10000, 10000, 20000, 30000, 1605901, 0, 0, 'Theldren - Charge at a player out of melee'),
(1605902, 16059, 0, 0, 0, 100, 9, 10000, 10000, 8000, 15000, 1605902, 0, 0, 'Theldren - Mortal Strike'),
(1605903, 16059, 0, 0, 0, 100, 9, 30000, 30000, 30000, 40000, 1605903, 0, 0, 'Theldren - Intimidating Shout'),
(1605301, 16053, 0, 0, 0, 100, 9, 10000, 10000, 10000, 12000, 1605301, 0, 0, 'Korv - Frost Shock'),
(1605302, 16053, 0, 0, 0, 100, 9, 20000, 20000, 20000, 20000, 1605302, 0, 0, 'Korv - Earthbind Totem'),
(1605303, 16053, 0, 0, 0, 100, 9, 20000, 20000, 20000, 20000, 1605303, 0, 0, 'Korv - Fire Nova Totem'),
(1604901, 16049, 0, 0, 0, 100, 9, 2000, 2000, 2000, 3000, 1604901, 0, 0, 'Lefty - Five Fat Finger Exploding Heart Technique'),
(1605101, 16051, 0, 0, 0, 100, 9, 15000, 15000, 10000, 20000, 1605101, 0, 0, 'Snokh Blackspine - Pyroblast'),
(1605102, 16051, 0, 0, 0, 100, 9, 4000, 4000, 3000, 5000, 1605102, 0, 0, 'Snokh Blackspine - Scorch'),
(1605103, 16051, 0, 0, 0, 100, 9, 20000, 20000, 10000, 20000, 1605103, 0, 0, 'Snokh Blackspine - Flamestrike'),
(1605104, 16051, 0, 0, 0, 100, 9, 30000, 30000, 25000, 30000, 1605104, 0, 0, 'Snokh Blackspine - Polymorph'),
(1605801, 16058, 0, 0, 0, 100, 9, 4000, 4000, 14000, 18000, 1605801, 0, 0, 'Volida - Blizzard'),
(1605802, 16058, 0, 0, 0, 100, 9, 20000, 20000, 20000, 20000, 1605802, 0, 0, 'Volida - Cone of Cold'),
(1605201, 16052, 0, 0, 0, 100, 137, 8001, 8001, 18001, 24001, 1605201, 0, 0, 'Malgen Longspear - Aimed Shot at a player out of melee'),
(1605202, 16052, 0, 0, 0, 100, 137, 15001, 15001, 20001, 20001, 1605202, 0, 0, 'Malgen Longspear - Multi-Shot at a player out of melee'),
(902711, 9027, 0, 2, 0, 100, 1, 50, 0, 45000, 45000, 902711, 0, 0, 'Gorosh the Dervish - Bloodlust under half health'),
(902811, 9028, 0, 2, 0, 100, 9, 50, 0, 15000, 15000, 902811, 0, 0, 'Grizzle - Frenzy under half health, with its emote'),
(993811, 9938, 0, 2, 0, 100, 1, 50, 0, 8000, 8000, 993811, 0, 0, 'Magmus - War Stomp under half health'),
(903311, 9033, 0, 2, 0, 100, 1, 29, 0, 180000, 180000, 903311, 0, 0, 'General Angerforge - under 30%: his alarm, ten Anvilrage'),
(993821, 9938, 0, 4, 0, 100, 0, 0, 0, 0, 0, 993821, 0, 0, 'Magmus - aggro: the Iron Hall in progress (5)'),
(993822, 9938, 0, 7, 0, 100, 0, 0, 0, 0, 0, 993822, 0, 0, 'Magmus - evading: the Iron Hall failed (5)'),
(993823, 9938, 0, 6, 0, 100, 0, 0, 0, 0, 0, 993823, 0, 0, 'Magmus - dead: the Iron Hall done (5)'),
(901911, 9019, 0, 4, 0, 100, 0, 0, 0, 0, 0, 901911, 0, 0, 'Emperor Dagran Thaurissan - aggro: his line, a call for help'),
(901912, 9019, 0, 0, 0, 100, 1, 8000, 8000, 20000, 20000, 901912, 0, 0, 'Emperor Dagran Thaurissan - calls for help'),
(901913, 9019, 0, 0, 0, 100, 9, 5000, 7500, 10000, 15000, 901913, 0, 0, 'Emperor Dagran Thaurissan - Hand of Thaurissan'),
(901914, 9019, 0, 5, 0, 100, 1, 0, 0, 0, 0, 901914, 0, 0, 'Emperor Dagran Thaurissan - kill: "Hail to the king, baby!"'),
(901915, 9019, 0, 6, 0, 100, 0, 0, 0, 0, 0, 901915, 0, 0, 'Emperor Dagran Thaurissan - dead: the princess friendly, back home'),
(892901, 8929, 0, 0, 0, 100, 1, 16000, 16000, 14000, 14000, 892901, 0, 0, 'Princess Moira Bronzebeard - Mind Blast'),
(892902, 8929, 0, 0, 0, 100, 1, 2000, 2000, 18000, 18000, 892902, 0, 0, 'Princess Moira Bronzebeard - Shadow Word: Pain'),
(892903, 8929, 0, 0, 0, 100, 1, 8000, 8000, 10000, 10000, 892903, 0, 0, 'Princess Moira Bronzebeard - Smite'),
(892911, 8929, 0, 0, 0, 100, 1, 12000, 12000, 10000, 10000, 892911, 0, 0, 'Princess Moira Bronzebeard - Heal on the Emperor while he lives and is hurt'),
(892912, 8929, 230005, 21, 0, 100, 0, 0, 0, 0, 0, 892912, 0, 0, 'Princess Moira Bronzebeard - home with the Emperor dead: the portal'),
(1007601, 10076, 0, 0, 0, 100, 1, 16000, 16000, 14000, 14000, 1007601, 0, 0, 'High Priestess of Thaurissan - Mind Blast'),
(1007602, 10076, 0, 0, 0, 100, 1, 2000, 2000, 18000, 18000, 1007602, 0, 0, 'High Priestess of Thaurissan - Shadow Word: Pain'),
(1007603, 10076, 0, 0, 0, 100, 1, 8000, 8000, 10000, 10000, 1007603, 0, 0, 'High Priestess of Thaurissan - Smite'),
(1007611, 10076, 0, 0, 0, 100, 1, 12000, 12000, 10000, 10000, 1007611, 0, 0, 'High Priestess of Thaurissan - Heal on the Emperor while he lives and is hurt'),
(1007612, 10076, 230005, 21, 0, 100, 0, 0, 0, 0, 0, 1007612, 0, 0, 'High Priestess of Thaurissan - home with the Emperor dead: the portal'),
(903921, 9039, 230012, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 903921, 0, 0, 'Doom''rel - the Tomb failed (out of combat): the seven set back'),
(903922, 9039, 230012, 0, 0, 100, 1, 1000, 1000, 1000, 1000, 903922, 0, 0, 'Doom''rel - the Tomb failed (in combat): the seven set back'),
(903923, 9039, 0, 21, 0, 100, 0, 0, 0, 0, 0, 903923, 0, 0, 'Doom''rel - home: the Tomb failed (3)'),
(903924, 9039, 0, 6, 0, 100, 0, 0, 0, 0, 0, 903924, 0, 0, 'Doom''rel - dead: the Tomb done (3) -- the chest, the doors'),
(903901, 9039, 0, 0, 0, 100, 1, 10000, 10000, 12000, 12000, 903901, 0, 0, 'Doom''rel - Shadow Bolt Volley'),
(903902, 9039, 0, 0, 0, 100, 1, 18000, 18000, 25000, 25000, 903902, 0, 0, 'Doom''rel - Immolate'),
(903903, 9039, 0, 0, 0, 100, 1, 5000, 5000, 45000, 45000, 903903, 0, 0, 'Doom''rel - Curse of Weakness'),
(903904, 9039, 0, 0, 0, 100, 1, 16000, 16000, 300000, 300000, 903904, 0, 0, 'Doom''rel - Demon Armor'),
(903911, 9039, 0, 2, 0, 100, 0, 49, 0, 0, 0, 903911, 0, 0, 'Doom''rel - Summon Voidwalkers at half health'),
(947611, 9476, 0, 4, 0, 100, 0, 0, 0, 0, 0, 947611, 0, 0, 'Watchman Doomgrip - aggro: the Warbringer Constructs within 20 yd'),
(947612, 9476, 0, 2, 0, 100, 1, 50, 0, 15000, 15000, 947612, 0, 0, 'Watchman Doomgrip - Drink Healing Potion under half health'),
(947613, 9476, 0, 0, 0, 100, 1, 1000, 1000, 10000, 10000, 947613, 0, 0, 'Watchman Doomgrip - Sunder Armor'),
(947614, 9476, 0, 6, 0, 100, 0, 0, 0, 0, 0, 947614, 0, 0, 'Watchman Doomgrip - dead: the secret door (8)'),
(898311, 8983, 0, 4, 0, 100, 0, 0, 0, 0, 0, 898311, 0, 0, 'Golem Lord Argelmach - aggro: to his golems, the protectors called (10)'),
(898312, 8983, 0, 6, 0, 100, 0, 0, 0, 0, 0, 898312, 0, 0, 'Golem Lord Argelmach - dead (10)'),
(898313, 8983, 0, 0, 0, 100, 9, 1000, 1000, 15000, 15000, 898313, 0, 0, 'Golem Lord Argelmach - Lightning Shield when it is gone'),
(898314, 8983, 0, 0, 0, 100, 9, 5000, 5000, 14000, 14000, 898314, 0, 0, 'Golem Lord Argelmach - Chain Lightning'),
(898315, 8983, 0, 0, 0, 100, 9, 2000, 2000, 6000, 6000, 898315, 0, 0, 'Golem Lord Argelmach - Shock'),
(1605501, 16055, 0, 0, 0, 100, 9, 10000, 10000, 8000, 14000, 1605501, 0, 0, 'Va''jashni - Flash Heal on the friend missing most'),
(1605502, 16055, 0, 1, 0, 100, 9, 10000, 10000, 8000, 14000, 1605502, 0, 0, 'Va''jashni - Flash Heal on the friend missing most (out of combat)'),
(1605503, 16055, 0, 0, 0, 100, 9, 20000, 20000, 40000, 50000, 1605503, 0, 0, 'Va''jashni - Power Word: Shield on the friend missing most'),
(1605504, 16055, 0, 1, 0, 100, 9, 20000, 20000, 40000, 50000, 1605504, 0, 0, 'Va''jashni - Power Word: Shield on the friend missing most (out of combat)'),
(1605505, 16055, 0, 0, 0, 100, 9, 30000, 30000, 55000, 65000, 1605505, 0, 0, 'Va''jashni - Renew on the friend missing most'),
(1605506, 16055, 0, 1, 0, 100, 9, 30000, 30000, 55000, 65000, 1605506, 0, 0, 'Va''jashni - Renew on the friend missing most (out of combat)'),
(1605211, 16052, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1605211, 0, 0, 'Malgen Longspear - aggro: Gnashjaw'),
(1605212, 16052, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1605212, 0, 0, 'Malgen Longspear - evading: Gnashjaw gone'),
(1605213, 16052, 0, 0, 0, 100, 137, 10001, 10001, 50001, 60001, 1605213, 0, 0, 'Malgen Longspear - Feign Death, up again 1 s on with a Frost Trap'),
(953721, 9537, 0, 29, 0, 100, 1, 8, 0, 0, 0, 953721, 0, 0, 'Hurley Blackbreath - point 0 reached: on to point 1'),
(953722, 9537, 0, 29, 0, 100, 1, 8, 1, 0, 0, 953722, 0, 0, 'Hurley Blackbreath - point 1 reached: on to point 2'),
(953723, 9537, 0, 29, 0, 100, 1, 8, 2, 0, 0, 953723, 0, 0, 'Hurley Blackbreath - point 2 reached: on to point 3'),
(953711, 9537, 0, 4, 0, 100, 0, 0, 0, 0, 0, 953711, 0, 0, 'Hurley Blackbreath - aggro: "You''ll pay for that!"'),
(953712, 9537, 0, 0, 0, 100, 9, 5000, 5000, 8000, 12000, 953712, 0, 0, 'Hurley Blackbreath - Flame Breath'),
(953713, 9537, 0, 2, 0, 100, 0, 29, 0, 0, 0, 953713, 0, 0, 'Hurley Blackbreath - Drunken Rage at 30%'),
(950211, 9502, 0, 29, 0, 100, 1, 8, 1, 0, 0, 950211, 0, 0, 'Phalanx - point 1 reached: in the keep door (point 2)'),
(950201, 9502, 0, 0, 0, 100, 1, 12000, 12000, 10000, 10000, 950201, 0, 0, 'Phalanx - Thunderclap'),
(950202, 9502, 0, 0, 0, 100, 1, 15000, 15000, 10000, 10000, 950202, 0, 0, 'Phalanx - Mighty Blow'),
(950203, 9502, 0, 2, 0, 100, 1, 50, 0, 15000, 15000, 950203, 0, 0, 'Phalanx - Fireball Volley under half health'),
(949911, 9499, 0, 1, 2, 100, 1, 10000, 10000, 30000, 35000, 949911, 0, 0, 'Plugger Spazzring - one of his four lines, out of combat until his pockets are picked'),
(949912, 9499, 0, 8, 0, 100, 1, 921, 1, 0, 0, 949912, 0, 0, 'Plugger Spazzring - Pick Pocket: 5 s on, out of combat, his yell and hostile'),
(949913, 9499, 0, 6, 0, 100, 0, 0, 0, 0, 0, 949913, 0, 0, 'Plugger Spazzring - dead: Plugger (34) in progress, Phalanx woken, the patrons hostile'),
(949901, 9499, 0, 0, 0, 100, 9, 9000, 15000, 26000, 28000, 949901, 0, 0, 'Plugger Spazzring - Banish on a random attacker but the top'),
(949902, 9499, 0, 0, 0, 100, 9, 5000, 8000, 25000, 25000, 949902, 0, 0, 'Plugger Spazzring - Immolate'),
(949903, 9499, 0, 0, 0, 100, 9, 1000, 1000, 3600, 6300, 949903, 0, 0, 'Plugger Spazzring - Shadow Bolt'),
(949904, 9499, 0, 0, 0, 100, 9, 14000, 14000, 19000, 31000, 949904, 0, 0, 'Plugger Spazzring - Curse of Tongues on a random mana user'),
(949905, 9499, 0, 1, 0, 100, 9, 1000, 1000, 300000, 300000, 949905, 0, 0, 'Plugger Spazzring - Demon Armor out of combat'),
(950340, 9503, 0, 29, 0, 100, 1, 8, 100, 0, 0, 950340, 0, 0, 'Private Rocknot - waypoint 0 reached: Nagmara''s walk if she is with him, else the ales'''),
(950342, 9503, 0, 29, 0, 100, 1, 8, 102, 0, 0, 950342, 0, 0, 'Private Rocknot - waypoint 2 reached: its script'),
(950343, 9503, 0, 29, 0, 100, 1, 8, 103, 0, 0, 950343, 0, 0, 'Private Rocknot - waypoint 3 reached: its script'),
(950344, 9503, 0, 29, 0, 100, 1, 8, 104, 0, 0, 950344, 0, 0, 'Private Rocknot - waypoint 4 reached: its script'),
(950345, 9503, 0, 29, 0, 100, 1, 8, 105, 0, 0, 950345, 0, 0, 'Private Rocknot - waypoint 5 reached: its script'),
(950346, 9503, 0, 29, 0, 100, 1, 8, 106, 0, 0, 950346, 0, 0, 'Private Rocknot - waypoint 6 reached: its script'),
(950347, 9503, 0, 29, 0, 100, 1, 8, 107, 0, 0, 950347, 0, 0, 'Private Rocknot - waypoint 7 reached: on to waypoint 8'),
(950348, 9503, 0, 29, 0, 100, 1, 8, 108, 0, 0, 950348, 0, 0, 'Private Rocknot - waypoint 8 reached: home, facing the bar'),
(950349, 9503, 0, 29, 0, 100, 1, 8, 109, 0, 0, 950349, 0, 0, 'Private Rocknot - waypoint 9 reached: Nagmara follows'),
(950350, 9503, 0, 29, 0, 100, 1, 8, 110, 0, 0, 950350, 0, 0, 'Private Rocknot - waypoint 10 reached: on to waypoint 11'),
(950351, 9503, 0, 29, 0, 100, 1, 8, 111, 0, 0, 950351, 0, 0, 'Private Rocknot - waypoint 11 reached: on to waypoint 12'),
(950352, 9503, 0, 29, 0, 100, 1, 8, 112, 0, 0, 950352, 0, 0, 'Private Rocknot - waypoint 12 reached: on to waypoint 13'),
(950353, 9503, 0, 29, 0, 100, 1, 8, 113, 0, 0, 950353, 0, 0, 'Private Rocknot - waypoint 13 reached: on to waypoint 14'),
(950354, 9503, 0, 29, 0, 100, 1, 8, 114, 0, 0, 950354, 0, 0, 'Private Rocknot - waypoint 14 reached: on to waypoint 15'),
(950355, 9503, 0, 29, 0, 100, 1, 8, 115, 0, 0, 950355, 0, 0, 'Private Rocknot - waypoint 15 reached: on to waypoint 16'),
(950356, 9503, 0, 29, 0, 100, 1, 8, 116, 0, 0, 950356, 0, 0, 'Private Rocknot - waypoint 16 reached: its script'),
(950357, 9503, 0, 29, 0, 100, 1, 8, 117, 0, 0, 950357, 0, 0, 'Private Rocknot - waypoint 17 reached: on to waypoint 18'),
(950358, 9503, 0, 29, 0, 100, 1, 8, 118, 0, 0, 950358, 0, 0, 'Private Rocknot - waypoint 18 reached: on to waypoint 19'),
(950359, 9503, 0, 29, 0, 100, 1, 8, 119, 0, 0, 950359, 0, 0, 'Private Rocknot - waypoint 19 reached: on to waypoint 20'),
(950360, 9503, 0, 29, 0, 100, 1, 8, 120, 0, 0, 950360, 0, 0, 'Private Rocknot - waypoint 20 reached: on to waypoint 21'),
(950361, 9503, 0, 29, 0, 100, 1, 8, 121, 0, 0, 950361, 0, 0, 'Private Rocknot - waypoint 21 reached: on to waypoint 22'),
(950362, 9503, 0, 29, 0, 100, 1, 8, 122, 0, 0, 950362, 0, 0, 'Private Rocknot - waypoint 22 reached: on to waypoint 23'),
(950363, 9503, 0, 29, 0, 100, 1, 8, 123, 0, 0, 950363, 0, 0, 'Private Rocknot - waypoint 23 reached: on to waypoint 24'),
(950364, 9503, 0, 29, 0, 100, 1, 8, 124, 0, 0, 950364, 0, 0, 'Private Rocknot - waypoint 24 reached: on to waypoint 25'),
(950365, 9503, 0, 29, 0, 100, 1, 8, 125, 0, 0, 950365, 0, 0, 'Private Rocknot - waypoint 25 reached: on to waypoint 26'),
(950366, 9503, 0, 29, 0, 100, 1, 8, 126, 0, 0, 950366, 0, 0, 'Private Rocknot - waypoint 26 reached: on to waypoint 27'),
(950367, 9503, 0, 29, 0, 100, 1, 8, 127, 0, 0, 950367, 0, 0, 'Private Rocknot - waypoint 27 reached: on to waypoint 28'),
(950368, 9503, 0, 29, 0, 100, 1, 8, 128, 0, 0, 950368, 0, 0, 'Private Rocknot - waypoint 28 reached: on to waypoint 29'),
(950369, 9503, 0, 29, 0, 100, 1, 8, 129, 0, 0, 950369, 0, 0, 'Private Rocknot - waypoint 29 reached: on to waypoint 30'),
(950370, 9503, 0, 29, 0, 100, 1, 8, 130, 0, 0, 950370, 0, 0, 'Private Rocknot - waypoint 30 reached: on to waypoint 31'),
(950371, 9503, 0, 29, 0, 100, 1, 8, 131, 0, 0, 950371, 0, 0, 'Private Rocknot - waypoint 31 reached: on to waypoint 32'),
(950372, 9503, 0, 29, 0, 100, 1, 8, 132, 0, 0, 950372, 0, 0, 'Private Rocknot - waypoint 32 reached: on to waypoint 33'),
(950373, 9503, 0, 29, 0, 100, 1, 8, 133, 0, 0, 950373, 0, 0, 'Private Rocknot - waypoint 33 reached: its script'),
(950011, 9500, 230100, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 950011, 0, 0, 'Mistress Nagmara - the potion under way and Rocknot within 5 yd: she seduces him'),
(950012, 9500, 230103, 1, 0, 100, 1, 1000, 1000, 12000, 12000, 950012, 0, 0, 'Mistress Nagmara - under the stair with Rocknot: they kiss'),
(902302, 9023, 230124, 29, 0, 100, 1, 2, 1, 0, 0, 902302, 0, 0, 'Marshal Windsor - waypoint 1 reached: his gear is up this way'),
(902313, 9023, 230124, 29, 0, 100, 1, 2, 12, 0, 0, 902313, 0, 0, 'Marshal Windsor - waypoint 12 reached: the supply room (6): cover me'),
(902314, 9023, 230124, 29, 0, 100, 1, 2, 13, 0, 0, 902314, 0, 0, 'Marshal Windsor - waypoint 13 reached: at the supply door, uses it if shut'),
(902315, 9023, 230124, 29, 0, 100, 1, 2, 14, 0, 0, 902315, 0, 0, 'Marshal Windsor - waypoint 14 reached: opens the supply door if shut'),
(902317, 9023, 230124, 29, 0, 100, 1, 2, 16, 0, 0, 902317, 0, 0, 'Marshal Windsor - waypoint 16 reached: there it is'),
(902318, 9023, 230124, 29, 0, 100, 1, 2, 17, 0, 0, 902318, 0, 0, 'Marshal Windsor - waypoint 17 reached: uses the crate'),
(902319, 9023, 230124, 29, 0, 100, 1, 2, 18, 0, 0, 902319, 0, 0, 'Marshal Windsor - waypoint 18 reached: the supply crate gone'),
(902341, 9023, 230124, 4, 0, 100, 0, 0, 0, 0, 0, 902341, 0, 0, 'Marshal Windsor - aggro: one of three lines to the player'),
(902308, 9023, 230124, 29, 0, 100, 1, 2, 7, 0, 0, 902308, 0, 0, 'Marshal Windsor - waypoint 7 reached: the Dughal cell: waits there, points and says what to do, Dughal''s gossip on'),
(902342, 9023, 230140, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 902342, 0, 0, 'Marshal Windsor - waiting at node 7, Dughal is out: on from node 8'),
(902201, 9022, 230124, 29, 0, 100, 1, 2, 0, 0, 0, 902201, 0, 0, 'Dughal Stormwing - waypoint 0 reached: thanks the player'),
(902202, 9022, 230124, 29, 0, 100, 1, 2, 1, 0, 0, 902202, 0, 0, 'Dughal Stormwing - waypoint 1 reached: out of the cell block: Windsor may go on (39)'),
(902203, 9022, 230124, 29, 0, 100, 1, 2, 2, 0, 0, 902203, 0, 0, 'Dughal Stormwing - waypoint 2 reached: away: done (39), gone for good'),
(902320, 9023, 230124, 29, 0, 100, 1, 2, 19, 0, 0, 902320, 0, 0, 'Marshal Windsor - waypoint 19 reached: the crate gone: his leg is done, Reginald takes over'),
(968201, 9682, 230145, 29, 0, 100, 1, 2, 0, 0, 0, 968201, 0, 0, 'Marshal Reginald Windsor - waypoint 0 reached: out of the cell block: his first words'),
(968202, 9682, 230145, 29, 0, 100, 1, 2, 1, 0, 0, 968202, 0, 0, 'Marshal Reginald Windsor - waypoint 1 reached: his second'),
(968209, 9682, 230145, 29, 0, 100, 1, 2, 8, 0, 0, 968209, 0, 0, 'Marshal Reginald Windsor - waypoint 8 reached: past the Jaz cell'),
(968213, 9682, 230145, 29, 0, 100, 1, 2, 12, 0, 0, 968213, 0, 0, 'Marshal Reginald Windsor - waypoint 12 reached: past the Shill cell (1)'),
(968214, 9682, 230145, 29, 0, 100, 1, 2, 13, 0, 0, 968214, 0, 0, 'Marshal Reginald Windsor - waypoint 13 reached: past the Shill cell (2)'),
(968222, 9682, 230145, 29, 0, 100, 1, 2, 21, 0, 0, 968222, 0, 0, 'Marshal Reginald Windsor - waypoint 21 reached: past the Crest cell'),
(968225, 9682, 230145, 29, 0, 100, 1, 2, 24, 0, 0, 968225, 0, 0, 'Marshal Reginald Windsor - waypoint 24 reached: Tobias is out'),
(968232, 9682, 230145, 29, 0, 100, 1, 2, 31, 0, 0, 968232, 0, 0, 'Marshal Reginald Windsor - waypoint 31 reached: the way out (1)'),
(968233, 9682, 230145, 29, 0, 100, 1, 2, 32, 0, 0, 968233, 0, 0, 'Marshal Reginald Windsor - waypoint 32 reached: the way out (2): the quest done for the group present, the jail break done (38)'),
(968241, 9682, 0, 4, 0, 100, 0, 0, 0, 0, 0, 968241, 0, 0, 'Marshal Reginald Windsor - aggro: Windsor''s Frenzy, and a line by who attacks him'),
(968242, 9682, 0, 7, 0, 100, 0, 0, 0, 0, 0, 968242, 0, 0, 'Marshal Reginald Windsor - evading: Windsor''s Frenzy gone'),
(968208, 9682, 230145, 29, 0, 100, 1, 2, 7, 0, 0, 968208, 0, 0, 'Marshal Reginald Windsor - waypoint 7 reached: the Jaz cell: waits there, points and says what to do, or the fight if it is open already'),
(968212, 9682, 230145, 29, 0, 100, 1, 2, 11, 0, 0, 968212, 0, 0, 'Marshal Reginald Windsor - waypoint 11 reached: the Shill Dinger cell: waits there, points and says what to do, or the fight if it is open already'),
(968221, 9682, 230145, 29, 0, 100, 1, 2, 20, 0, 0, 968221, 0, 0, 'Marshal Reginald Windsor - waypoint 20 reached: the Crest Killer cell: waits there, points and says what to do, or the fight if it is open already'),
(968243, 9682, 230182, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 968243, 0, 0, 'Marshal Reginald Windsor - waiting at a cell: on once the way is clear'),
(968224, 9682, 230145, 29, 0, 100, 1, 2, 23, 0, 0, 968224, 0, 0, 'Marshal Reginald Windsor - waypoint 23 reached: the Tobias cell: waits there, points and says what to do, Tobias''s gossip on'),
(967901, 9679, 230145, 29, 0, 100, 1, 2, 0, 0, 0, 967901, 0, 0, 'Tobias Seecher - waypoint 0 reached: thanks the player; Reginald may go on (41)'),
(967905, 9679, 230145, 29, 0, 100, 1, 2, 4, 0, 0, 967905, 0, 0, 'Tobias Seecher - waypoint 4 reached: away: done (41), gone for good'),
(968235, 9682, 230189, 29, 0, 100, 1, 2, 34, 0, 0, 968235, 0, 0, 'Marshal Reginald Windsor - waypoint 34 reached: the end of the path: gone'),
(954510, 9545, 230218, 1, 0, 4, 129, 1250, 1250, 1250, 1250, 954510, 0, 0, 'Grim Patron - an emote now and then (1.25 s, 4 %), till Plugger is done'),
(954710, 9547, 230218, 1, 0, 4, 129, 1250, 1250, 1250, 1250, 954710, 0, 0, 'Guzzling Patron - an emote now and then (1.25 s, 4 %), till Plugger is done'),
(955410, 9554, 230218, 1, 0, 4, 129, 1250, 1250, 1250, 1250, 955410, 0, 0, 'Hammered Patron - an emote now and then (1.25 s, 4 %), till Plugger is done'),
(915606, 9156, 43001, 0, 0, 100, 1, 5000, 5000, 15000, 30000, 915606, 0, 0, 'Ambassador Flamelash - a Burning Spirit at rune 15547, every 15-30 s'),
(915607, 9156, 43001, 0, 0, 100, 1, 5000, 5000, 15000, 30000, 915607, 0, 0, 'Ambassador Flamelash - a Burning Spirit at rune 15550, every 15-30 s'),
(915608, 9156, 43001, 0, 0, 100, 1, 5000, 5000, 15000, 30000, 915608, 0, 0, 'Ambassador Flamelash - a Burning Spirit at rune 15552, every 15-30 s'),
(915609, 9156, 43001, 0, 0, 100, 1, 5000, 5000, 15000, 30000, 915609, 0, 0, 'Ambassador Flamelash - a Burning Spirit at rune 15577, every 15-30 s'),
(915610, 9156, 43001, 0, 0, 100, 1, 5000, 5000, 15000, 30000, 915610, 0, 0, 'Ambassador Flamelash - a Burning Spirit at rune 15629, every 15-30 s'),
(915611, 9156, 43001, 0, 0, 100, 1, 5000, 5000, 15000, 30000, 915611, 0, 0, 'Ambassador Flamelash - a Burning Spirit at rune 15642, every 15-30 s'),
(915612, 9156, 43001, 0, 0, 100, 1, 5000, 5000, 15000, 30000, 915612, 0, 0, 'Ambassador Flamelash - a Burning Spirit at rune 17124, every 15-30 s'),
(1009630, 10096, 43001, 29, 0, 100, 1, 2, 0, 0, 0, 1009630, 0, 0, 'Grimstone - node 0 reached: "Thank you, good people..."'),
(1009631, 10096, 43001, 29, 0, 100, 1, 2, 1, 0, 0, 1009631, 0, 0, 'Grimstone - node 1 reached: the waves begin'),
(1009632, 10096, 43001, 29, 0, 100, 1, 2, 2, 0, 0, 1009632, 0, 0, 'Grimstone - node 2 reached: waits for the waves'),
(1009634, 10096, 43001, 29, 0, 100, 1, 2, 4, 0, 0, 1009634, 0, 0, 'Grimstone - node 4 reached: waits for the boss'),
(1009635, 10096, 43001, 29, 0, 100, 1, 2, 5, 0, 0, 1009635, 0, 0, 'Grimstone - node 5 reached: the Ring of Law done (0), Theldren done'),
(1009601, 10096, 43001, 25, 0, 100, 1, 8925, 0, 0, 0, 1009601, 0, 0, 'Grimstone - a Dredge Worm dead: counted, the eighth ends the waves'),
(1009602, 10096, 43001, 25, 0, 100, 1, 8926, 0, 0, 0, 1009602, 0, 0, 'Grimstone - a Deep Stinger dead: counted, the eighth ends the waves'),
(1009603, 10096, 43001, 25, 0, 100, 1, 8927, 0, 0, 0, 1009603, 0, 0, 'Grimstone - a Dark Screecher dead: counted, the eighth ends the waves'),
(1009604, 10096, 43001, 25, 0, 100, 1, 8928, 0, 0, 0, 1009604, 0, 0, 'Grimstone - a Burrowing Thundersnout dead: counted, the eighth ends the waves'),
(1009605, 10096, 43001, 25, 0, 100, 1, 8933, 0, 0, 0, 1009605, 0, 0, 'Grimstone - a Cave Creeper dead: counted, the eighth ends the waves'),
(1009606, 10096, 43001, 25, 0, 100, 1, 8932, 0, 0, 0, 1009606, 0, 0, 'Grimstone - a Borer Beetle dead: counted, the eighth ends the waves'),
(1009611, 10096, 10230232, 25, 0, 100, 1, 9027, 0, 0, 0, 1009611, 0, 0, 'Grimstone - Gorosh the Dervish dead: the ring done, 5 s on the gates and the walk'),
(1009612, 10096, 10230232, 25, 0, 100, 1, 9028, 0, 0, 0, 1009612, 0, 0, 'Grimstone - Grizzle dead: the ring done, 5 s on the gates and the walk'),
(1009613, 10096, 10230232, 25, 0, 100, 1, 9029, 0, 0, 0, 1009613, 0, 0, 'Grimstone - Eviscerator dead: the ring done, 5 s on the gates and the walk'),
(1009614, 10096, 10230232, 25, 0, 100, 1, 9030, 0, 0, 0, 1009614, 0, 0, 'Grimstone - Ok''thor the Breaker dead: the ring done, 5 s on the gates and the walk'),
(1009615, 10096, 10230232, 25, 0, 100, 1, 9031, 0, 0, 0, 1009615, 0, 0, 'Grimstone - Anub''shiah dead: the ring done, 5 s on the gates and the walk'),
(1009616, 10096, 10230232, 25, 0, 100, 1, 9032, 0, 0, 0, 1009616, 0, 0, 'Grimstone - Hedrum the Creeper dead: the ring done, 5 s on the gates and the walk'),
(1009617, 10096, 10230232, 25, 0, 100, 1, 16059, 0, 0, 0, 1009617, 0, 0, 'Grimstone - Theldren dead: the ring done, 5 s on the gates and the walk'),
(1009641, 10096, 10230232, 26, 0, 100, 1, 9027, 0, 0, 0, 1009641, 0, 0, 'Grimstone - Gorosh the Dervish gone alive: the ring done, 5 s on the gates and the walk'),
(1009642, 10096, 10230232, 26, 0, 100, 1, 9028, 0, 0, 0, 1009642, 0, 0, 'Grimstone - Grizzle gone alive: the ring done, 5 s on the gates and the walk'),
(1009643, 10096, 10230232, 26, 0, 100, 1, 9029, 0, 0, 0, 1009643, 0, 0, 'Grimstone - Eviscerator gone alive: the ring done, 5 s on the gates and the walk'),
(1009644, 10096, 10230232, 26, 0, 100, 1, 9030, 0, 0, 0, 1009644, 0, 0, 'Grimstone - Ok''thor the Breaker gone alive: the ring done, 5 s on the gates and the walk'),
(1009645, 10096, 10230232, 26, 0, 100, 1, 9031, 0, 0, 0, 1009645, 0, 0, 'Grimstone - Anub''shiah gone alive: the ring done, 5 s on the gates and the walk'),
(1009646, 10096, 10230232, 26, 0, 100, 1, 9032, 0, 0, 0, 1009646, 0, 0, 'Grimstone - Hedrum the Creeper gone alive: the ring done, 5 s on the gates and the walk'),
(1009647, 10096, 10230232, 26, 0, 100, 1, 16059, 0, 0, 0, 1009647, 0, 0, 'Grimstone - Theldren gone alive: the ring done, 5 s on the gates and the walk'),
(1009621, 10096, 10230240, 1, 0, 100, 129, 2500, 2500, 2500, 2500, 1009621, 0, 0, 'Grimstone - every 2.5 s, a fight on: a wipe?');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (892901, 892902, 892903, 892911, 892912, 898311, 898312, 898313, 898314, 898315, 901801, 901802, 901803, 901804, 901901, 901911, 901912, 901913, 901914, 901915, 902201, 902202, 902203, 902302, 902308, 902313, 902314, 902315, 902317, 902318, 902319, 902320, 902341, 902342, 902701, 902702, 902711, 902801, 902811, 903101, 903102, 903103, 903104, 903105, 903301, 903311, 903901, 903902, 903903, 903904, 903911, 903921, 903922, 903923, 903924, 915606, 915607, 915608, 915609, 915610, 915611, 915612, 947611, 947612, 947613, 947614, 949901, 949902, 949903, 949904, 949905, 949911, 949912, 949913, 950011, 950012, 950201, 950202, 950203, 950211, 950340, 950342, 950343, 950344, 950345, 950346, 950347, 950348, 950349, 950350, 950351, 950352, 950353, 950354, 950355, 950356, 950357, 950358, 950359, 950360, 950361, 950362, 950363, 950364, 950365, 950366, 950367, 950368, 950369, 950370, 950371, 950372, 950373, 953711, 953712, 953713, 953721, 953722, 953723, 954510, 954710, 955410, 967901, 967905, 968201, 968202, 968208, 968209, 968212, 968213, 968214, 968221, 968222, 968224, 968225, 968232, 968233, 968235, 968241, 968242, 968243, 993801, 993811, 993821, 993822, 993823, 1007601, 1007602, 1007603, 1007611, 1007612, 1009601, 1009602, 1009603, 1009604, 1009605, 1009606, 1009611, 1009612, 1009613, 1009614, 1009615, 1009616, 1009617, 1009621, 1009630, 1009631, 1009632, 1009634, 1009635, 1009641, 1009642, 1009643, 1009644, 1009645, 1009646, 1009647, 1604901, 1605101, 1605102, 1605103, 1605104, 1605201, 1605202, 1605211, 1605212, 1605213, 1605301, 1605302, 1605303, 1605501, 1605502, 1605503, 1605504, 1605505, 1605506, 1605801, 1605802, 1605901, 1605902, 1605903);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(903101, 0, 0, 15, 15472, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anub''shiah - Shadow Bolt'),
(903102, 0, 0, 15, 15470, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anub''shiah - Curse of Tongues'),
(903103, 0, 0, 15, 12493, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anub''shiah - Curse of Weakness'),
(903104, 0, 0, 15, 13787, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anub''shiah - Demon Armor'),
(903105, 0, 0, 15, 15471, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anub''shiah - Enveloping Web'),
(902701, 0, 0, 15, 15589, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gorosh the Dervish - Whirlwind'),
(902702, 0, 0, 15, 15708, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gorosh the Dervish - Mortal Strike'),
(902801, 0, 0, 15, 6524, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grizzle - Ground Tremor'),
(901801, 0, 0, 15, 14032, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Interrogator Gerstahn - Shadow Word: Pain'),
(901802, 0, 0, 15, 14033, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Interrogator Gerstahn - Mana Burn'),
(901803, 0, 0, 15, 13704, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Interrogator Gerstahn - Psychic Scream'),
(901804, 0, 0, 15, 12040, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Interrogator Gerstahn - Shadow Shield'),
(903301, 0, 0, 15, 15572, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'General Angerforge - Sunder Armor'),
(993801, 0, 0, 15, 13900, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmus - Fiery Burst'),
(901901, 0, 0, 15, 15636, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Emperor Dagran Thaurissan - Avatar of Flame'),
(1605901, 0, 0, 15, 22911, 0, 0, 0, 130, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Theldren - Charge at a player out of melee'),
(1605902, 0, 0, 15, 17547, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Theldren - Mortal Strike'),
(1605903, 0, 0, 15, 19134, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Theldren - Intimidating Shout'),
(1605301, 0, 0, 15, 21401, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Korv - Frost Shock'),
(1605302, 0, 0, 15, 15786, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Korv - Earthbind Totem'),
(1605303, 0, 0, 15, 11314, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Korv - Fire Nova Totem'),
(1604901, 0, 0, 15, 27673, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lefty - Five Fat Finger Exploding Heart Technique'),
(1605101, 0, 0, 15, 17273, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snokh Blackspine - Pyroblast'),
(1605102, 0, 0, 15, 13878, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snokh Blackspine - Scorch'),
(1605103, 0, 0, 15, 18399, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snokh Blackspine - Flamestrike'),
(1605104, 0, 0, 15, 13323, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snokh Blackspine - Polymorph'),
(1605801, 0, 0, 15, 27618, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Volida - Blizzard'),
(1605802, 0, 0, 15, 12557, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Volida - Cone of Cold'),
(1605201, 0, 0, 15, 20902, 0, 0, 0, 130, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Malgen Longspear - Aimed Shot at a player out of melee'),
(1605202, 0, 0, 15, 20735, 0, 0, 0, 130, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Malgen Longspear - Multi-Shot at a player out of melee'),
(902711, 0, 0, 15, 21049, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gorosh the Dervish - Bloodlust'),
(902811, 0, 0, 15, 8269, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grizzle - Frenzy'),
(902811, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 7797, 0, 0, 0, 0, 0, 0, 0, 0, 'Grizzle - "%s goes into a killing frenzy!"'),
(993811, 0, 0, 15, 24375, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmus - War Stomp'),
(903311, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 5286, 0, 0, 0, 0, 0, 0, 0, 0, 'General Angerforge - "%s cries out an alarm!"'),
(903311, 0, 1, 10, 8901, 30000, 0, 0, 0, 0, 0, 0, 0, 2300001, -1, 2, 716.8168, 23.03471, -45.34414, 3.159046, 0, 'General Angerforge - an Anvilrage Reservist (1 of 10)'),
(903311, 0, 2, 10, 8901, 30000, 0, 0, 0, 0, 0, 0, 0, 2300001, -1, 2, 719.8195, 25.4425, -45.32854, 3.193953, 0, 'General Angerforge - an Anvilrage Reservist (2 of 10)'),
(903311, 0, 3, 10, 8901, 30000, 0, 0, 0, 0, 0, 0, 0, 2300001, -1, 2, 720.0683, 22.93752, -45.3414, 3.159046, 0, 'General Angerforge - an Anvilrage Reservist (3 of 10)'),
(903311, 0, 4, 10, 8901, 30000, 0, 0, 0, 0, 0, 0, 0, 2300001, -1, 2, 719.9299, 19.80474, -45.35873, 3.106686, 0, 'General Angerforge - an Anvilrage Reservist (4 of 10)'),
(903311, 0, 5, 10, 8901, 30000, 0, 0, 0, 0, 0, 0, 0, 2300001, -1, 2, 724.4819, 25.27536, -45.31646, 3.193953, 0, 'General Angerforge - an Anvilrage Reservist (5 of 10)'),
(903311, 0, 6, 10, 8901, 30000, 0, 0, 0, 0, 0, 0, 0, 2300001, -1, 2, 724.4958, 22.62163, -45.32786, 3.159046, 0, 'General Angerforge - an Anvilrage Reservist (6 of 10)'),
(903311, 0, 7, 10, 8901, 30000, 0, 0, 0, 0, 0, 0, 0, 2300001, -1, 2, 724.7056, 19.89114, -45.33829, 3.124139, 0, 'General Angerforge - an Anvilrage Reservist (7 of 10)'),
(903311, 0, 8, 10, 8901, 30000, 0, 0, 0, 0, 0, 0, 0, 2300001, -1, 2, 728.701, 18.92765, -46.00228, 3.106686, 0, 'General Angerforge - an Anvilrage Reservist (8 of 10)'),
(903311, 0, 9, 10, 8894, 30000, 0, 0, 0, 0, 0, 0, 0, 2300001, -1, 2, 728.5464, 21.52842, -45.8926, 3.141593, 0, 'General Angerforge - an Anvilrage Medic (9 of 10)'),
(903311, 0, 10, 10, 8894, 30000, 0, 0, 0, 0, 0, 0, 0, 2300001, -1, 2, 728.6478, 24.58055, -45.94735, 3.176499, 0, 'General Angerforge - an Anvilrage Medic (10 of 10)'),
(993821, 0, 0, 37, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmus - the Iron Hall in progress'),
(993822, 0, 0, 37, 5, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmus - the Iron Hall failed'),
(993823, 0, 0, 37, 5, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmus - the Iron Hall done'),
(901911, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 230101, 0, 0, 0, 0, 0, 0, 0, 0, 'Emperor Dagran Thaurissan - "Come to aid the Throne!"'),
(901911, 0, 1, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 166, 0, 0, 0, 0, 'Emperor Dagran Thaurissan - calls for help'),
(901912, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 166, 0, 0, 0, 0, 'Emperor Dagran Thaurissan - calls for help'),
(901913, 0, 0, 15, 17492, 0, 0, 0, 2, 0, 5, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Emperor Dagran Thaurissan - Hand of Thaurissan'),
(901914, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 5431, 0, 0, 0, 0, 0, 0, 0, 0, 'Emperor Dagran Thaurissan - "Hail to the king, baby!"'),
(901915, 0, 0, 22, 35, 0, 0, 0, 47217, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Princess Moira Bronzebeard - friendly'),
(901915, 0, 1, 33, 0, 0, 0, 0, 47217, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Princess Moira Bronzebeard - back home'),
(892901, 0, 0, 15, 15587, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Princess Moira Bronzebeard - Mind Blast'),
(892902, 0, 0, 15, 15654, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Princess Moira Bronzebeard - Shadow Word: Pain'),
(892903, 0, 0, 15, 10934, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Princess Moira Bronzebeard - Smite'),
(892911, 0, 0, 15, 15586, 0, 0, 0, 47613, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230004, 'Princess Moira Bronzebeard - Heal on the Emperor'),
(892912, 0, 0, 15, 13912, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Princess Moira Bronzebeard - Open Portal'),
(1007601, 0, 0, 15, 15587, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess of Thaurissan - Mind Blast'),
(1007602, 0, 0, 15, 15654, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess of Thaurissan - Shadow Word: Pain'),
(1007603, 0, 0, 15, 10934, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess of Thaurissan - Smite'),
(1007611, 0, 0, 15, 15586, 0, 0, 0, 47613, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230004, 'High Priestess of Thaurissan - Heal on the Emperor'),
(1007612, 0, 0, 15, 13912, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess of Thaurissan - Open Portal'),
(903921, 0, 0, 39, 2300003, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Doom''rel - the seven set back'),
(903922, 0, 0, 39, 2300003, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Doom''rel - the seven set back'),
(903923, 0, 0, 37, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4623, 'Tomb of Seven - failed'),
(903924, 0, 0, 37, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb of Seven - done'),
(903901, 0, 0, 15, 15245, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doom''rel - Shadow Bolt Volley'),
(903902, 0, 0, 15, 12742, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doom''rel - Immolate'),
(903903, 0, 0, 15, 12493, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doom''rel - Curse of Weakness'),
(903904, 0, 0, 15, 13787, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doom''rel - Demon Armor'),
(903911, 0, 0, 15, 15092, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doom''rel - Summon Voidwalkers'),
(947611, 0, 0, 68, 2300004, 2, 8905, 20, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Watchman Doomgrip - the constructs woken'),
(947612, 0, 0, 15, 15504, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Watchman Doomgrip - Drink Healing Potion'),
(947613, 0, 0, 15, 11971, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Watchman Doomgrip - Sunder Armor'),
(947614, 0, 0, 37, 8, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Watchman Doomgrip - done'),
(898311, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 846.801025, 16.2806, -53.6395, 0, 0, 'Golem Lord Argelmach - to the golems'),
(898311, 0, 1, 37, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golem Lord Argelmach - the protectors called'),
(898312, 0, 0, 37, 10, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golem Lord Argelmach - done'),
(898313, 0, 0, 15, 15507, 32, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golem Lord Argelmach - Lightning Shield when it is gone'),
(898314, 0, 0, 15, 15305, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golem Lord Argelmach - Chain Lightning'),
(898315, 0, 0, 15, 15605, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golem Lord Argelmach - Shock'),
(1605501, 0, 0, 15, 17138, 0, 0, 0, 40, 1, 15, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Va''jashni - Flash Heal on the friend missing most'),
(1605502, 0, 0, 15, 17138, 0, 0, 0, 40, 1, 15, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Va''jashni - Flash Heal on the friend missing most (out of combat)'),
(1605503, 0, 0, 15, 20697, 0, 0, 0, 40, 1, 15, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Va''jashni - Power Word: Shield on the friend missing most'),
(1605504, 0, 0, 15, 20697, 0, 0, 0, 40, 1, 15, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Va''jashni - Power Word: Shield on the friend missing most (out of combat)'),
(1605505, 0, 0, 15, 23895, 0, 0, 0, 40, 1, 15, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Va''jashni - Renew on the friend missing most'),
(1605506, 0, 0, 15, 23895, 0, 0, 0, 40, 1, 15, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Va''jashni - Renew on the friend missing most (out of combat)'),
(1605211, 0, 0, 10, 16095, 10000, 1, 100, 0, 0, 0, 0, 262148, 0, -1, 4, 0, 0, 0, 0, 0, 'Malgen Longspear - Gnashjaw, unless he is here'),
(1605212, 0, 0, 68, 2300005, 2, 16095, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Malgen Longspear - Gnashjaw gone'),
(1605213, 0, 0, 15, 5384, 2, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Malgen Longspear - Feign Death'),
(1605213, 0, 1, 113, 2300006, 1001, 1001, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Malgen Longspear - up again 1 s on, a map timer in ms'),
(1605213, 0, 2, 115, 1605201, 56, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 'Malgen Longspear - Aimed Shot''s time left into slot 56 for the feign'),
(1605213, 0, 3, 115, 1605202, 57, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 'Malgen Longspear - Multi-Shot''s time left into slot 57 for the feign'),
(953721, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 1, 0, 0, 0, 902.31, -140.33, -49.75, 0, 0, 'Hurley Blackbreath - to point 1'),
(953722, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 2, 0, 0, 0, 910.31, -156.713, -49.759, 0, 0, 'Hurley Blackbreath - to point 2'),
(953723, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 3, 0, 0, 0, 856.087, -149.747, -49.672, 0, 0, 'Hurley Blackbreath - to point 3'),
(953711, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4936, 0, 0, 0, 0, 0, 0, 0, 0, 'Hurley Blackbreath - "You''ll pay for that!"'),
(953712, 0, 0, 15, 9573, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hurley Blackbreath - Flame Breath'),
(953713, 0, 0, 15, 14872, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hurley Blackbreath - Drunken Rage'),
(950211, 0, 0, 3, 0, 0, 1, 2, 0, 0, 0, 0, 2, 0, 0, 0, 868.122, -223.884, -43.695, 2.06059, 0, 'Phalanx - in the keep door (point 2)'),
(950201, 0, 0, 15, 15588, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Phalanx - Thunderclap'),
(950202, 0, 0, 15, 14099, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Phalanx - Mighty Blow'),
(950203, 0, 0, 15, 15285, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Phalanx - Fireball Volley'),
(949911, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230104, 230105, 230106, 230107, 0, 0, 0, 0, 0, 'Plugger Spazzring - one of his four lines'),
(949912, 0, 0, 39, 2300027, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Plugger Spazzring - his pockets picked'),
(949913, 0, 0, 37, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Plugger Spazzring - in progress (34)'),
(949913, 0, 1, 39, 2300026, 0, 0, 0, 46615, 0, 9, 2, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Plugger Spazzring - Phalanx woken'),
(949901, 0, 0, 15, 8994, 0, 0, 0, 0, 0, 5, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Plugger Spazzring - Banish on a random attacker but the top'),
(949902, 0, 0, 15, 12742, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Plugger Spazzring - Immolate'),
(949903, 0, 0, 15, 12739, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Plugger Spazzring - Shadow Bolt'),
(949904, 0, 0, 15, 13338, 0, 0, 0, 4, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Plugger Spazzring - Curse of Tongues on a random mana user'),
(949905, 0, 0, 15, 13787, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Plugger Spazzring - Demon Armor out of combat'),
(950340, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 109, 0, 0, 0, 876.935, -189.007, -43.4584, 0, 230094, 'Private Rocknot - to waypoint 9 (point 109)'),
(950340, 0, 1, 3, 0, 0, 3, 2, 0, 0, 0, 0, 102, 0, 0, 0, 872.764, -185.606, -43.7037, 0, 230095, 'Private Rocknot - to waypoint 2 (point 102)'),
(950342, 0, 0, 39, 2300029, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - waypoint 2'),
(950343, 0, 0, 39, 2300030, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - waypoint 3'),
(950344, 0, 0, 39, 2300031, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - waypoint 4'),
(950345, 0, 0, 39, 2300032, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - waypoint 5'),
(950346, 0, 0, 39, 2300033, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - waypoint 6'),
(950347, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 108, 0, 0, 0, 891.198, -197.924, -43.6204, 0, 0, 'Private Rocknot - to waypoint 8 (point 108)'),
(950348, 0, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3.21141, 0, 'Private Rocknot - faces the bar'),
(950349, 0, 0, 20, 14, 0, 0, 0, 46613, 0, 9, 2, 0, 0, 0, 0, 2, 0, 0, 0, 0, 'Mistress Nagmara - follows Rocknot'),
(950349, 0, 1, 3, 0, 0, 3, 2, 0, 0, 0, 0, 110, 0, 0, 0, 885.185, -194.007, -43.4584, 0, 0, 'Private Rocknot - to waypoint 10 (point 110)'),
(950350, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 111, 0, 0, 0, 869.124, -202.852, -43.7088, 0, 0, 'Private Rocknot - to waypoint 11 (point 111)'),
(950351, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 112, 0, 0, 0, 869.465, -202.878, -43.4588, 0, 0, 'Private Rocknot - to waypoint 12 (point 112)'),
(950352, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 113, 0, 0, 0, 864.244, -210.826, -43.459, 0, 0, 'Private Rocknot - to waypoint 13 (point 113)'),
(950353, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 114, 0, 0, 0, 866.824, -220.959, -43.4472, 0, 0, 'Private Rocknot - to waypoint 14 (point 114)'),
(950354, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 115, 0, 0, 0, 867.074, -221.959, -43.4472, 0, 0, 'Private Rocknot - to waypoint 15 (point 115)'),
(950355, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 116, 0, 0, 0, 870.419, -225.675, -43.5566, 0, 0, 'Private Rocknot - to waypoint 16 (point 116)'),
(950356, 0, 0, 39, 2300034, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - waypoint 16'),
(950357, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 118, 0, 0, 0, 872.919, -228.175, -43.5566, 0, 0, 'Private Rocknot - to waypoint 18 (point 118)'),
(950358, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 119, 0, 0, 0, 875.919, -230.925, -43.5566, 0, 0, 'Private Rocknot - to waypoint 19 (point 119)'),
(950359, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 120, 0, 0, 0, 876.919, -230.175, -43.5566, 0, 0, 'Private Rocknot - to waypoint 20 (point 120)'),
(950360, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 121, 0, 0, 0, 877.919, -229.425, -43.5566, 0, 0, 'Private Rocknot - to waypoint 21 (point 121)'),
(950361, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 122, 0, 0, 0, 882.395, -225.949, -46.7405, 0, 0, 'Private Rocknot - to waypoint 22 (point 122)'),
(950362, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 123, 0, 0, 0, 885.895, -223.699, -49.2405, 0, 0, 'Private Rocknot - to waypoint 23 (point 123)'),
(950363, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 124, 0, 0, 0, 887.645, -222.449, -49.2405, 0, 0, 'Private Rocknot - to waypoint 24 (point 124)'),
(950364, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 125, 0, 0, 0, 885.937, -223.351, -49.2954, 0, 0, 'Private Rocknot - to waypoint 25 (point 125)'),
(950365, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 126, 0, 0, 0, 887.437, -222.351, -49.2954, 0, 0, 'Private Rocknot - to waypoint 26 (point 126)'),
(950366, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 127, 0, 0, 0, 888.937, -221.601, -49.5454, 0, 0, 'Private Rocknot - to waypoint 27 (point 127)'),
(950367, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 128, 0, 0, 0, 887.687, -220.101, -49.5454, 0, 0, 'Private Rocknot - to waypoint 28 (point 128)'),
(950368, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 129, 0, 0, 0, 886.687, -218.851, -49.5454, 0, 0, 'Private Rocknot - to waypoint 29 (point 129)'),
(950369, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 130, 0, 0, 0, 887.567, -220.04, -49.7059, 0, 0, 'Private Rocknot - to waypoint 30 (point 130)'),
(950370, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 131, 0, 0, 0, 886.567, -218.79, -49.7059, 0, 0, 'Private Rocknot - to waypoint 31 (point 131)'),
(950371, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 132, 0, 0, 0, 886.067, -218.29, -49.7059, 0, 0, 'Private Rocknot - to waypoint 32 (point 132)'),
(950372, 0, 0, 3, 0, 0, 3, 2, 0, 0, 0, 0, 133, 0, 0, 0, 880.825, -221.389, -49.9562, 0, 0, 'Private Rocknot - to waypoint 33 (point 133)'),
(950373, 0, 0, 39, 2300035, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - waypoint 33'),
(950011, 0, 0, 37, 32, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - at Rocknot (32)'),
(950011, 0, 1, 39, 2300037, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - her lines and the potion'),
(950012, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 230121, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - "%s kisses her lover."'),
(950012, 0, 1, 0, 2, 0, 0, 0, 46614, 0, 9, 2, 230122, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - "%s kisses Mistress Nagmara"'),
(950012, 0, 2, 15, 15064, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - Nagmara + Rocknot'),
(950012, 0, 3, 15, 15064, 0, 0, 0, 46614, 0, 9, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - Nagmara + Rocknot'),
(902302, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230127, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - "Let''s get a move on. My gear should be in the storage area up this way..."'),
(902313, 0, 0, 0, 0, 0, 0, 0, 230038, 0, 21, 16, 230131, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - "This is it, $N. My stuff should be in that room. Cover me, I''m going in!"'),
(902313, 0, 1, 37, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - the supply room in progress (40)'),
(902314, 0, 0, 1, 69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230119, 'Marshal Windsor - uses the door'),
(902315, 0, 0, 11, 15380, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230119, 'Marshal Windsor - opens the supply door (guid 15380)'),
(902317, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230132, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - "Ah, there it is!"'),
(902318, 0, 0, 1, 69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - uses the crate'),
(902319, 0, 0, 81, 43119, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - the supply crate (guid 43119) gone for a week'),
(902341, 0, 0, 0, 0, 0, 0, 0, 230038, 0, 21, 16, 230124, 230125, 230126, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - one of his three aggro lines'),
(902308, 0, 0, 39, 2300038, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - waits (home on the spot)'),
(902308, 0, 1, 1, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230132, 'Marshal Windsor - points at the cell, if it is shut'),
(902308, 0, 2, 0, 0, 0, 0, 0, 230038, 0, 21, 16, 230128, 0, 0, 0, 0, 0, 0, 0, 230132, 'Marshal Windsor - "Check that cell, $N. If someone is alive in there, we need to get them out."'),
(902308, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230129, 0, 0, 0, 0, 0, 0, 0, 230136, 'Marshal Windsor - "Get him out of there!"'),
(902308, 0, 4, 4, 147, 1, 1, 0, 47628, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dughal Stormwing - gossip on'),
(902342, 0, 0, 0, 0, 0, 0, 0, 230038, 0, 21, 16, 230130, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - "Good work! We''re almost there, $N. This way."'),
(902342, 0, 1, 60, 2, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - walks on from node 8'),
(902201, 0, 0, 0, 0, 0, 0, 0, 230038, 0, 21, 16, 230123, 0, 0, 0, 0, 0, 0, 0, 0, 'Dughal Stormwing - "Thank you, $N! I''m free!!!"'),
(902202, 0, 0, 37, 39, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dughal Stormwing - freed, in progress (39)'),
(902203, 0, 0, 37, 39, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dughal Stormwing - done (39)'),
(902203, 0, 1, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dughal Stormwing - gone, for a week'),
(902320, 0, 0, 62, 230038, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - Windsor''s leg done'),
(968201, 0, 0, 0, 0, 0, 0, 0, 230039, 0, 21, 16, 230133, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - "Can you feel the power, $N??? It''s time to ROCK!"'),
(968201, 0, 1, 35, 0, 0, 0, 0, 230039, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - faces the player'),
(968202, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230134, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - "Now we just have to free Tobias and we can get out of here. This way!"'),
(968202, 0, 1, 35, 0, 0, 0, 0, 230039, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - faces the player'),
(968209, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230136, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - "I never did like those two. Let''s get moving."'),
(968213, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230138, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - "That intolerant dirtbag finally got what was coming to him. Good riddance!"'),
(968214, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230139, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - "Alright, let''s go."'),
(968222, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230142, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - "He has to be in the last cell. Unless... they killed him."'),
(968225, 0, 0, 0, 0, 0, 0, 0, 230039, 0, 21, 16, 230144, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - "Excellent work, $N. Let''s find the exit. I think I know the way. Follow me!"'),
(968232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230145, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - "We made it!"'),
(968233, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230146, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - "Meet me at Maxwell''s encampment. We''ll go over the next stages of the plan there and figure out a way to decode my tablets without the decryption ring."'),
(968233, 0, 1, 62, 230039, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - Reginald''s leg done: each member''s credit'),
(968233, 0, 2, 37, 38, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - the jail break done (38)'),
(968241, 0, 0, 15, 15167, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - Windsor''s Frenzy'),
(968241, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230153, 0, 0, 0, 0, 0, 0, 0, 230154, 'Marshal Reginald Windsor - "No!"'),
(968241, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230150, 0, 0, 0, 0, 0, 0, 0, 230155, 'Marshal Reginald Windsor - "Administering fists of fury on Shill Dinger!"'),
(968241, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230141, 0, 0, 0, 0, 0, 0, 0, 230156, 'Marshal Reginald Windsor - "Administering fists of fury on Crest Killer!"'),
(968242, 0, 0, 14, 15167, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - Windsor''s Frenzy gone'),
(968208, 0, 0, 39, 2300038, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - waits (home on the spot)'),
(968208, 0, 1, 1, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230157, 'Marshal Reginald Windsor - points at the cell, if it is shut'),
(968208, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230135, 0, 0, 0, 0, 0, 0, 0, 230157, 'Marshal Reginald Windsor - "Open it."'),
(968208, 0, 3, 39, 2300045, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 230158, 'Marshal Reginald Windsor - the Jaz cell is open already: the fight'),
(968212, 0, 0, 39, 2300038, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - waits (home on the spot)'),
(968212, 0, 1, 1, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230159, 'Marshal Reginald Windsor - points at the cell, if it is shut'),
(968212, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230137, 0, 0, 0, 0, 0, 0, 0, 230159, 'Marshal Reginald Windsor - "Open it and be careful this time!"'),
(968212, 0, 3, 39, 2300046, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 230160, 'Marshal Reginald Windsor - the Shill Dinger cell is open already: the fight'),
(968221, 0, 0, 39, 2300038, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - waits (home on the spot)'),
(968221, 0, 1, 1, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230161, 'Marshal Reginald Windsor - points at the cell, if it is shut'),
(968221, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230140, 0, 0, 0, 0, 0, 0, 0, 230161, 'Marshal Reginald Windsor - "Open it. We need to hurry up. I can smell those Dark Irons coming a mile away and I can tell you one thing, they''re COMING!"'),
(968221, 0, 3, 39, 2300047, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 230162, 'Marshal Reginald Windsor - the Crest Killer cell is open already: the fight'),
(968243, 0, 0, 60, 2, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230183, 'Marshal Reginald Windsor - walks on from node 8 (Jaz and Ograbisi dead)'),
(968243, 0, 1, 60, 2, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230184, 'Marshal Reginald Windsor - walks on from node 12 (Shill dead)'),
(968243, 0, 2, 60, 2, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230185, 'Marshal Reginald Windsor - walks on from node 21 (Crest dead)'),
(968243, 0, 3, 60, 2, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230186, 'Marshal Reginald Windsor - walks on from node 24 (Tobias has run)'),
(968224, 0, 0, 39, 2300038, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - waits (home on the spot)'),
(968224, 0, 1, 1, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230187, 'Marshal Reginald Windsor - points at the cell, if it is shut'),
(968224, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230143, 0, 0, 0, 0, 0, 0, 0, 230187, 'Marshal Reginald Windsor - "Get him out of there!"'),
(968224, 0, 3, 4, 147, 1, 1, 0, 47623, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tobias Seecher - gossip on'),
(967901, 0, 0, 0, 0, 0, 0, 0, 230039, 0, 21, 16, 230147, 230152, 0, 0, 0, 0, 0, 0, 0, 'Tobias Seecher - one of his two thanks'),
(967901, 0, 1, 37, 41, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tobias Seecher - freed, in progress (41)'),
(967905, 0, 0, 37, 41, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tobias Seecher - done (41)'),
(967905, 0, 1, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tobias Seecher - gone, for a week'),
(968235, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - gone'),
(903923, 0, 1, 80, 0, 0, 0, 0, 15551, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230201, 'Tomb of Seven - the way in open again: Doom''rel home, failed (3)'),
(903924, 0, 1, 9, 399065, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Tomb of Seven - the chest back for an hour (Q2: the C++ slip of 3 600 000 s is 3 600)'),
(903924, 0, 2, 80, 0, 0, 0, 0, 15334, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Tomb of Seven - the exit open: done (3)'),
(903924, 0, 3, 80, 0, 0, 0, 0, 15551, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Tomb of Seven - the way in open: done (3)'),
(993821, 0, 1, 80, 1, 0, 0, 0, 15540, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Magmus - the north golem door shut: the Iron Hall in progress (5)'),
(993821, 0, 2, 80, 1, 0, 0, 0, 15651, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Magmus - the south golem door shut: the Iron Hall in progress (5)'),
(993822, 0, 1, 80, 0, 0, 0, 0, 15540, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Magmus - the north golem door open: the Iron Hall failed (5)'),
(993822, 0, 2, 80, 0, 0, 0, 0, 15651, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Magmus - the south golem door open: the Iron Hall failed (5)'),
(993823, 0, 1, 80, 0, 0, 0, 0, 15540, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Magmus - the north golem door open: the Iron Hall done (5)'),
(993823, 0, 2, 80, 0, 0, 0, 0, 15651, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Magmus - the south golem door open: the Iron Hall done (5)'),
(993823, 0, 3, 80, 0, 0, 0, 0, 35820, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Magmus - the throne room open: the Iron Hall done (5)'),
(993823, 0, 4, 37, 53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Princess swap - nobody blocks it yet (53)'),
(993823, 0, 5, 92, 2300055, 1584, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Princess swap - every player in the depths asked'),
(993823, 0, 6, 39, 2300056, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Princess swap - a second on, if nobody lacks the quest'),
(947614, 0, 1, 80, 0, 0, 0, 0, 43094, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Watchman Doomgrip - the secret door open: done (8)'),
(898311, 0, 2, 68, 2300057, 2, 8906, 80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Golem Lord Argelmach - the Ragereaver Golems within 80 yd at his attacker'),
(898311, 0, 3, 68, 2300057, 2, 8907, 80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Golem Lord Argelmach - the Wrath Hammer Constructs within 80 yd at his attacker'),
(949913, 0, 2, 39, 2300058, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Plugger Spazzring - the bar hostile, once'),
(954510, 0, 0, 39, 2300060, 2300061, 2300062, 0, 0, 0, 0, 0, 17, 33, 50, 0, 0, 0, 0, 0, 0, 'Grim Patron - exclaims, cheers or laughs'),
(954710, 0, 0, 39, 2300060, 2300061, 2300062, 0, 0, 0, 0, 0, 17, 33, 50, 0, 0, 0, 0, 0, 0, 'Guzzling Patron - exclaims, cheers or laughs'),
(955410, 0, 0, 39, 2300060, 2300061, 2300062, 0, 0, 0, 0, 0, 17, 33, 50, 0, 0, 0, 0, 0, 0, 'Hammered Patron - exclaims, cheers or laughs'),
(915606, 0, 0, 10, 9178, 60000, 30, 200, 0, 0, 0, 0, 9, 2300066, -1, 1, 1029.29, -224.058, -61.9462, -2.35619, 0, 'Burning Spirit - at rune 15547, running, after Flamelash (30 at most)'),
(915607, 0, 0, 10, 9178, 60000, 30, 200, 0, 0, 0, 0, 9, 2300066, -1, 1, 978.344, -240.967, -61.9462, -2.35619, 0, 'Burning Spirit - at rune 15550, running, after Flamelash (30 at most)'),
(915608, 0, 0, 10, 9178, 60000, 30, 200, 0, 0, 0, 0, 9, 2300066, -1, 1, 1029.22, -257.987, -61.9462, -2.35619, 0, 'Burning Spirit - at rune 15552, running, after Flamelash (30 at most)'),
(915609, 0, 0, 10, 9178, 60000, 30, 200, 0, 0, 0, 0, 9, 2300066, -1, 1, 995.262, -257.966, -61.9462, -2.35619, 0, 'Burning Spirit - at rune 15577, running, after Flamelash (30 at most)'),
(915610, 0, 0, 10, 9178, 60000, 30, 200, 0, 0, 0, 0, 9, 2300066, -1, 1, 1046.23, -241.007, -61.9462, -2.35619, 0, 'Burning Spirit - at rune 15629, running, after Flamelash (30 at most)'),
(915611, 0, 0, 10, 9178, 60000, 30, 200, 0, 0, 0, 0, 9, 2300066, -1, 1, 1012.31, -207.095, -61.9462, -2.35619, 0, 'Burning Spirit - at rune 15642, running, after Flamelash (30 at most)'),
(915612, 0, 0, 10, 9178, 60000, 30, 200, 0, 0, 0, 0, 9, 2300066, -1, 1, 1012.28, -274.911, -61.9462, -2.35619, 0, 'Burning Spirit - at rune 17124, running, after Flamelash (30 at most)'),
(1009630, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230167, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - "The Sons of Thaurissan shall watch you perish in the Ring of the Law!"'),
(1009631, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230168, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - "Unleash the fury and let it be done!"'),
(1009631, 0, 1, 39, 2300127, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the waves'),
(1009632, 0, 0, 39, 2300038, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - waits (home on the spot)'),
(1009634, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230169, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - "Good riddance!"'),
(1009634, 0, 1, 39, 2300038, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - waits (home on the spot)'),
(1009634, 0, 2, 39, 2300129, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the boss'),
(1009635, 0, 0, 37, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - done (0)'),
(1009635, 0, 1, 39, 2300065, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Arena crowd - neutral, then Grimstone gone'),
(1009635, 0, 2, 9, 399068, 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10230225, 'Arena spoils - back for a minute (Theldren done)'),
(1009635, 0, 3, 37, 30, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10230225, 'Theldren done (30)'),
(1009601, 0, 0, 37, 49, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - a Dredge Worm dead (49)'),
(1009601, 0, 1, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230231, 'Ring of Law - the eighth mob dead: no wipe check (55)'),
(1009601, 0, 2, 39, 2300128, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 230231, 'Grimstone - 10 s on, seen and walking'),
(1009602, 0, 0, 37, 49, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - a Deep Stinger dead (49)'),
(1009602, 0, 1, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230231, 'Ring of Law - the eighth mob dead: no wipe check (55)'),
(1009602, 0, 2, 39, 2300128, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 230231, 'Grimstone - 10 s on, seen and walking'),
(1009603, 0, 0, 37, 49, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - a Dark Screecher dead (49)'),
(1009603, 0, 1, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230231, 'Ring of Law - the eighth mob dead: no wipe check (55)'),
(1009603, 0, 2, 39, 2300128, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 230231, 'Grimstone - 10 s on, seen and walking'),
(1009604, 0, 0, 37, 49, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - a Burrowing Thundersnout dead (49)'),
(1009604, 0, 1, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230231, 'Ring of Law - the eighth mob dead: no wipe check (55)'),
(1009604, 0, 2, 39, 2300128, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 230231, 'Grimstone - 10 s on, seen and walking'),
(1009605, 0, 0, 37, 49, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - a Cave Creeper dead (49)'),
(1009605, 0, 1, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230231, 'Ring of Law - the eighth mob dead: no wipe check (55)'),
(1009605, 0, 2, 39, 2300128, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 230231, 'Grimstone - 10 s on, seen and walking'),
(1009606, 0, 0, 37, 49, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - a Borer Beetle dead (49)'),
(1009606, 0, 1, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230231, 'Ring of Law - the eighth mob dead: no wipe check (55)'),
(1009606, 0, 2, 39, 2300128, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 230231, 'Grimstone - 10 s on, seen and walking'),
(1009611, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Gorosh the Dervish dead: no wipe check (55)'),
(1009611, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009611, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Gorosh the Dervish dead: the end taken (51)'),
(1009612, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Grizzle dead: no wipe check (55)'),
(1009612, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009612, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Grizzle dead: the end taken (51)'),
(1009613, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Eviscerator dead: no wipe check (55)'),
(1009613, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009613, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Eviscerator dead: the end taken (51)'),
(1009614, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Ok''thor the Breaker dead: no wipe check (55)'),
(1009614, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009614, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Ok''thor the Breaker dead: the end taken (51)'),
(1009615, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Anub''shiah dead: no wipe check (55)'),
(1009615, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009615, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Anub''shiah dead: the end taken (51)'),
(1009616, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Hedrum the Creeper dead: no wipe check (55)'),
(1009616, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009616, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Hedrum the Creeper dead: the end taken (51)'),
(1009617, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Theldren dead: no wipe check (55)'),
(1009617, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009617, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Theldren dead: the end taken (51)'),
(1009641, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Gorosh the Dervish gone: no wipe check (55)'),
(1009641, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009641, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Gorosh the Dervish gone: the end taken (51)'),
(1009642, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Grizzle gone: no wipe check (55)'),
(1009642, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009642, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Grizzle gone: the end taken (51)'),
(1009643, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Eviscerator gone: no wipe check (55)'),
(1009643, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009643, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Eviscerator gone: the end taken (51)'),
(1009644, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Ok''thor the Breaker gone: no wipe check (55)'),
(1009644, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009644, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Ok''thor the Breaker gone: the end taken (51)'),
(1009645, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Anub''shiah gone: no wipe check (55)'),
(1009645, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009645, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Anub''shiah gone: the end taken (51)'),
(1009646, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Hedrum the Creeper gone: no wipe check (55)'),
(1009646, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009646, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Hedrum the Creeper gone: the end taken (51)'),
(1009647, 0, 0, 37, 55, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Theldren gone: no wipe check (55)'),
(1009647, 0, 1, 39, 2300130, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - 5 s on, the gates and the walk'),
(1009647, 0, 2, 37, 51, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - Theldren gone: the end taken (51)'),
(1009621, 0, 0, 39, 2300132, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the wipe check');

DELETE FROM `generic_scripts` WHERE `id` IN (2300001, 2300002, 2300003, 2300004, 2300005, 2300006, 2300007, 2300008, 2300009, 2300010, 2300011, 2300012, 2300013, 2300014, 2300015, 2300016, 2300017, 2300018, 2300019, 2300020, 2300021, 2300022, 2300023, 2300024, 2300025, 2300026, 2300027, 2300028, 2300029, 2300030, 2300031, 2300032, 2300033, 2300034, 2300035, 2300036, 2300037, 2300038, 2300039, 2300040, 2300041, 2300042, 2300043, 2300044, 2300045, 2300046, 2300047, 2300048, 2300049, 2300050, 2300051, 2300052, 2300053, 2300054, 2300055, 2300056, 2300057, 2300058, 2300059, 2300060, 2300061, 2300062, 2300063, 2300064, 2300065, 2300066, 2300067, 2300068, 2300069, 2300070, 2300071, 2300072, 2300073, 2300074, 2300075, 2300076, 2300077, 2300078, 2300079, 2300080, 2300081, 2300082, 2300083, 2300084, 2300085, 2300086, 2300087, 2300088, 2300089, 2300090, 2300091, 2300092, 2300093, 2300094, 2300095, 2300096, 2300097, 2300098, 2300099, 2300100, 2300101, 2300102, 2300103, 2300104, 2300105, 2300106, 2300107, 2300108, 2300109, 2300110, 2300111, 2300112, 2300113, 2300114, 2300115, 2300116, 2300117, 2300118, 2300119, 2300120, 2300121, 2300122, 2300123, 2300124, 2300125, 2300126, 2300127, 2300128, 2300129, 2300130, 2300131, 2300132, 2300133);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(2300001, 0, 0, 20, 14, 0, 0, 0, 9033, 100, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Angerforge''s alarm - follows the general'),
(2300002, 0, 0, 32, 4623, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb of Seven - over unless in progress (call 1)'),
(2300002, 0, 1, 4, 46, 256, 2, 0, 91025, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Anger''rel - attackable'),
(2300002, 0, 2, 22, 54, 0, 0, 0, 91025, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Anger''rel - hostile'),
(2300002, 0, 3, 49, 1, 0, 0, 0, 91025, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Anger''rel - into the fight'),
(2300002, 30, 4, 32, 4623, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb of Seven - over unless in progress (call 2)'),
(2300002, 30, 5, 4, 46, 256, 2, 0, 91026, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Seeth''rel - attackable'),
(2300002, 30, 6, 22, 54, 0, 0, 0, 91026, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Seeth''rel - hostile'),
(2300002, 30, 7, 49, 1, 0, 0, 0, 91026, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Seeth''rel - into the fight'),
(2300002, 60, 8, 32, 4623, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb of Seven - over unless in progress (call 3)'),
(2300002, 60, 9, 4, 46, 256, 2, 0, 91023, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Dope''rel - attackable'),
(2300002, 60, 10, 22, 54, 0, 0, 0, 91023, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Dope''rel - hostile'),
(2300002, 60, 11, 49, 1, 0, 0, 0, 91023, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Dope''rel - into the fight'),
(2300002, 90, 12, 32, 4623, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb of Seven - over unless in progress (call 4)'),
(2300002, 90, 13, 4, 46, 256, 2, 0, 91022, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Gloom''rel - attackable'),
(2300002, 90, 14, 22, 54, 0, 0, 0, 91022, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Gloom''rel - hostile'),
(2300002, 90, 15, 49, 1, 0, 0, 0, 91022, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Gloom''rel - into the fight'),
(2300002, 120, 16, 32, 4623, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb of Seven - over unless in progress (call 5)'),
(2300002, 120, 17, 4, 46, 256, 2, 0, 91024, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Vile''rel - attackable'),
(2300002, 120, 18, 22, 54, 0, 0, 0, 91024, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Vile''rel - hostile'),
(2300002, 120, 19, 49, 1, 0, 0, 0, 91024, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Vile''rel - into the fight'),
(2300002, 150, 20, 32, 4623, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb of Seven - over unless in progress (call 6)'),
(2300002, 150, 21, 4, 46, 256, 2, 0, 91021, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Hate''rel - attackable'),
(2300002, 150, 22, 22, 54, 0, 0, 0, 91021, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Hate''rel - hostile'),
(2300002, 150, 23, 49, 1, 0, 0, 0, 91021, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Hate''rel - into the fight'),
(2300002, 180, 24, 32, 4623, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb of Seven - over unless in progress (call 7)'),
(2300002, 180, 25, 4, 46, 256, 2, 0, 91020, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Doom''rel - attackable'),
(2300002, 180, 26, 22, 54, 0, 0, 0, 91020, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Doom''rel - hostile'),
(2300002, 180, 27, 49, 1, 0, 0, 0, 91020, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230014, 'Doom''rel - into the fight'),
(2300003, 0, 0, 71, 0, 0, 0, 0, 91025, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anger''rel - back if dead'),
(2300003, 0, 1, 22, 734, 0, 0, 0, 91025, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anger''rel - neutral again'),
(2300003, 0, 2, 4, 46, 256, 1, 0, 91025, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anger''rel - not attackable again'),
(2300003, 0, 3, 71, 0, 0, 0, 0, 91026, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Seeth''rel - back if dead'),
(2300003, 0, 4, 22, 734, 0, 0, 0, 91026, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Seeth''rel - neutral again'),
(2300003, 0, 5, 4, 46, 256, 1, 0, 91026, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Seeth''rel - not attackable again'),
(2300003, 0, 6, 71, 0, 0, 0, 0, 91023, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dope''rel - back if dead'),
(2300003, 0, 7, 22, 734, 0, 0, 0, 91023, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dope''rel - neutral again'),
(2300003, 0, 8, 4, 46, 256, 1, 0, 91023, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dope''rel - not attackable again'),
(2300003, 0, 9, 71, 0, 0, 0, 0, 91022, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gloom''rel - back if dead'),
(2300003, 0, 10, 22, 734, 0, 0, 0, 91022, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gloom''rel - neutral again'),
(2300003, 0, 11, 4, 46, 256, 1, 0, 91022, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gloom''rel - not attackable again'),
(2300003, 0, 12, 71, 0, 0, 0, 0, 91024, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vile''rel - back if dead'),
(2300003, 0, 13, 22, 734, 0, 0, 0, 91024, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vile''rel - neutral again'),
(2300003, 0, 14, 4, 46, 256, 1, 0, 91024, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vile''rel - not attackable again'),
(2300003, 0, 15, 71, 0, 0, 0, 0, 91021, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hate''rel - back if dead'),
(2300003, 0, 16, 22, 734, 0, 0, 0, 91021, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hate''rel - neutral again'),
(2300003, 0, 17, 4, 46, 256, 1, 0, 91021, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hate''rel - not attackable again'),
(2300003, 0, 18, 71, 0, 0, 0, 0, 91020, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doom''rel - back if dead'),
(2300003, 0, 19, 22, 734, 0, 0, 0, 91020, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doom''rel - neutral again'),
(2300003, 0, 20, 4, 46, 256, 1, 0, 91020, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doom''rel - not attackable again'),
(2300003, 0, 21, 37, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb of Seven - not started again'),
(2300004, 0, 0, 14, 10255, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Warbringer Construct - awake'),
(2300004, 0, 1, 4, 46, 33554946, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Warbringer Construct - selectable, attackable'),
(2300004, 0, 2, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Warbringer Construct - at the watchman''s attacker'),
(2300005, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gnashjaw - gone with his master'),
(2300006, 0, 0, 14, 5384, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Malgen Longspear - up again'),
(2300006, 0, 1, 15, 13809, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Malgen Longspear - Frost Trap'),
(2300006, 0, 2, 26, 0, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Malgen Longspear - at a random attacker'),
(2300006, 0, 3, 115, 1605213, 49000, 0, 59000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Malgen Longspear - the next Feign Death 50-60 s after this one'),
(2300006, 0, 4, 115, 1605201, 56, 0, 0, 0, 0, 0, 16, 0, 0, 2, 0, 0, 0, 0, 0, 0, 'Malgen Longspear - Aimed Shot on from slot 56, as the C++ timer paused'),
(2300006, 0, 5, 115, 1605202, 57, 0, 0, 0, 0, 0, 16, 0, 0, 2, 0, 0, 0, 0, 0, 0, 'Malgen Longspear - Multi-Shot on from slot 57, as the C++ timer paused'),
(2300007, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 4934, 0, 0, 0, 0, 0, 0, 0, 0, 'Hurley Blackbreath - "Get away from those kegs!"'),
(2300007, 0, 1, 3, 0, 0, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, 886.652, -152.042, -49.76, 0, 0, 'Hurley Blackbreath - runs along the bar (point 0)'),
(2300008, 0, 0, 20, 14, 0, 0, 0, 9537, 20, 8, 16, 0, 0, 0, 0, 2, 0, 0, 0, 0, 'Blackbreath Crony - follows Hurley'),
(2300009, 0, 0, 10, 9537, 300000, 0, 0, 0, 0, 0, 16, 1, 2300007, -1, 1, 856.087, -149.747, -49.672, 0.059, 0, 'Thunderbrew kegs - Hurley Blackbreath'),
(2300009, 0, 1, 10, 9541, 0, 0, 0, 0, 0, 0, 16, 196608, 2300008, -1, 7, 856.087, -149.747, -49.672, 2, 0, 'Thunderbrew kegs - a Blackbreath Crony by him (1 of 4)'),
(2300009, 0, 2, 10, 9541, 0, 0, 0, 0, 0, 0, 16, 196608, 2300008, -1, 7, 856.087, -149.747, -49.672, 2, 0, 'Thunderbrew kegs - a Blackbreath Crony by him (2 of 4)'),
(2300009, 0, 3, 10, 9541, 0, 0, 0, 0, 0, 0, 16, 196608, 2300008, -1, 7, 856.087, -149.747, -49.672, 2, 0, 'Thunderbrew kegs - a Blackbreath Crony by him (3 of 4)'),
(2300009, 0, 4, 10, 9541, 0, 0, 0, 0, 0, 0, 16, 196608, 2300008, -1, 7, 856.087, -149.747, -49.672, 2, 0, 'Thunderbrew kegs - a Blackbreath Crony by him (4 of 4)'),
(2300010, 0, 0, 37, 42, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thunderbrew Lager Keg - one more broken (42)'),
(2300010, 0, 1, 37, 6, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230190, 'Thunderbrew Lager Keg - the third: Thunderbrew done (6)'),
(2300010, 0, 2, 39, 2300009, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230040, 'Thunderbrew Lager Keg - the third: Hurley comes'),
(2300011, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 230102, 0, 0, 0, 0, 0, 0, 0, 0, 'Watchman Doomgrip - "Don''t let them take the moutain hearth!"'),
(2300012, 0, 0, 10, 9476, 300000, 0, 0, 0, 0, 0, 16, 0, 2300011, 6, 1, 819.45, -348.96, -50.49, 0.35, 0, 'Relic Coffer Doors - Watchman Doomgrip, at the player'),
(2300013, 0, 0, 37, 46, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Relic Coffer Door - one more open (46)'),
(2300013, 0, 1, 37, 7, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230191, 'Relic Coffer Door - the twelfth: the coffers done (7)'),
(2300013, 0, 2, 39, 2300012, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230050, 'Relic Coffer Door - the twelfth: Doomgrip comes'),
(2300014, 0, 0, 10, 9437, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 815.6, -168.54, -49.75, 5.97, 0, 'Dark Keeper Portrait - Dark Keeper Vorfalk'),
(2300014, 0, 1, 76, 164820, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 831.54, -339.529, -46.682, 0.802851, 0, 'Dark Keeper Portrait - his nameplate'),
(2300014, 0, 2, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Keeper Portrait - the vault done (1)'),
(2300015, 0, 0, 10, 9438, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 846.66, -317.18, -50.29, 3.9, 0, 'Dark Keeper Portrait - Dark Keeper Bethek'),
(2300015, 0, 1, 76, 164821, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 831.54, -339.529, -46.682, 0.802851, 0, 'Dark Keeper Portrait - his nameplate'),
(2300015, 0, 2, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Keeper Portrait - the vault done (1)'),
(2300016, 0, 0, 10, 9439, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 963.27, -343.73, -71.74, 2.22, 0, 'Dark Keeper Portrait - Dark Keeper Uggel'),
(2300016, 0, 1, 76, 164822, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 831.54, -339.529, -46.682, 0.802851, 0, 'Dark Keeper Portrait - his nameplate'),
(2300016, 0, 2, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Keeper Portrait - the vault done (1)'),
(2300017, 0, 0, 10, 9441, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 545.49, -162.49, -35.46, 5.86, 0, 'Dark Keeper Portrait - Dark Keeper Zimrel'),
(2300017, 0, 1, 76, 164823, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 831.54, -339.529, -46.682, 0.802851, 0, 'Dark Keeper Portrait - his nameplate'),
(2300017, 0, 2, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Keeper Portrait - the vault done (1)'),
(2300018, 0, 0, 10, 9442, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 681.52, -11.55, -60.06, 1.98, 0, 'Dark Keeper Portrait - Dark Keeper Ofgut'),
(2300018, 0, 1, 76, 164824, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 831.54, -339.529, -46.682, 0.802851, 0, 'Dark Keeper Portrait - his nameplate'),
(2300018, 0, 2, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Keeper Portrait - the vault done (1)'),
(2300019, 0, 0, 10, 9443, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 803.64, -248.0, -43.3, 2.6, 0, 'Dark Keeper Portrait - Dark Keeper Pelver'),
(2300019, 0, 1, 76, 164825, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 831.54, -339.529, -46.682, 0.802851, 0, 'Dark Keeper Portrait - his nameplate'),
(2300019, 0, 2, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Keeper Portrait - the vault done (1)'),
(2300020, 0, 0, 39, 2300014, 2300015, 2300016, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'Dark Keeper Portrait - one of three (1 of 2)'),
(2300021, 0, 0, 39, 2300017, 2300018, 2300019, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'Dark Keeper Portrait - one of three (2 of 2)'),
(2300022, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 5271, 0, 0, 0, 0, 0, 0, 0, 0, 'Anvilrage Guardsman - "You can''t hide from us. Prepare to burn!"'),
(2300022, 0, 1, 3, 2, 0, 0, 2, 0, 0, 0, 16, 1, 0, 0, 0, 0, 0, 0, -1, 0, 'Anvilrage Guardsman - at the player'),
(2300023, 0, 0, 3, 2, 0, 0, 2, 0, 0, 0, 16, 1, 0, 0, 0, 2, 0, 0, -1, 0, 'Anvilrage Guardsman - the second, at the player too'),
(2300024, 0, 0, 10, 8891, 0, 0, 0, 0, 0, 0, 16, 1, 2300022, -1, 7, 642.366, -274.5155, -43.10918, 0.4712389, 0, 'Shadowforge bridge - the first Anvilrage Guardsman'),
(2300024, 0, 1, 10, 8891, 0, 0, 0, 0, 0, 0, 16, 0, 2300023, -1, 7, 740.1137, -283.3448, -42.75082, 2.86234, 0, 'Shadowforge bridge - the second Anvilrage Guardsman'),
(2300024, 0, 2, 37, 33, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowforge bridge - done (33)'),
(2300025, 10, 0, 37, 31, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230110, 'Phalanx - the patrol called (31): through the bar door'),
(2300026, 0, 0, 32, 230108, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Phalanx - over unless alive and not woken yet'),
(2300026, 0, 1, 4, 147, 1, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Phalanx - gossip off: woken'),
(2300026, 0, 2, 37, 34, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230107, 'Phalanx - Plugger done (34), if he is down'),
(2300026, 0, 3, 39, 2300025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230106, 'Phalanx - the patrol in 10 s, Plugger done'),
(2300026, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 16, 230103, 0, 0, 0, 0, 0, 0, 0, 0, 'Phalanx - "Violence! Property damage! None shall pass!!"'),
(2300026, 0, 5, 34, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 868.122, -223.884, -43.695, 2.06059, 0, 'Phalanx - home at the keep door'),
(2300026, 0, 6, 3, 0, 0, 0, 2, 0, 0, 0, 16, 1, 0, 0, 0, 865.555, -219.056, -43.7, 0, 0, 'Phalanx - to the keep door (point 1)'),
(2300026, 0, 7, 22, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Phalanx - hostile'),
(2300027, 5, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 230108, 0, 0, 0, 0, 0, 0, 0, 999, 'Plugger Spazzring - "Hey, my pockets were picked!"'),
(2300027, 5, 1, 22, 54, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 999, 'Plugger Spazzring - hostile'),
(2300027, 5, 2, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 999, 'Plugger Spazzring - no more lines (phase 1)'),
(2300028, 0, 0, 37, 34, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Iron Ale Mug - one more stolen: warned (34)'),
(2300028, 0, 1, 37, 45, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Iron Ale Mug - one more stolen (45)'),
(2300028, 0, 2, 37, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230194, 'Dark Iron Ale Mug - the third: Plugger in progress (34)'),
(2300028, 0, 3, 0, 1, 0, 0, 0, 47703, 0, 9, 18, 230109, 230110, 230111, 0, 0, 0, 0, 0, 230111, 'Plugger Spazzring - one of his three warnings'),
(2300028, 0, 4, 35, 0, 0, 0, 0, 47703, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Plugger Spazzring - faces the thief'),
(2300028, 0, 5, 0, 1, 0, 0, 0, 47703, 0, 9, 18, 230112, 230113, 0, 0, 0, 0, 0, 0, 230105, 'Plugger Spazzring - the third theft: one of his two yells'),
(2300028, 0, 6, 22, 54, 1, 0, 0, 47703, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230105, 'Plugger Spazzring - hostile'),
(2300028, 0, 7, 26, 0, 0, 0, 0, 47703, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230105, 'Plugger Spazzring - at the thief'),
(2300029, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 230114, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - "That one''s empty!!"'),
(2300029, 5, 1, 3, 0, 0, 3, 2, 0, 0, 0, 16, 103, 0, 0, 0, 867.923, -188.006, -43.7037, 0, 0, 'Private Rocknot - to waypoint 3 (point 103)'),
(2300030, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 230115, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - "Ah, empty again!"'),
(2300030, 5, 1, 3, 0, 0, 3, 2, 0, 0, 0, 16, 104, 0, 0, 0, 863.296, -190.795, -43.7037, 0, 0, 'Private Rocknot - to waypoint 4 (point 104)'),
(2300031, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 230115, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - "Ah, empty again!"'),
(2300031, 5, 1, 3, 0, 0, 3, 2, 0, 0, 0, 16, 105, 0, 0, 0, 856.14, -194.653, -43.7037, 0, 0, 'Private Rocknot - to waypoint 5 (point 105)'),
(2300032, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 230114, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - "That one''s empty!!"'),
(2300032, 5, 1, 3, 0, 0, 3, 2, 0, 0, 0, 16, 106, 0, 0, 0, 851.879, -196.928, -43.7037, 0, 0, 'Private Rocknot - to waypoint 6 (point 106)'),
(2300033, 0, 0, 15, 14872, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - Drunken Rage'),
(2300033, 2, 1, 80, 0, 0, 0, 0, 39925, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Iron Keg Shotgun - broken'),
(2300033, 3, 2, 80, 2, 0, 0, 0, 15298, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3600101, 'Bar Door - blown open, if shut'),
(2300033, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 16, 230116, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - "ALE!"'),
(2300033, 3, 4, 80, 0, 0, 0, 0, 43116, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keg Trap - off'),
(2300033, 7, 5, 39, 2300026, 0, 0, 0, 46615, 0, 9, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - Phalanx woken'),
(2300033, 7, 6, 37, 2, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - done (2): the patrons near the keg pissed'),
(2300033, 15, 7, 3, 0, 0, 3, 2, 0, 0, 0, 16, 107, 0, 0, 0, 877.035, -187.048, -43.7037, 0, 0, 'Private Rocknot - to waypoint 7 (point 107)'),
(2300034, 0, 0, 80, 0, 0, 0, 0, 15298, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3600101, 'Bar Door - opened, if shut'),
(2300034, 0, 1, 20, 14, 0, 0, 0, 46613, 0, 9, 18, 0, 0, 0, 0, 2, 0, 0, 0, 0, 'Mistress Nagmara - follows Rocknot'),
(2300034, 2, 2, 3, 0, 0, 3, 2, 0, 0, 0, 16, 117, 0, 0, 0, 872.169, -227.425, -43.5566, 0, 0, 'Private Rocknot - to waypoint 17 (point 117)'),
(2300035, 0, 0, 20, 0, 0, 0, 1, 46613, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - stops following'),
(2300035, 0, 1, 3, 0, 0, 3, 2, 46613, 0, 9, 18, 1, 0, 0, 0, 878.1779, -222.0662, -49.96714, 0, 0, 'Mistress Nagmara - under the stair'),
(2300035, 5, 2, 35, 0, 0, 0, 0, 46613, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - faces Rocknot'),
(2300035, 5, 3, 35, 0, 0, 0, 0, 46613, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - faces Nagmara'),
(2300035, 9, 4, 37, 32, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - done (32): the kisses begin'),
(2300036, 0, 0, 32, 230096, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - over if the potion is under way'),
(2300036, 0, 1, 4, 147, 3, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - no gossip, no quests'),
(2300036, 0, 2, 4, 147, 2, 2, 0, 46614, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - no quests'),
(2300036, 0, 3, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - off her round'),
(2300036, 0, 4, 20, 14, 0, 0, 0, 46614, 0, 9, 16, 0, 0, 0, 0, 2, 0, 0, 0, 0, 'Mistress Nagmara - follows Rocknot'),
(2300037, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - stops'),
(2300037, 0, 1, 35, 0, 0, 0, 0, 46614, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - faces Rocknot'),
(2300037, 0, 2, 35, 0, 0, 0, 0, 46614, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - faces Nagmara'),
(2300037, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 16, 230119, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - "Hey, Rocknot!"'),
(2300037, 5, 4, 0, 0, 0, 0, 0, 0, 0, 0, 16, 230120, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - "Let''s go, honey."'),
(2300037, 9, 5, 15, 14928, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - Nagmara''s Love Potion'),
(2300037, 9, 6, 37, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - in progress (32): Rocknot takes her walk'),
(2300037, 9, 7, 20, 14, 0, 0, 0, 46614, 0, 9, 16, 0, 0, 0, 0, 2, 0, 0, 0, 0, 'Mistress Nagmara - follows Rocknot'),
(2300037, 9, 8, 3, 0, 0, 3, 2, 46614, 0, 9, 18, 100, 0, 0, 0, 885.185, -194.007, -43.4584, 0, 230093, 'Private Rocknot - to waypoint 0 (point 100)'),
(2300038, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Escort - stops where he stands'),
(2300038, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Escort - home on the spot (an evade comes back here)'),
(2300039, 0, 0, 37, 38, 2, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jail break - failed (38)'),
(2300039, 0, 1, 70, 4322, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jail break - quest 4322 failed for the group'),
(2300039, 0, 2, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Jail break - the escortee gone, if alive'),
(2300040, 0, 0, 63, 230038, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jail break - a group member joins Windsor''s leg'),
(2300048, 0, 0, 32, 230139, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - over unless he waits at the Dughal cell (node 7)'),
(2300048, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 230129, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - "Get him out of there!"'),
(2300042, 0, 0, 4, 46, 33554434, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - not selectable, not about (the C++ made him invisible)'),
(2300042, 0, 1, 10, 9682, 0, 0, 0, 0, 0, 0, 16, 0, 2300043, -1, 7, 403.61, -51.71, -63.92, 3.6, 0, 'Marshal Reginald Windsor - comes out where Windsor stood'),
(2300042, 0, 2, 37, 40, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - the supply room done (40)'),
(2300042, 1, 3, 18, 0, 604800, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - gone, for a week'),
(2300043, 0, 0, 22, 11, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - friendly'),
(2300043, 0, 1, 61, 230039, 14400, 0, 0, 0, 0, 0, 16, 0, 0, 230148, 2300039, 0, 0, 0, 0, 0, 'Jail Break! - Reginald''s leg: 4 h, it fails with its group'),
(2300043, 0, 2, 90, 2300041, 0, 0, 0, 0, 0, 0, 17, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Jail Break! - the starter and the group joined to Reginald''s leg'),
(2300043, 0, 3, 60, 2, 0, 2500, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - walks (the template of his entry, from the start, 2.5 s on)'),
(2300041, 0, 0, 63, 230039, 0, 0, 0, 0, 0, 0, 16, 0, 2300044, 0, 2300049, 0, 0, 0, 0, 0, 'Jail Break! - a group member joins Reginald''s leg: credit at its end, the quest failed with it'),
(2300044, 0, 0, 7, 4322, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 230151, 'Jail Break! - credit for a member alive by Reginald'),
(2300049, 0, 0, 37, 38, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jail break - failed (38)'),
(2300049, 0, 1, 70, 4322, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jail break - quest 4322 failed for the group'),
(2300045, 0, 0, 32, 230177, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - over unless he waits at the Jaz cell and the guards live'),
(2300045, 0, 1, 22, 54, 1, 0, 0, 47625, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jaz - hostile'),
(2300045, 0, 2, 26, 0, 0, 0, 0, 47625, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jaz - at Marshal Reginald Windsor'),
(2300045, 0, 3, 22, 54, 1, 0, 0, 47624, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ograbisi - hostile'),
(2300045, 0, 4, 26, 0, 0, 0, 0, 47624, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ograbisi - at Marshal Reginald Windsor'),
(2300045, 0, 5, 0, 0, 0, 0, 0, 47624, 0, 9, 18, 230151, 0, 0, 0, 0, 0, 0, 0, 0, 'Ograbisi - "Ograbisi needs new hat."'),
(2300046, 0, 0, 32, 230178, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - over unless he waits at the Shill Dinger cell and the guards live'),
(2300046, 0, 1, 22, 54, 1, 0, 0, 47627, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shill Dinger - hostile'),
(2300046, 0, 2, 26, 0, 0, 0, 0, 47627, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shill Dinger - at Marshal Reginald Windsor'),
(2300046, 0, 3, 0, 0, 0, 0, 0, 47627, 0, 9, 18, 230148, 0, 0, 0, 0, 0, 0, 0, 0, 'Shill Dinger - "Perhaps Ograbisi will use your head as a tiny little hat when I''m through with you."'),
(2300047, 0, 0, 32, 230179, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Reginald Windsor - over unless he waits at the Crest Killer cell and the guards live'),
(2300047, 0, 1, 22, 54, 1, 0, 0, 47629, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Crest Killer - hostile'),
(2300047, 0, 2, 26, 0, 0, 0, 0, 47629, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Crest Killer - at Marshal Reginald Windsor'),
(2300050, 0, 0, 0, 0, 0, 0, 0, 47629, 0, 9, 18, 230149, 0, 0, 0, 0, 0, 0, 0, 1000, 'Crest Killer - "Where I come from, you get shanked for opening another inmate''s cell door!"'),
(2300051, 0, 0, 22, 54, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patron - Dark Iron till the respawn'),
(2300051, 0, 1, 28, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patron - stands'),
(2300051, 0, 2, 1, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patron - no emote'),
(2300051, 0, 3, 20, 1, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 3, 0, 0, 0, 0, 'Bar patron - wanders 3 yd'),
(2300052, 0, 0, 32, 230195, 0, 0, 0, 46614, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - stays if kissing Nagmara (15064)'),
(2300052, 0, 1, 0, 0, 0, 0, 0, 46614, 0, 9, 18, 230154, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - "I''m out of here!"'),
(2300052, 0, 2, 18, 0, 0, 0, 0, 46614, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - gone'),
(2300052, 0, 3, 15, 15341, 2, 0, 0, 46613, 0, 9, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - Vanish'),
(2300052, 0, 4, 18, 0, 0, 0, 0, 46613, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - gone'),
(2300033, 7, 8, 0, 0, 0, 0, 0, 91064, 0, 9, 18, 230155, 230153, 230155, 230156, 0, 0, 0, 0, 0, 'Guzzling Patron - pissed at the keg'),
(2300033, 7, 9, 0, 0, 0, 0, 0, 91017, 0, 9, 18, 230155, 230153, 230155, 230156, 0, 0, 0, 0, 0, 'Grim Patron - pissed at the keg'),
(2300033, 7, 10, 0, 0, 0, 0, 0, 48094, 0, 9, 18, 230155, 230153, 230155, 230156, 0, 0, 0, 0, 0, 'Grim Patron - pissed at the keg'),
(2300033, 7, 11, 0, 0, 0, 0, 0, 91012, 0, 9, 18, 230155, 230153, 230155, 230156, 0, 0, 0, 0, 0, 'Grim Patron - pissed at the keg'),
(2300033, 7, 12, 0, 0, 0, 0, 0, 91068, 0, 9, 18, 230155, 230153, 230155, 230156, 0, 0, 0, 0, 0, 'Guzzling Patron - pissed at the keg'),
(2300033, 7, 13, 0, 0, 0, 0, 0, 90890, 0, 9, 18, 230155, 230153, 230155, 230156, 0, 0, 0, 0, 0, 'Guzzling Patron - pissed at the keg'),
(2300053, 0, 0, 3, 3, 0, 1, 2, 0, 0, 0, 16, 0, 0, 0, 0, 865.5645, -219.7471, -43.7033, 2, 0, 'Bar patrol - into the Grim Guzzler'),
(2300025, 10, 1, 80, 0, 0, 0, 0, 15298, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3600101, 'Bar Door - opened for the patrol, if shut'),
(2300025, 10, 2, 10, 8911, 0, 0, 0, 0, 0, 0, 16, 196608, 2300053, -1, 7, 872.7059, -232.5491, -43.7525, 2, 230110, 'Phalanx - the patrol: a Fireguard Destroyer behind the bar door'),
(2300025, 10, 3, 10, 8895, 0, 0, 0, 0, 0, 0, 16, 196608, 2300053, -1, 7, 872.7059, -232.5491, -43.7525, 2, 230110, 'Phalanx - the patrol: an Anvilrage Officer behind the bar door'),
(2300025, 10, 4, 10, 8895, 0, 0, 0, 0, 0, 0, 16, 196608, 2300053, -1, 7, 872.7059, -232.5491, -43.7525, 2, 230110, 'Phalanx - the patrol: an Anvilrage Officer behind the bar door'),
(2300025, 15, 5, 0, 1, 0, 0, 0, 8895, 40, 8, 18, 230157, 0, 0, 0, 0, 0, 0, 0, 230196, 'Anvilrage Officer - "HALT! There were...reports...of a...disturbance."'),
(2300025, 15, 6, 37, 31, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230196, 'Phalanx - the patrol yelled once (31)'),
(2300025, 18, 7, 0, 1, 0, 0, 0, 8895, 40, 8, 18, 230158, 0, 0, 0, 0, 0, 0, 0, 230197, 'Anvilrage Officer - "We...are...investigating."'),
(2300025, 18, 8, 37, 31, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230197, 'Phalanx - the patrol done (31)'),
(2300054, 0, 0, 100, 345600, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anvilrage Reservist - four days to respawn'),
(2300055, 0, 0, 37, 53, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230206, 'Princess swap - a player without the quest (53)'),
(2300056, 1, 0, 27, 10076, 0, 0, 0, 47217, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230208, 'Princess Moira Bronzebeard - the High Priestess of Thaurissan, if nobody lacks the quest'),
(2300057, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Golem Lord Argelmach - a protector at his attacker'),
(2300058, 0, 0, 32, 10230216, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patrons - over once the bar has turned hostile (47)'),
(2300058, 0, 1, 37, 47, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Bar patrons - hostile, once (47)'),
(2300058, 0, 2, 68, 2300051, 2, 9545, 150, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patrons - the Grim Patrons hostile'),
(2300058, 0, 3, 68, 2300051, 2, 9547, 150, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patrons - the Guzzling Patrons hostile'),
(2300058, 0, 4, 68, 2300051, 2, 9554, 150, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patrons - the Hammered Patrons hostile'),
(2300058, 0, 5, 39, 2300052, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patrons - Rocknot and Nagmara gone'),
(2300059, 0, 0, 22, 54, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patron - Dark Iron till the respawn (Plugger done)'),
(2300059, 0, 1, 28, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patron - stands (Plugger done)'),
(2300059, 0, 2, 37, 47, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patron - the bar hostile (47)'),
(2300060, 0, 0, 1, 5, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patron - exclaims'),
(2300061, 0, 0, 1, 4, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patron - cheers'),
(2300062, 0, 0, 1, 11, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bar patron - laughs'),
(2300063, 0, 0, 32, 230220, 0, 1, 0, 47613, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Emperor Dagran Thaurissan - over unless alive and quiet (54)'),
(2300063, 0, 1, 0, 1, 0, 0, 0, 47613, 0, 9, 18, 230160, 230161, 230162, 230163, 0, 0, 0, 0, 0, 'Emperor Dagran Thaurissan - a senator fallen'),
(2300063, 0, 2, 37, 54, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Emperor Dagran Thaurissan - yelled: quiet for 45 s (54)'),
(2300063, 45, 3, 37, 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Emperor Dagran Thaurissan - may yell again (54)'),
(2300064, 0, 0, 22, 15, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230224, 'Arena crowd - neutral till the respawn'),
(2300065, 0, 0, 68, 2300064, 2, 8916, 120, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arena crowd - the 8916 in the ring neutral'),
(2300065, 0, 1, 68, 2300064, 2, 8896, 120, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arena crowd - the 8896 in the ring neutral'),
(2300065, 0, 2, 68, 2300064, 2, 8902, 120, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arena crowd - the 8902 in the ring neutral'),
(2300065, 0, 3, 68, 2300064, 2, 8904, 120, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arena crowd - the 8904 in the ring neutral'),
(2300065, 0, 4, 68, 2300064, 2, 8893, 120, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arena crowd - the 8893 in the ring neutral'),
(2300065, 0, 5, 68, 2300064, 2, 8894, 120, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arena crowd - the 8894 in the ring neutral'),
(2300065, 0, 6, 68, 2300064, 2, 8895, 120, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arena crowd - the 8895 in the ring neutral'),
(2300065, 1, 7, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - gone'),
(2300066, 0, 0, 20, 14, 0, 0, 0, 9156, 200, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Burning Spirit - follows Flamelash'),
(2300067, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Burning Spirit - gone'),
(2300068, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 999, 'Burning Spirit - gone, out of combat'),
(2300069, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 596.285156, -188.698944, -54.132176, 0, 0, 'Ring summon - home in the ring'),
(2300069, 0, 1, 3, 0, 0, 0, 2, 0, 0, 0, 16, 1, 0, 0, 0, 596.285156, -188.698944, -54.132176, 0, 0, 'Ring summon - to the middle of the ring'),
(2300069, 0, 2, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring summon - into the fight'),
(2300070, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 596.285156, -188.698944, -54.132176, 0, 0, 'Ring summon - home in the ring'),
(2300070, 0, 1, 3, 0, 0, 0, 2, 0, 0, 0, 16, 1, 0, 0, 0, 596.285156, -188.698944, -54.132176, 0, 0, 'Ring summon - to the middle of the ring'),
(2300070, 0, 2, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring summon - into the fight'),
(2300071, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 596.285156, -188.698944, -54.132176, 0, 0, 'Ring summon - home in the ring'),
(2300071, 0, 1, 3, 0, 0, 0, 2, 0, 0, 0, 16, 1, 0, 0, 0, 644.3, -175.989, -53.739, 0, 0, 'Ring summon - to Theldren''s spawn point'),
(2300071, 0, 2, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring summon - into the fight'),
(2300072, 0, 0, 10, 8925, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Dredge Worm - a wave mob'),
(2300072, 3, 1, 10, 8925, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Dredge Worm - a wave mob'),
(2300072, 3, 2, 10, 8925, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Dredge Worm - a wave mob'),
(2300072, 7, 3, 10, 8925, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Dredge Worm - a wave mob'),
(2300073, 0, 0, 10, 8926, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Deep Stinger - a wave mob'),
(2300073, 3, 1, 10, 8926, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Deep Stinger - a wave mob'),
(2300073, 3, 2, 10, 8926, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Deep Stinger - a wave mob'),
(2300073, 7, 3, 10, 8926, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Deep Stinger - a wave mob'),
(2300074, 0, 0, 10, 8927, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Dark Screecher - a wave mob'),
(2300074, 3, 1, 10, 8927, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Dark Screecher - a wave mob'),
(2300074, 3, 2, 10, 8927, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Dark Screecher - a wave mob'),
(2300074, 7, 3, 10, 8927, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Dark Screecher - a wave mob'),
(2300075, 0, 0, 10, 8928, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Burrowing Thundersnout - a wave mob'),
(2300075, 3, 1, 10, 8928, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Burrowing Thundersnout - a wave mob'),
(2300075, 3, 2, 10, 8928, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Burrowing Thundersnout - a wave mob'),
(2300075, 7, 3, 10, 8928, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Burrowing Thundersnout - a wave mob'),
(2300076, 0, 0, 10, 8933, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Cave Creeper - a wave mob'),
(2300076, 3, 1, 10, 8933, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Cave Creeper - a wave mob'),
(2300076, 3, 2, 10, 8933, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Cave Creeper - a wave mob'),
(2300076, 7, 3, 10, 8933, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Cave Creeper - a wave mob'),
(2300077, 0, 0, 10, 8932, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Borer Beetle - a wave mob'),
(2300077, 3, 1, 10, 8932, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Borer Beetle - a wave mob'),
(2300077, 3, 2, 10, 8932, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Borer Beetle - a wave mob'),
(2300077, 7, 3, 10, 8932, 0, 0, 0, 0, 0, 0, 16, 1, 2300069, -1, 7, 608.96, -235.322, -53.907, 1.857, 0, 'Borer Beetle - a wave mob'),
(2300079, 0, 0, 39, 2300072, 2300073, 2300074, 0, 0, 0, 0, 16, 33, 34, 33, 0, 0, 0, 0, 0, 0, 'Grimstone - this half of the waves: one of six ring mobs'),
(2300080, 0, 0, 39, 2300075, 2300076, 2300077, 0, 0, 0, 0, 16, 33, 34, 33, 0, 0, 0, 0, 0, 0, 'Grimstone - this half of the waves: one of six ring mobs'),
(2300078, 0, 0, 39, 2300079, 2300080, 0, 0, 0, 0, 0, 16, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - this half of the waves: one of six ring mobs'),
(2300081, 0, 0, 10, 9027, 0, 0, 0, 0, 0, 0, 16, 1, 2300070, -1, 7, 644.3, -175.989, -53.739, 3.418, 0, 'Gorosh the Dervish - the ring boss'),
(2300082, 0, 0, 10, 9028, 0, 0, 0, 0, 0, 0, 16, 1, 2300070, -1, 7, 644.3, -175.989, -53.739, 3.418, 0, 'Grizzle - the ring boss'),
(2300083, 0, 0, 10, 9029, 0, 0, 0, 0, 0, 0, 16, 1, 2300070, -1, 7, 644.3, -175.989, -53.739, 3.418, 0, 'Eviscerator - the ring boss'),
(2300084, 0, 0, 10, 9030, 0, 0, 0, 0, 0, 0, 16, 1, 2300070, -1, 7, 644.3, -175.989, -53.739, 3.418, 0, 'Ok''thor the Breaker - the ring boss'),
(2300085, 0, 0, 10, 9031, 0, 0, 0, 0, 0, 0, 16, 1, 2300070, -1, 7, 644.3, -175.989, -53.739, 3.418, 0, 'Anub''shiah - the ring boss'),
(2300086, 0, 0, 10, 9032, 0, 0, 0, 0, 0, 0, 16, 1, 2300070, -1, 7, 644.3, -175.989, -53.739, 3.418, 0, 'Hedrum the Creeper - the ring boss'),
(2300088, 0, 0, 39, 2300081, 2300082, 2300083, 0, 0, 0, 0, 16, 33, 34, 33, 0, 0, 0, 0, 0, 0, 'Grimstone - the ring boss: one of six'),
(2300089, 0, 0, 39, 2300084, 2300085, 2300086, 0, 0, 0, 0, 16, 33, 34, 33, 0, 0, 0, 0, 0, 0, 'Grimstone - the ring boss: one of six'),
(2300087, 0, 0, 39, 2300088, 2300089, 0, 0, 0, 0, 0, 16, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the ring boss: one of six'),
(2300090, 0, 0, 10, 16053, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 647.3, -176.989, -54.739, 3.418, 0, 'Korv - the healer'),
(2300091, 0, 0, 10, 16055, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 647.3, -176.989, -54.739, 3.418, 0, 'Va''jashni - the healer'),
(2300092, 0, 0, 39, 2300090, 2300091, 0, 0, 0, 0, 0, 16, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - Theldren''s healer: one of two'),
(2300093, 0, 0, 10, 16049, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Lefty - a fighter'),
(2300093, 0, 1, 10, 16050, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Rotfang - a fighter'),
(2300093, 0, 2, 10, 16051, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Snokh Blackspine - a fighter'),
(2300094, 0, 0, 10, 16049, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Lefty - a fighter'),
(2300094, 0, 1, 10, 16050, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Rotfang - a fighter'),
(2300094, 0, 2, 10, 16052, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Malgen Longspear - a fighter'),
(2300095, 0, 0, 10, 16049, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Lefty - a fighter'),
(2300095, 0, 1, 10, 16050, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Rotfang - a fighter'),
(2300095, 0, 2, 10, 16054, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Rezznik - a fighter'),
(2300096, 0, 0, 10, 16049, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Lefty - a fighter'),
(2300096, 0, 1, 10, 16050, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Rotfang - a fighter'),
(2300096, 0, 2, 10, 16058, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Volida - a fighter'),
(2300097, 0, 0, 10, 16049, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Lefty - a fighter'),
(2300097, 0, 1, 10, 16051, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Snokh Blackspine - a fighter'),
(2300097, 0, 2, 10, 16052, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Malgen Longspear - a fighter'),
(2300098, 0, 0, 10, 16049, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Lefty - a fighter'),
(2300098, 0, 1, 10, 16051, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Snokh Blackspine - a fighter'),
(2300098, 0, 2, 10, 16054, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Rezznik - a fighter'),
(2300099, 0, 0, 10, 16049, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Lefty - a fighter'),
(2300099, 0, 1, 10, 16051, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Snokh Blackspine - a fighter'),
(2300099, 0, 2, 10, 16058, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Volida - a fighter'),
(2300100, 0, 0, 10, 16049, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Lefty - a fighter'),
(2300100, 0, 1, 10, 16052, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Malgen Longspear - a fighter'),
(2300100, 0, 2, 10, 16054, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Rezznik - a fighter'),
(2300101, 0, 0, 10, 16049, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Lefty - a fighter'),
(2300101, 0, 1, 10, 16052, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Malgen Longspear - a fighter'),
(2300101, 0, 2, 10, 16058, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Volida - a fighter'),
(2300102, 0, 0, 10, 16049, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Lefty - a fighter'),
(2300102, 0, 1, 10, 16054, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Rezznik - a fighter'),
(2300102, 0, 2, 10, 16058, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Volida - a fighter'),
(2300103, 0, 0, 10, 16050, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Rotfang - a fighter'),
(2300103, 0, 1, 10, 16051, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Snokh Blackspine - a fighter'),
(2300103, 0, 2, 10, 16052, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Malgen Longspear - a fighter'),
(2300104, 0, 0, 10, 16050, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Rotfang - a fighter'),
(2300104, 0, 1, 10, 16051, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Snokh Blackspine - a fighter'),
(2300104, 0, 2, 10, 16054, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Rezznik - a fighter'),
(2300105, 0, 0, 10, 16050, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Rotfang - a fighter'),
(2300105, 0, 1, 10, 16051, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Snokh Blackspine - a fighter'),
(2300105, 0, 2, 10, 16058, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Volida - a fighter'),
(2300106, 0, 0, 10, 16050, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Rotfang - a fighter'),
(2300106, 0, 1, 10, 16052, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Malgen Longspear - a fighter'),
(2300106, 0, 2, 10, 16054, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Rezznik - a fighter'),
(2300107, 0, 0, 10, 16050, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Rotfang - a fighter'),
(2300107, 0, 1, 10, 16052, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Malgen Longspear - a fighter'),
(2300107, 0, 2, 10, 16058, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Volida - a fighter'),
(2300108, 0, 0, 10, 16050, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Rotfang - a fighter'),
(2300108, 0, 1, 10, 16054, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Rezznik - a fighter'),
(2300108, 0, 2, 10, 16058, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Volida - a fighter'),
(2300109, 0, 0, 10, 16051, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Snokh Blackspine - a fighter'),
(2300109, 0, 1, 10, 16052, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Malgen Longspear - a fighter'),
(2300109, 0, 2, 10, 16054, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Rezznik - a fighter'),
(2300110, 0, 0, 10, 16051, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Snokh Blackspine - a fighter'),
(2300110, 0, 1, 10, 16052, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Malgen Longspear - a fighter'),
(2300110, 0, 2, 10, 16058, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Volida - a fighter'),
(2300111, 0, 0, 10, 16051, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Snokh Blackspine - a fighter'),
(2300111, 0, 1, 10, 16054, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Rezznik - a fighter'),
(2300111, 0, 2, 10, 16058, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Volida - a fighter'),
(2300112, 0, 0, 10, 16052, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -178.989, -53.739, 3.418, 0, 'Malgen Longspear - a fighter'),
(2300112, 0, 1, 10, 16054, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -175.989, -53.739, 3.418, 0, 'Rezznik - a fighter'),
(2300112, 0, 2, 10, 16058, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 645.8, -172.989, -53.739, 3.418, 0, 'Volida - a fighter'),
(2300115, 0, 0, 39, 2300096, 2300097, 0, 0, 0, 0, 0, 16, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - Theldren''s fighters: three of six'),
(2300114, 0, 0, 39, 2300093, 2300094, 2300095, 2300115, 0, 0, 0, 16, 20, 20, 20, 40, 0, 0, 0, 0, 0, 'Grimstone - Theldren''s fighters: three of six'),
(2300117, 0, 0, 39, 2300101, 2300102, 0, 0, 0, 0, 0, 16, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - Theldren''s fighters: three of six'),
(2300116, 0, 0, 39, 2300098, 2300099, 2300100, 2300117, 0, 0, 0, 16, 20, 20, 20, 40, 0, 0, 0, 0, 0, 'Grimstone - Theldren''s fighters: three of six'),
(2300119, 0, 0, 39, 2300106, 2300107, 0, 0, 0, 0, 0, 16, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - Theldren''s fighters: three of six'),
(2300118, 0, 0, 39, 2300103, 2300104, 2300105, 2300119, 0, 0, 0, 16, 20, 20, 20, 40, 0, 0, 0, 0, 0, 'Grimstone - Theldren''s fighters: three of six'),
(2300121, 0, 0, 39, 2300111, 2300112, 0, 0, 0, 0, 0, 16, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - Theldren''s fighters: three of six'),
(2300120, 0, 0, 39, 2300108, 2300109, 2300110, 2300121, 0, 0, 0, 16, 20, 20, 20, 40, 0, 0, 0, 0, 0, 'Grimstone - Theldren''s fighters: three of six'),
(2300113, 0, 0, 39, 2300114, 2300116, 2300118, 2300120, 0, 0, 0, 16, 25, 25, 25, 25, 0, 0, 0, 0, 0, 'Grimstone - Theldren''s fighters: three of six'),
(2300122, 0, 0, 39, 2300092, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - Theldren''s healer'),
(2300122, 0, 1, 39, 2300113, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - Theldren''s three fighters'),
(2300122, 0, 2, 10, 16059, 0, 0, 0, 0, 0, 0, 16, 1, 2300071, -1, 7, 644.3, -175.989, -53.739, 3.418, 0, 'Theldren - Theldren himself'),
(2300125, 0, 0, 37, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - in progress (0)'),
(2300125, 0, 1, 37, 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - the dead back to 0 (49)'),
(2300125, 0, 2, 37, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - the fighters seen back to 0 (50)'),
(2300125, 0, 3, 37, 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - the boss up back to 0 (51)'),
(2300125, 0, 4, 37, 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - the wipe back to 0 (52)'),
(2300125, 0, 5, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - the fight on back to 0 (55)'),
(2300125, 0, 6, 10, 10096, 0, 1, 200, 0, 0, 0, 16, 4, 2300123, -1, 7, 625.559, -205.618, -52.735, 2.609, 0, 'Grimstone - in at the ring gate (one at a time)'),
(2300123, 0, 0, 4, 46, 2, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - spawning'),
(2300123, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 230164, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - "You have been sentenced to death for crimes against the Dark Iron nation!"'),
(2300123, 1, 2, 80, 1, 0, 0, 0, 15309, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the jail entrance shut'),
(2300123, 1, 3, 60, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - walks his path'),
(2300124, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Ring boss - at the player back in the ring'),
(2300126, 0, 0, 80, 1, 0, 0, 0, 15309, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - a player back: the jail entrance shut'),
(2300126, 0, 1, 37, 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - a player back: no longer wiped (52)'),
(2300126, 0, 2, 37, 55, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - a player back: the fight on again (55)'),
(2300126, 0, 3, 68, 2300124, 2, 9027, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Gorosh the Dervish - at the player back in the ring'),
(2300126, 0, 4, 68, 2300124, 2, 9028, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Grizzle - at the player back in the ring'),
(2300126, 0, 5, 68, 2300124, 2, 9029, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Eviscerator - at the player back in the ring'),
(2300126, 0, 6, 68, 2300124, 2, 9030, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Ok''thor the Breaker - at the player back in the ring'),
(2300126, 0, 7, 68, 2300124, 2, 9031, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Anub''shiah - at the player back in the ring'),
(2300126, 0, 8, 68, 2300124, 2, 9032, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Hedrum the Creeper - at the player back in the ring'),
(2300126, 0, 9, 68, 2300124, 2, 16059, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Theldren - at the player back in the ring'),
(2300127, 7, 0, 80, 0, 0, 0, 0, 18280, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the first arena gate open'),
(2300127, 10, 1, 103, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - unseen'),
(2300127, 10, 2, 39, 2300078, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the first half of the waves'),
(2300127, 29, 3, 39, 2300078, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the second half of the waves'),
(2300127, 32, 4, 103, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - seen'),
(2300127, 32, 5, 0, 0, 0, 0, 0, 0, 0, 0, 16, 230165, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - "Haha! I bet you thought you were done!"'),
(2300127, 36, 6, 0, 0, 0, 0, 0, 0, 0, 0, 16, 230166, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - "But your real punishment lies ahead."'),
(2300127, 36, 7, 103, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - unseen'),
(2300127, 36, 8, 37, 55, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - the eighth mob: the wipe check armed (55)'),
(2300128, 10, 0, 103, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - seen'),
(2300128, 10, 1, 80, 1, 0, 0, 0, 18280, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the first arena gate shut'),
(2300128, 10, 2, 60, 2, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - walks on to node 3'),
(2300129, 5, 0, 80, 0, 0, 0, 0, 15332, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the second arena gate open'),
(2300129, 10, 1, 103, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - unseen'),
(2300129, 10, 2, 37, 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - the dead counted from the boss on (49)'),
(2300129, 10, 3, 37, 51, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - the boss summoned (51)'),
(2300129, 10, 4, 37, 55, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - the boss: the wipe check armed (55)'),
(2300129, 10, 5, 39, 2300087, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230227, 'Grimstone - the boss'),
(2300129, 10, 6, 39, 2300122, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230225, 'Grimstone - Theldren''s group'),
(2300130, 5, 0, 80, 1, 0, 0, 0, 15332, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the second arena gate shut'),
(2300130, 5, 1, 80, 0, 0, 0, 0, 15295, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the third arena gate open'),
(2300130, 5, 2, 80, 0, 0, 0, 0, 15309, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - the jail entrance open'),
(2300130, 5, 3, 60, 2, 5, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grimstone - walks on to node 5'),
(2300131, 0, 0, 37, 50, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 509001, 'Ring of Law - a player in combat near Grimstone (50)'),
(2300132, 0, 0, 37, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - nobody seen yet (50)'),
(2300132, 0, 1, 68, 2300131, 3, 0, 80, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ring of Law - the players within 80 yd in combat'),
(2300132, 1, 2, 80, 1, 0, 0, 0, 18280, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230235, 'Ring of Law - wiped: the first arena gate shut'),
(2300132, 1, 3, 80, 1, 0, 0, 0, 15332, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230235, 'Ring of Law - wiped: the second arena gate shut'),
(2300132, 1, 4, 80, 0, 0, 0, 0, 15309, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230235, 'Ring of Law - wiped: the jail entrance open'),
(2300132, 1, 5, 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230237, 'Ring of Law - wiped before the boss: starts over (0)'),
(2300132, 1, 6, 37, 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230237, 'Ring of Law - wiped before the boss: the dead forgotten (49)'),
(2300132, 1, 7, 37, 52, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230235, 'Ring of Law - wiped (52)'),
(2300132, 1, 8, 37, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230235, 'Ring of Law - wiped: no more checks till a player is back (55)'),
(2300132, 1, 9, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10230238, 'Grimstone - gone: the event starts over'),
(2300133, 0, 0, 37, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Theldren - invoked: in progress (30)'),
(2300133, 0, 1, 37, 48, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Theldren - invoked once (48)');

DELETE FROM `gameobject_scripts` WHERE `id` IN (15229, 15304, 15306, 15329, 15330, 15331, 15363, 15364, 15365, 15536, 15544, 15605, 15607, 15628, 17904, 35801, 35864, 39924, 43097, 43098, 43099, 43109, 43110, 43111, 43112, 43113, 43114, 43115, 43130);
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(43097, 0, 0, 39, 2300010, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230041, 'Thunderbrew Lager Keg - used'),
(43098, 0, 0, 39, 2300010, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230041, 'Thunderbrew Lager Keg - used'),
(43099, 0, 0, 39, 2300010, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230041, 'Thunderbrew Lager Keg - used'),
(17904, 0, 0, 39, 2300013, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230051, 'Relic Coffer Door - used'),
(15329, 0, 0, 39, 2300013, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230051, 'Relic Coffer Door - used'),
(15330, 0, 0, 39, 2300013, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230051, 'Relic Coffer Door - used'),
(15331, 0, 0, 39, 2300013, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230051, 'Relic Coffer Door - used'),
(35864, 0, 0, 39, 2300013, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230051, 'Relic Coffer Door - used'),
(39924, 0, 0, 39, 2300013, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230051, 'Relic Coffer Door - used'),
(15363, 0, 0, 39, 2300013, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230051, 'Relic Coffer Door - used'),
(15364, 0, 0, 39, 2300013, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230051, 'Relic Coffer Door - used'),
(15365, 0, 0, 39, 2300013, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230051, 'Relic Coffer Door - used'),
(35801, 0, 0, 39, 2300013, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230051, 'Relic Coffer Door - used'),
(15536, 0, 0, 39, 2300013, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230051, 'Relic Coffer Door - used'),
(15306, 0, 0, 39, 2300013, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10230051, 'Relic Coffer Door - used'),
(15229, 0, 4, 37, 4, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230060, 'Shadowforge Brazier - the second: the Lyceum done (4)'),
(15229, 0, 5, 37, 4, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10230062, 'Shadowforge Brazier - the first: the Lyceum in progress (4)'),
(15544, 0, 4, 37, 4, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230060, 'Shadowforge Brazier - the second: the Lyceum done (4)'),
(15544, 0, 5, 37, 4, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10230062, 'Shadowforge Brazier - the first: the Lyceum in progress (4)'),
(43130, 0, 0, 39, 2300020, 2300021, 0, 0, 0, 0, 0, 16, 50, 50, 0, 0, 0, 0, 0, 0, 10230070, 'Dark Keeper Portrait - one of the six keepers'),
(43109, 0, 0, 39, 2300028, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230114, 'Dark Iron Ale Mug / Grim Guzzler Boar - taken'),
(43110, 0, 0, 39, 2300028, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230114, 'Dark Iron Ale Mug / Grim Guzzler Boar - taken'),
(43111, 0, 0, 39, 2300028, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230114, 'Dark Iron Ale Mug / Grim Guzzler Boar - taken'),
(43112, 0, 0, 39, 2300028, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230114, 'Dark Iron Ale Mug / Grim Guzzler Boar - taken'),
(43113, 0, 0, 39, 2300028, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230114, 'Dark Iron Ale Mug / Grim Guzzler Boar - taken'),
(43114, 0, 0, 39, 2300028, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230114, 'Dark Iron Ale Mug / Grim Guzzler Boar - taken'),
(43115, 0, 0, 39, 2300028, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230114, 'Dark Iron Ale Mug / Grim Guzzler Boar - taken'),
(15605, 0, 0, 39, 2300048, 0, 0, 0, 47622, 0, 9, 18, 100, 0, 0, 0, 0, 0, 0, 0, 230141, 'Cell door (Dughal''s) - opened: Windsor, waiting at it, says so'),
(15304, 0, 0, 39, 2300045, 0, 0, 0, 9682, 100, 8, 18, 100, 0, 0, 0, 0, 0, 0, 0, 230121, 'Cell door (Jaz) - opened: Reginald, waiting at it, sets the guards on him'),
(15607, 0, 0, 39, 2300046, 0, 0, 0, 9682, 100, 8, 18, 100, 0, 0, 0, 0, 0, 0, 0, 230121, 'Cell door (Shill Dinger) - opened: Reginald, waiting at it, sets the guards on him'),
(15628, 0, 0, 39, 2300050, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Cell door (Crest Killer) - opened: Crest speaks'),
(15628, 0, 0, 39, 2300047, 0, 0, 0, 9682, 100, 8, 18, 100, 0, 0, 0, 0, 0, 0, 0, 230121, 'Cell door (Crest Killer) - opened: Reginald, waiting at it, sets the guards on him'),
(15229, 0, 0, 80, 0, 0, 0, 0, 15540, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230060, 'Shadowforge Brazier - the Lyceum done (4): the north golem door open'),
(15229, 0, 1, 80, 0, 0, 0, 0, 15651, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230060, 'Shadowforge Brazier - the Lyceum done (4): the south golem door open'),
(15229, 0, 2, 0, 6, 0, 0, 0, 47477, 0, 9, 18, 230159, 0, 0, 0, 0, 0, 0, 0, 230060, 'Magmus - "Emperor Thaurissan does not wish to be disturbed! Turn back now or face your doom, weak mortals!"'),
(15229, 0, 3, 68, 2300054, 2, 8901, 400, 47477, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230060, 'Magmus - the Anvilrage Reservists within 400 yd: four days'),
(15544, 0, 0, 80, 0, 0, 0, 0, 15540, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230060, 'Shadowforge Brazier - the Lyceum done (4): the north golem door open'),
(15544, 0, 1, 80, 0, 0, 0, 0, 15651, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230060, 'Shadowforge Brazier - the Lyceum done (4): the south golem door open'),
(15544, 0, 2, 0, 6, 0, 0, 0, 47477, 0, 9, 18, 230159, 0, 0, 0, 0, 0, 0, 0, 230060, 'Magmus - "Emperor Thaurissan does not wish to be disturbed! Turn back now or face your doom, weak mortals!"'),
(15544, 0, 3, 68, 2300054, 2, 8901, 400, 47477, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 230060, 'Magmus - the Anvilrage Reservists within 400 yd: four days');

DELETE FROM `gossip_scripts` WHERE `id` IN (902109, 902201, 903702, 903704, 903901, 950001, 967901);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(903901, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4894, 0, 0, 0, 0, 0, 0, 0, 0, 'Doom''rel - "You have challenged the Seven, and now you will die!"'),
(903901, 0, 1, 37, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb of Seven - in progress (3): the instance opens the way'),
(903901, 0, 2, 39, 2300002, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb of Seven - the seven called 30 s apart'),
(903702, 0, 0, 15, 14894, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gloom''rel - Learn Smelt Dark Iron on the player'),
(903704, 0, 0, 9, 252540, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gloom''rel - the Spectral Chalice for 5 min'),
(902109, 0, 0, 7, 4001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230032, 'Kharan Mighthammer - The Princess''s Surprise explored (4001), if held'),
(902109, 0, 1, 7, 4342, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230033, 'Kharan Mighthammer - the quest 4342 explored, if held'),
(950001, 0, 0, 39, 2300036, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Mistress Nagmara - the Potion of Love'),
(902201, 0, 0, 4, 147, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dughal Stormwing - no gossip'),
(902201, 0, 1, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dughal Stormwing - runs'),
(902201, 0, 2, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dughal Stormwing - his path (the template of his entry, 2.5 s on)'),
(967901, 0, 0, 4, 147, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tobias Seecher - no gossip'),
(967901, 0, 1, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tobias Seecher - runs'),
(967901, 0, 2, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tobias Seecher - his path (the template of his entry, 2.5 s on)'),
(903901, 0, 3, 80, 1, 0, 0, 0, 15551, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Tomb of Seven - the way in shut: in progress (3)');

DELETE FROM `quest_start_scripts` WHERE `id` IN (4322);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4322, 0, 0, 32, 230123, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jail Break! - over if the C++ runs or the jail break has begun'),
(4322, 0, 1, 37, 38, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jail Break! - in progress (38)'),
(4322, 0, 2, 22, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - friendly'),
(4322, 0, 3, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - no questgiver flag'),
(4322, 0, 4, 61, 230038, 14400, 0, 0, 0, 0, 0, 0, 0, 2300042, 230131, 2300039, 0, 0, 0, 0, 0, 'Jail Break! - Windsor''s leg: 4 h, it ends in Reginald, or fails with its group'),
(4322, 0, 5, 90, 2300040, 0, 0, 0, 0, 0, 0, 1, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Jail Break! - the starter and the group joined to the leg'),
(4322, 0, 6, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marshal Windsor - walks (the template of his entry, from the start, 2.5 s on)');

DELETE FROM `quest_end_scripts` WHERE `id` IN (4201, 4295);
INSERT INTO `quest_end_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4295, 0, 0, 32, 230093, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rocknot''s Ale - over once he is at the barrels or done (2)'),
(4295, 0, 1, 37, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rocknot''s Ale - Rocknot in progress (2)'),
(4295, 0, 2, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - faces the player'),
(4295, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230117, 0, 0, 0, 0, 0, 0, 0, 0, 'Private Rocknot - "Ah, hits the spot!"'),
(4295, 0, 4, 37, 44, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rocknot''s Ale - one more ale (44)'),
(4295, 2, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230118, 0, 0, 0, 0, 0, 0, 0, 230091, 'Private Rocknot - "I want more ale! Give me more ale!"'),
(4295, 2, 6, 3, 0, 0, 3, 2, 0, 0, 0, 0, 100, 0, 0, 0, 885.185, -194.007, -43.4584, 0, 230091, 'Private Rocknot - to waypoint 0 (point 100)'),
(4295, 2, 7, 1, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230092, 'Private Rocknot - cheers'),
(4201, 0, 0, 39, 2300036, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'The Love Potion - the Potion of Love');

DELETE FROM `gossip_menu` WHERE `entry` = 903900 AND `text_id` = 2601;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(903900, 2601, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 903900 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(903900, 0, 0, 'Your bondage is at an end, Doom''rel. I challenge you!', 0, 1, 1, -1, 0, 903901, 0, 0, NULL, 0, 3600104);

DELETE FROM `gossip_menu` WHERE `entry` = 903700 AND `text_id` = 2598;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(903700, 2598, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 903700 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(903700, 0, 0, 'Teach me the art of smelting dark iron', 0, 1, 1, 903701, 0, 0, 0, 0, NULL, 0, 10230024);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 903700 AND `id` = 1;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(903700, 1, 0, 'I want to pay tribute', 0, 1, 1, 903703, 0, 0, 0, 0, NULL, 0, 10230025);

DELETE FROM `gossip_menu` WHERE `entry` = 903701 AND `text_id` = 2606;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(903701, 2606, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 903701 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(903701, 0, 0, 'Continue...', 0, 1, 1, -1, 0, 903702, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 903703 AND `text_id` = 2604;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(903703, 2604, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 903703 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(903703, 0, 0, '[PH] Continue...', 0, 1, 1, -1, 0, 903704, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 902100 AND `text_id` = 2473;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(902100, 2473, 0, 2);

DELETE FROM `gossip_menu` WHERE `entry` = 902100 AND `text_id` = 2474;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(902100, 2474, 0, 3);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 902100 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(902100, 0, 0, 'I need to know where the princess are, Kharan!', 0, 1, 1, 902101, 0, 0, 0, 0, NULL, 0, 230032);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 902100 AND `id` = 1;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(902100, 1, 0, 'All is not lost, Kharan!', 0, 1, 1, 902103, 0, 0, 0, 0, NULL, 0, 230033);

DELETE FROM `gossip_menu` WHERE `entry` = 902101 AND `text_id` = 2475;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(902101, 2475, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 902101 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(902101, 0, 0, 'Gor''shak is my friend, you can trust me.', 0, 1, 1, 902102, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 902102 AND `text_id` = 2476;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(902102, 2476, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 902102 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(902102, 0, 0, 'Not enough, you need to tell me more.', 0, 1, 1, 902103, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 902103 AND `text_id` = 2477;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(902103, 2477, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 902103 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(902103, 0, 0, 'So what happened?', 0, 1, 1, 902104, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 902104 AND `text_id` = 2478;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(902104, 2478, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 902104 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(902104, 0, 0, 'Continue...', 0, 1, 1, 902105, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 902105 AND `text_id` = 2479;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(902105, 2479, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 902105 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(902105, 0, 0, 'So you suspect that someone on the inside was involved? That they were tipped off?', 0, 1, 1, 902106, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 902106 AND `text_id` = 2480;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(902106, 2480, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 902106 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(902106, 0, 0, 'Continue with your story please.', 0, 1, 1, 902107, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 902107 AND `text_id` = 2481;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(902107, 2481, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 902107 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(902107, 0, 0, 'Indeed.', 0, 1, 1, 902108, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 902108 AND `text_id` = 2482;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(902108, 2482, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 902108 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(902108, 0, 0, 'The door is open, Kharan. You are a free man.', 0, 1, 1, -1, 0, 902109, 0, 0, NULL, 0, 0);

DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` = 1786 AND `script_id` = 2300024;
INSERT INTO `areatrigger_generic_script`
(`trigger_id`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(1786, 2300024, 230080, 3, 'Shadowforge bridge: two Anvilrage Guardsmen at the first player across, alive and no game master');

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 1;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 1, 316.336, -225.528, -77.7258, 100, 7000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 2;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 2, 316.336, -225.528, -77.7258, 100, 2000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 3;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 3, 322.96, -207.13, -77.87, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 4;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 4, 281.05, -172.16, -75.12, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 5;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 5, 272.19, -139.14, -70.61, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 6;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 6, 283.62, -116.09, -70.21, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 7;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 7, 296.18, -94.3, -74.08, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 8;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 8, 294.57, -93.11, -74.08, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 9;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 9, 314.31, -74.31, -76.09, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 10;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 10, 360.22, -62.93, -66.77, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 11;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 11, 383.38, -69.4, -63.25, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 12;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 12, 389.99, -67.86, -62.57, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 13;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 13, 400.98, -72.01, -62.31, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 14;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 14, 404.22, -62.3, -63.5, 100, 2300, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 15;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 15, 404.22, -62.3, -63.5, 100, 1500, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 16;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 16, 407.65, -51.86, -63.96, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 17;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 17, 403.61, -51.71, -63.92, 100, 1000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 18;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 18, 403.61, -51.71, -63.92, 100, 2000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 19;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 19, 403.61, -51.71, -63.92, 100, 1000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9023 AND `point` = 20;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9023, 20, 403.61, -51.71, -63.92, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 1;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 1, 403.61, -52.71, -63.92, 100, 4000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 2;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 2, 403.61, -52.71, -63.92, 100, 4000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 3;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 3, 406.33, -54.87, -63.95, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 4;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 4, 403.86, -73.88, -62.02, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 5;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 5, 557.03, -119.71, -61.83, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 6;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 6, 573.4, -124.39, -65.07, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 7;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 7, 593.91, -130.29, -69.25, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 8;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 8, 593.21, -132.16, -69.25, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 9;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 9, 593.21, -132.16, -69.25, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 10;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 10, 622.81, -135.55, -71.92, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 11;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 11, 634.68, -151.29, -70.32, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 12;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 12, 635.06, -153.25, -70.32, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 13;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 13, 635.06, -153.25, -70.32, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 14;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 14, 635.06, -153.25, -70.32, 100, 1500, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 15;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 15, 655.25, -172.39, -73.72, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 16;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 16, 654.79, -226.3, -83.06, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 17;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 17, 622.85, -268.85, -83.96, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 18;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 18, 579.45, -275.56, -80.44, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 19;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 19, 561.19, -266.85, -75.59, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 20;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 20, 547.91, -253.92, -70.34, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 21;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 21, 549.2, -252.4, -70.34, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 22;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 22, 549.2, -252.4, -70.34, 100, 4000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 23;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 23, 555.33, -269.16, -74.4, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 24;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 24, 554.31, -270.88, -74.4, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 25;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 25, 554.31, -270.88, -74.4, 100, 4000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 26;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 26, 536.1, -249.6, -67.47, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 27;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 27, 520.94, -216.65, -59.28, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 28;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 28, 505.99, -148.74, -62.17, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 29;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 29, 484.21, -56.24, -62.43, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 30;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 30, 470.39, -6.01, -70.1, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 31;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 31, 451.27, 30.85, -70.07, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 32;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 32, 452.45, 29.85, -70.37, 100, 1500, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 33;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 33, 452.45, 29.85, -70.37, 100, 7000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 34;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 34, 452.45, 29.85, -70.37, 100, 10000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9682 AND `point` = 35;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9682, 35, 451.27, 31.85, -70.07, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9022 AND `point` = 1;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9022, 1, 280.42, -82.86, -77.12, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9022 AND `point` = 2;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9022, 2, 287.64, -87.01, -76.79, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9022 AND `point` = 3;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9022, 3, 354.63, -64.95, -67.53, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9679 AND `point` = 1;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9679, 1, 549.21, -281.07, -75.27, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9679 AND `point` = 2;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9679, 2, 554.39, -267.39, -73.68, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9679 AND `point` = 3;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9679, 3, 533.59, -249.38, -67.04, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9679 AND `point` = 4;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9679, 4, 519.44, -217.02, -59.34, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 9679 AND `point` = 5;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9679, 5, 506.55, -153.49, -62.34, 100, 0, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 902200 AND `text_id` = 2846;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(902200, 2846, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 902200 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(902200, 0, 0, 'You''re free, Dughal! Get out of here!', 0, 1, 1, -1, 0, 902201, 0, 0, NULL, 0, 230144);

DELETE FROM `gossip_menu` WHERE `entry` = 967900 AND `text_id` = 2847;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(967900, 2847, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 967900 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(967900, 0, 0, 'Get out of here, Tobias, you''re free!', 0, 1, 1, -1, 0, 967901, 0, 0, NULL, 0, 230144);

DELETE FROM `instance_hook_script` WHERE `map` = 230 AND `event` = 0 AND `entry` = 9545 AND `script_id` = 2300059;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(230, 0, 9545, 2300059, 230217, 'Grim Patron - created with Plugger done: hostile, standing');

DELETE FROM `instance_hook_script` WHERE `map` = 230 AND `event` = 0 AND `entry` = 9547 AND `script_id` = 2300059;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(230, 0, 9547, 2300059, 230217, 'Guzzling Patron - created with Plugger done: hostile, standing');

DELETE FROM `instance_hook_script` WHERE `map` = 230 AND `event` = 0 AND `entry` = 9554 AND `script_id` = 2300059;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(230, 0, 9554, 2300059, 230217, 'Hammered Patron - created with Plugger done: hostile, standing');

DELETE FROM `instance_hook_script` WHERE `map` = 230 AND `event` = 1 AND `entry` = 8904 AND `script_id` = 2300063;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(230, 1, 8904, 2300063, 0, 'Shadowforge Senator - dead: the Emperor yells, once in 45 s');

DELETE FROM `instance_hook_script` WHERE `map` = 230 AND `event` = 0 AND `entry` = 8916 AND `script_id` = 2300064;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(230, 0, 8916, 2300064, 10070024, 'Arena crowd (8916) - created with the Ring done: neutral');

DELETE FROM `instance_hook_script` WHERE `map` = 230 AND `event` = 0 AND `entry` = 8896 AND `script_id` = 2300064;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(230, 0, 8896, 2300064, 10070024, 'Arena crowd (8896) - created with the Ring done: neutral');

DELETE FROM `instance_hook_script` WHERE `map` = 230 AND `event` = 0 AND `entry` = 8902 AND `script_id` = 2300064;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(230, 0, 8902, 2300064, 10070024, 'Arena crowd (8902) - created with the Ring done: neutral');

DELETE FROM `instance_hook_script` WHERE `map` = 230 AND `event` = 0 AND `entry` = 8904 AND `script_id` = 2300064;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(230, 0, 8904, 2300064, 10070024, 'Arena crowd (8904) - created with the Ring done: neutral');

DELETE FROM `instance_hook_script` WHERE `map` = 230 AND `event` = 0 AND `entry` = 8893 AND `script_id` = 2300064;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(230, 0, 8893, 2300064, 10070024, 'Arena crowd (8893) - created with the Ring done: neutral');

DELETE FROM `instance_hook_script` WHERE `map` = 230 AND `event` = 0 AND `entry` = 8894 AND `script_id` = 2300064;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(230, 0, 8894, 2300064, 10070024, 'Arena crowd (8894) - created with the Ring done: neutral');

DELETE FROM `instance_hook_script` WHERE `map` = 230 AND `event` = 0 AND `entry` = 8895 AND `script_id` = 2300064;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(230, 0, 8895, 2300064, 10070024, 'Arena crowd (8895) - created with the Ring done: neutral');

DELETE FROM `creature_movement_template` WHERE `entry` = 10096 AND `point` = 1;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(10096, 1, 604.803, -191.082, -54.0586, 100, 5000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 10096 AND `point` = 2;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(10096, 2, 604.073, -222.107, -52.7438, 100, 10000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 10096 AND `point` = 3;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(10096, 3, 621.4, -214.499, -52.8145, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 10096 AND `point` = 4;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(10096, 4, 601.301, -198.557, -53.9503, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 10096 AND `point` = 5;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(10096, 5, 631.818, -180.548, -52.6548, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 10096 AND `point` = 6;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(10096, 6, 627.39, -201.076, -52.6929, 100, 0, 0, 0);

DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` = 1526 AND `script_id` = 2300125;
INSERT INTO `areatrigger_generic_script`
(`trigger_id`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(1526, 2300125, 10230228, 1, 'Ring of Law: the first player in starts the event, Grimstone summoned at the gate');

DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` = 1526 AND `script_id` = 2300126;
INSERT INTO `areatrigger_generic_script`
(`trigger_id`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(1526, 2300126, 10230229, 1, 'Ring of Law: a player back after a wipe, the gate shut and the boss set on him');

DELETE FROM `instance_hook_script` WHERE `map` = 230 AND `event` = 2 AND `entry` = 27517 AND `script_id` = 2300133;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(230, 2, 27517, 2300133, 230242, 'Summon Thelrin DND: the challenge, once per instance (Q4)');

-- Steps added to scripts the migration does not own: each found by id, command, comments.
DELETE FROM `creature_ai_scripts` WHERE `id` = 903401 AND `command` = 80 AND `comments` = 'Tomb of Seven - the way in open again: Hate home, failed (3)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(903401, 0, 90, 80, 0, 0, 0, 0, 15551, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230201, 'Tomb of Seven - the way in open again: Hate home, failed (3)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 903508 AND `command` = 80 AND `comments` = 'Tomb of Seven - the way in open again: Anger home, failed (3)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(903508, 0, 90, 80, 0, 0, 0, 0, 15551, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230201, 'Tomb of Seven - the way in open again: Anger home, failed (3)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 903601 AND `command` = 80 AND `comments` = 'Tomb of Seven - the way in open again: Vile home, failed (3)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(903601, 0, 90, 80, 0, 0, 0, 0, 15551, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230201, 'Tomb of Seven - the way in open again: Vile home, failed (3)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 903705 AND `command` = 80 AND `comments` = 'Tomb of Seven - the way in open again: Gloom home, failed (3)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(903705, 0, 90, 80, 0, 0, 0, 0, 15551, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230201, 'Tomb of Seven - the way in open again: Gloom home, failed (3)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 903803 AND `command` = 80 AND `comments` = 'Tomb of Seven - the way in open again: Seeth home, failed (3)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(903803, 0, 90, 80, 0, 0, 0, 0, 15551, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230201, 'Tomb of Seven - the way in open again: Seeth home, failed (3)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 904008 AND `command` = 80 AND `comments` = 'Tomb of Seven - the way in open again: Dope home, failed (3)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(904008, 0, 90, 80, 0, 0, 0, 0, 15551, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230201, 'Tomb of Seven - the way in open again: Dope home, failed (3)');

DELETE FROM `gossip_scripts` WHERE `id` = 197000 AND `command` = 22 AND `comments` = 'Blackbreath Crony (46616) - hostile with Ribbly';
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(197000, 0, 10, 22, 14, 1, 0, 0, 46616, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Blackbreath Crony (46616) - hostile with Ribbly');

DELETE FROM `gossip_scripts` WHERE `id` = 197000 AND `command` = 22 AND `comments` = 'Blackbreath Crony (46617) - hostile with Ribbly';
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(197000, 0, 11, 22, 14, 1, 0, 0, 46617, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Blackbreath Crony (46617) - hostile with Ribbly');

DELETE FROM `gossip_scripts` WHERE `id` = 197000 AND `command` = 22 AND `comments` = 'Blackbreath Crony (46618) - hostile with Ribbly';
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(197000, 0, 12, 22, 14, 1, 0, 0, 46618, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Blackbreath Crony (46618) - hostile with Ribbly');

DELETE FROM `creature_ai_scripts` WHERE `id` = 954501 AND `command` = 39 AND `comments` = 'Grim Patron - dead: the bar hostile, once (rows map)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(954501, 0, 1, 39, 2300058, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Grim Patron - dead: the bar hostile, once (rows map)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 954701 AND `command` = 39 AND `comments` = 'Guzzling Patron - dead: the bar hostile, once (rows map)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(954701, 0, 1, 39, 2300058, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Guzzling Patron - dead: the bar hostile, once (rows map)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 955403 AND `command` = 39 AND `comments` = 'Hammered Patron - dead: the bar hostile, once (rows map)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(955403, 0, 1, 39, 2300058, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Hammered Patron - dead: the bar hostile, once (rows map)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915601 AND `command` = 13 AND `comments` = 'Ambassador Flamelash - aggro: rune 15547 lit';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915601, 0, 1, 13, 0, 0, 0, 0, 15547, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - aggro: rune 15547 lit');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915601 AND `command` = 13 AND `comments` = 'Ambassador Flamelash - aggro: rune 15550 lit';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915601, 0, 2, 13, 0, 0, 0, 0, 15550, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - aggro: rune 15550 lit');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915601 AND `command` = 13 AND `comments` = 'Ambassador Flamelash - aggro: rune 15552 lit';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915601, 0, 3, 13, 0, 0, 0, 0, 15552, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - aggro: rune 15552 lit');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915601 AND `command` = 13 AND `comments` = 'Ambassador Flamelash - aggro: rune 15577 lit';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915601, 0, 4, 13, 0, 0, 0, 0, 15577, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - aggro: rune 15577 lit');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915601 AND `command` = 13 AND `comments` = 'Ambassador Flamelash - aggro: rune 15629 lit';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915601, 0, 5, 13, 0, 0, 0, 0, 15629, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - aggro: rune 15629 lit');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915601 AND `command` = 13 AND `comments` = 'Ambassador Flamelash - aggro: rune 15642 lit';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915601, 0, 6, 13, 0, 0, 0, 0, 15642, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - aggro: rune 15642 lit');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915601 AND `command` = 13 AND `comments` = 'Ambassador Flamelash - aggro: rune 17124 lit';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915601, 0, 7, 13, 0, 0, 0, 0, 17124, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - aggro: rune 17124 lit');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915602 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - evade: rune 15547 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915602, 0, 1, 87, 0, 0, 0, 0, 15547, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - evade: rune 15547 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915602 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - evade: rune 15550 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915602, 0, 2, 87, 0, 0, 0, 0, 15550, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - evade: rune 15550 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915602 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - evade: rune 15552 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915602, 0, 3, 87, 0, 0, 0, 0, 15552, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - evade: rune 15552 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915602 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - evade: rune 15577 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915602, 0, 4, 87, 0, 0, 0, 0, 15577, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - evade: rune 15577 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915602 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - evade: rune 15629 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915602, 0, 5, 87, 0, 0, 0, 0, 15629, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - evade: rune 15629 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915602 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - evade: rune 15642 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915602, 0, 6, 87, 0, 0, 0, 0, 15642, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - evade: rune 15642 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915602 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - evade: rune 17124 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915602, 0, 7, 87, 0, 0, 0, 0, 17124, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - evade: rune 17124 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915602 AND `command` = 68 AND `comments` = 'Ambassador Flamelash - evade: the Burning Spirits within 200 yd gone';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915602, 0, 8, 68, 2300067, 2, 9178, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - evade: the Burning Spirits within 200 yd gone');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915603 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - death: rune 15547 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915603, 0, 1, 87, 0, 0, 0, 0, 15547, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - death: rune 15547 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915603 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - death: rune 15550 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915603, 0, 2, 87, 0, 0, 0, 0, 15550, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - death: rune 15550 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915603 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - death: rune 15552 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915603, 0, 3, 87, 0, 0, 0, 0, 15552, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - death: rune 15552 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915603 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - death: rune 15577 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915603, 0, 4, 87, 0, 0, 0, 0, 15577, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - death: rune 15577 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915603 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - death: rune 15629 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915603, 0, 5, 87, 0, 0, 0, 0, 15629, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - death: rune 15629 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915603 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - death: rune 15642 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915603, 0, 6, 87, 0, 0, 0, 0, 15642, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - death: rune 15642 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915603 AND `command` = 87 AND `comments` = 'Ambassador Flamelash - death: rune 17124 back';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915603, 0, 7, 87, 0, 0, 0, 0, 17124, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - death: rune 17124 back');

DELETE FROM `creature_ai_scripts` WHERE `id` = 915603 AND `command` = 68 AND `comments` = 'Ambassador Flamelash - death: the Burning Spirits within 200 yd gone, out of combat';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(915603, 0, 8, 68, 2300068, 2, 9178, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ambassador Flamelash - death: the Burning Spirits within 200 yd gone, out of combat');

UPDATE `creature_ai_scripts` SET `datalong` = 3, `condition_id` = 4623 WHERE `id` = 903401 AND `command` = 37;
UPDATE `creature_ai_scripts` SET `datalong` = 3, `condition_id` = 4623 WHERE `id` = 903508 AND `command` = 37;
UPDATE `creature_ai_scripts` SET `datalong` = 3, `condition_id` = 4623 WHERE `id` = 903601 AND `command` = 37;
UPDATE `creature_ai_scripts` SET `datalong` = 3, `condition_id` = 4623 WHERE `id` = 903705 AND `command` = 37;
UPDATE `creature_ai_scripts` SET `datalong` = 3, `condition_id` = 4623 WHERE `id` = 903803 AND `command` = 37;
UPDATE `creature_ai_scripts` SET `datalong` = 3, `condition_id` = 4623 WHERE `id` = 904008 AND `command` = 37;
UPDATE `quest_template` SET `CompleteScript` = 4295 WHERE `entry` = 4295;
UPDATE `gossip_menu` SET `condition_id` = 230117 WHERE `entry` = 2076 AND `text_id` = 2727;
UPDATE `gossip_menu` SET `condition_id` = 2076 WHERE `entry` = 2076 AND `text_id` = 2729;
UPDATE `gossip_menu_option` SET `action_script_id` = 950001, `condition_id` = 2076 WHERE `menu_id` = 2076 AND `id` = 0;
UPDATE `quest_template` SET `CompleteScript` = 4201 WHERE `entry` = 4201;
UPDATE `quest_template` SET `StartScript` = 4322 WHERE `entry` = 4322;
UPDATE `creature_ai_scripts` SET `condition_id` = 429055 WHERE `id` = 954501 AND `command` = 37;
UPDATE `creature_ai_scripts` SET `condition_id` = 429055 WHERE `id` = 954701 AND `command` = 37;
UPDATE `creature_ai_scripts` SET `condition_id` = 429055 WHERE `id` = 955403 AND `command` = 37;
-- A gameobject's state as it spawns (AC3; the table from ac3_gameobject_spawn_state_whole.sql).
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 15295 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 15334 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 15540 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 15651 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 35820 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 15298 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 15298 AND `ord` = 1;
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(15295, 0, 10070024, 0, 0, 0, 0, 0, 'the Ring of Law done (0): the third arena gate open'),
(15334, 0, 10230209, 0, 0, 0, 0, 0, 'the Tomb of Seven done (3): the exit open'),
(15540, 0, 230210, 0, 0, 0, 0, 0, 'the Lyceum done (4): the north golem door open'),
(15651, 0, 230210, 0, 0, 0, 0, 0, 'the Lyceum done (4): the south golem door open'),
(35820, 0, 230211, 0, 0, 0, 0, 0, 'the Iron Hall done (5): the throne room open'),
(15298, 0, 70026, 2, 0, 0, 0, 0, 'Rocknot done (2): the bar door ajar'),
(15298, 1, 230213, 0, 0, 0, 0, 0, 'Nagmara (32) or Plugger (34) done: the bar door open');

-- The generic store's slots (AC7; the table from ac7_instance_data_slot.sql).
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 0;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 1;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 2;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 3;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 4;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 5;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 6;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 7;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 8;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 9;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 10;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 30;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 31;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 32;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 33;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 34;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 38;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 39;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 40;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 41;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 42;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 46;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 43;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 44;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 45;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 47;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 48;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 49;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 50;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 51;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 52;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 53;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 54;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 55;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 56;
DELETE FROM `instance_data_slot` WHERE `map` = 230 AND `slot` = 57;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(230, 0, 1, 'RING (Ring of Law)'),
(230, 1, 1, 'VAULT'),
(230, 2, 1, 'ROCKNOT (the ale)'),
(230, 3, 1, 'TOMB (of Seven)'),
(230, 4, 1, 'LYCEUM'),
(230, 5, 1, 'IRON_HALL (Magmus)'),
(230, 6, 1, 'THUNDERBREW'),
(230, 7, 1, 'RELIC (coffers)'),
(230, 8, 1, 'DOOMGRIP'),
(230, 9, 1, 'RIBBLY'),
(230, 10, 1, 'ARGELMACH'),
(230, 30, 1, 'THELDREN'),
(230, 31, 1, 'PATROL'),
(230, 32, 1, 'NAGMARA'),
(230, 33, 1, 'BRIDGE'),
(230, 34, 1, 'PLUGGER'),
(230, 38, 1, 'JAIL 1'),
(230, 39, 1, 'JAIL 2'),
(230, 40, 1, 'JAIL 3'),
(230, 41, 1, 'JAIL 4'),
(230, 42, 0, 'the kegs drunk (rows)'),
(230, 46, 0, 'the relic coffers opened (rows)'),
(230, 43, 4, 'Flamelash: 1 fighting, 3 dead (vmangos rows 915601-3)'),
(230, 44, 4, 'the ales (rows)'),
(230, 45, 4, 'the mugs (rows)'),
(230, 47, 4, 'the bar turned hostile once (rows)'),
(230, 48, 4, 'Theldren invoked once (rows)'),
(230, 49, 4, 'the ring: its summons dead (rows)'),
(230, 50, 4, 'the ring: a player in combat near Grimstone (rows)'),
(230, 51, 4, 'the ring: the boss (or Theldren) summoned (rows)'),
(230, 52, 4, 'the ring: found wiped (rows)'),
(230, 53, 4, 'the princess: a player without the quest (rows)'),
(230, 54, 4, 'the Emperor: yelled for a senator within 45 s (rows)'),
(230, 55, 4, 'the ring: a fight is on, the wipe check polls (rows)'),
(230, 56, 4, 'Malgen: Aimed Shot''s time left at the feign (rows)'),
(230, 57, 4, 'Malgen: Multi-Shot''s time left at the feign (rows)');


-- The source is a player (swapped: of a spell hook, the caster), the same entry and values as other zones' rows write.
DELETE FROM `conditions` WHERE `condition_entry` IN (26906);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(26906, 28, 0, 0, 0, 0, 2);
