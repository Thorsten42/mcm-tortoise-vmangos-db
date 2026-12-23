-- Blackwing Lair (map 469), the three drakes, Broodlord, the Death Talons and whelps: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/blackwing_lair.py from d6_world; blackwing_lair_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names (AM1). On 1181dev it is mod-blackwing-lair: loaded, a script found by name comes
-- first and the C++ runs as before; unloaded (`module unload mod-blackwing-lair`, which gives every creature standing
-- a new AI at once), the names find no script and the creatures run these rows (their ai_name). The d6 line has no
-- module command: its core compiles the same C++ (src/scripts/dungeons/blackwing_lair) until the A15 cut
-- (trt/a15-blackwing-lair-cut-v2) takes the whole folder out (AM2: nothing kept); from then these rows run the map,
-- and map 469 gets the generic store (GenericInstanceData, AC7) with the slots below.
-- The rows are d6-only: CAST_SPELL mode 5 (core trt B292 K14) and SET_DETECTION's line-of-sight switch (K15) exist
-- only on the d6 core.
--
-- Module off, Razorgore's death writes his encounter done (0 = 3) only once the egg event is done (slot 11 = 3); before it the death is the failure of box 14 (Explosion on the raid, 0 = 2, up again, the 30 eggs back).
-- Module on (i2), the Vael room's trigger row runs command 91 too: no second boss stands (Map::LoadCreatureSpawn returns the one standing), but core B217 keeps grid 45,33 loaded for Ebonroc and Flamegor, which the C++ never did. Harmless for the cards.
-- Box 15, Vaelastrasz: his intro polls every 100 ms out of combat (the C++ on every update) and runs once, as the
-- C++ flag does -- a game master's earlier fight no longer holds it back. Created after the room's event he is
-- hostile and standing with no intro and no gossip, even when Nefarius had corrupted him, as the C++ constructor
-- does; the guard on its respawn is the object data mark 3. His quest is offered while the Scepter run is
-- untouched and its accept is a start script (the late taker's quest fails, the first sets slot 9 = 4 and binds
-- the instance); the C++ kept the champion's guid too, which D31 reads off the player with the quest. His
-- week-long respawn is the spawn's own.
-- Box 16: Broodlord is pulled by sight by a player within 40 yd without a stealth, feign death or unattackable aura,
-- and the default aggro is off for him (the template's NO_AGGRO); at z 448.60 or under he evades with the leash yell,
-- every 2.5 s (his z read in hundredths, object data 0: see the ledger). The drakes' Wing Buffet halves a player's threat only;
-- Ebonroc's and Flamegor's Thrash is the swing cast; Firemaw has none, as the C++.
-- Box 17, Chromaggus: module off his pair of breaths is drawn at the first spawn and kept in slots 12 and 13, the
-- vulnerability, frenzy, enrage and the afflictions are rows, the walk to the lever and the pull by sight are rows.
-- The pull is a player within 54 yd on the ground plane (the C++ < 55 on a float) with the default aggro off (the
-- template's NO_AGGRO, as Broodlord's); the lever poll is every 100 ms and the walk comes one tick earlier than the
-- C++'s. A red-marked player dead or gone, and a mutated one dead, heal him with Chroma Heal, retried every 100 ms
-- till it takes; the marks and the mutated die at his reset.
-- Module off, the boss state: map 469's slots described (0-7 an encounter in progress keeps a raid out and resets
-- as the instance loads, 8 resets, 9 kept); the creatures whose boss is done gone as they spawn, for a week
-- (the C++ deleted them for the instance's life). The Blackwing Taskmaster (generic_spell_ai, a core script: no
-- EventAI) is taken away by the instance hook as it is created, not as it respawns (the hook has no respawn event).
-- Module off, the events: the technicians share threat pool 1 (the core attacks the pool's top each update) and each
-- update in sight of its victim is the Poison Bottle when due, else the Bomb (the C++, inst:1240-1245). One spawned
-- below z 420 is marked as it spawns (object data 2 = 1, the C++'s m_bVaelGob): it never aggroes by sight (SET_DETECTION
-- datalong3 1, core trt B292 K15), runs up the passage once the room's event is done and is gone at z 430 or above.
-- After a restart they are gone as they spawn, as the C++: slot 8 keeps its 3 (saved on done; the C++'s Load keeps
-- every value but 1) and TE + 81 despawns a technician spawning below z 420 while it is 3 (OnCreatureCreate, inst:582).
-- The Scepter run's states (slot 9) are rows (D31: Vaelastrasz's quest accept, Victor Nefarius, Nefarian's death).
-- World conditions 55 and 56 (type 18, map 469: the C++'s CONDITION_SCEPTER_FAIL and _WIN) are read by no loot, gossip,
-- quest, generic script or EventAI row of d6_world (searched), so the instance hook they asked has nothing to answer.
-- Box 19: a suppression device's check is its own clock (the C++'s urand(lo, hi) drawn by a MAP_TIMER, the device its source) and a
-- player who uses it from beyond 5 yd gets the default use. The Orb of Command's return needs a corpse on the map
-- (a corpse elsewhere ends the script). The whelps' evade rule asks for the entry the whelp now is (the AI keeps the
-- rules of the entry the world spawned it as). The Taskmaster's removal covers its creation, not a respawn.
-- Box 14, Razorgore: while his possessor holds him his five timers (1243510-1243513 and Summon Player's 1243515) wait,
-- as the C++'s possessed UpdateAI runs none: the first possession tick (4690036) keeps each one's wait left in slots
-- 18-22 and parks it an hour out, the possession's end (4690040) arms each with its kept wait. The add waves are summoned
-- by scripts the trigger starts (the summon's own script joins the fight), not by rules on the summons. The egg
-- is removed with REMOVE_OBJECT (the C++'s Delete); the trigger, which the world does not spawn, is summoned at
-- the initial situation 5 s after Razorgore spawns and kept through a failure (the C++ summoned a new one). The
-- anti-cheat reads the room's centre to the yard (conditions 54 take whole numbers) and its distance from the
-- player's own position, not its edge. His death yell has no sound (the C++ yelled a raw string).
-- Second pass: Nefarian's bones. Under 20% his rule 1158304 starts generic script 4690100 (on 1181dev, the module
-- loaded, his C++ starts it by the same id instead): his yell, and each drakonid's bones within 200 yd a Bone
-- Construct where they lie, the zone pulled into the fight, gone 10 s out of combat; the bones gone. The
-- constructs are the bones' summons, not his.
-- Second pass: the Death Talon Captain and Seethers. The Captain keeps his pack's Aura of Flames by the second
-- (the C++: every update); a player within 29 yd pulls him (not a feigning or unattackable one), his default aggro
-- off. A Seether's first Flame Buffet counts from his victim first in melee reach, as the C++'s does. Their own
-- EventAI rules, dead under the C++ and unlike it, are taken away.
-- Map 469 is rows whole (boxes 14-19: the instance, Razorgore, Vaelastrasz, Chromaggus, Victor Nefarius and Nefarian
-- included; the generic store holds its slots). A Death Talon draws its brood power and
-- vulnerability as it spawns and keeps them through an evade; a missing aura is put back every 100 ms.
-- The Death Talons' own EventAI rules, dead under the C++, are taken away.
-- Box 18, Victor Nefarius and Nefarian: phases 1 and 2 are the event phase mask, not COMBAT_HOLD; the kill count is in
-- Victor's object data 3 (index 0 is the blink's). The 40/42 hand-off polls once a second in one-shot precise rules, whatever
-- order the kills come in. Ability timers are armed at the end of Nefarian's transition. His six fight timers are precise type 0 in his phase 0/1
-- (phase 2 is his flight): they count down and fire only while he has a victim, as nef:314. The C++'s millisecond gaps are
-- MAP_TIMERs (113) of the same length: the games' lines 1 s, 7 s and 4 s apart, the blink's 1 s, Nefarian's stages 100 ms,
-- 100 ms and 1 s. Random targets leave totems out, as the C++'s (SelectAttackingTarget's default SELECT_FLAG_NO_TOTEM,
-- Creature.h:927, which both pass). Nefarian's speed 17 is carried by MOVE_TO travel times (7576 and 4692 ms: the core's speed is GetDistance / t,
-- and GetDistance takes off his bounding radius 3, so a leg of 131.80 yd is (131.80 - 3) / 17 s). The Stoneskin
-- Totem's 10405 casts with basepoint 0 = -310 (mode 5, core trt B292 K14). A totem's 'within 40' is 39 AT_MOST and its else
-- 40 AT_LEAST. A GM-spawned Nefarian does nothing under rows (its pool and phase are set by the
-- summon's setup script). The mage polymorph loop marks with object data (0 the marked, 2 the mage itself), picks with
-- target 36 and clears the marks over Nefarian's threat list. Mind Control keeps the charmed unit and its threat as the
-- pick is made (slot 1, before the cast); every update of the phase-0 fight a player without Shadow Command gets the
-- threat back and Victor is rooted (VI + 29, before the timer's VI + 34). A class call that finds nobody tries again 1 ms
-- on (the next update). The Scepter run's clock is stored as the run begins and every update after. The
-- Corrupted Totems' spell script (23424) is in d6's 20261020173000_world.sql (slot 15).
-- Ledger (B292 R4). Distances: IsWithinDistInMap(d) is < d + both radii (Object.cpp:1515-1516) and condition 38 is
-- uint32 of the distance less the radii, so the C++'s < N is N - 1 AT_MOST and >= N is N AT_LEAST, exact: a Corrupted
-- Totem's 40 (39 / 40), the Captain's 15 (14 / 15), a suppression device's use within 5 (4). Chromaggus's pull is
-- GetDistance2d < 55 (the radii off): 54 AT_MOST on the ground plane (value3 1), exact.
-- Heights: Broodlord's leash is int32(z * 100) <= 44859 against the C++'s z <= 448.60f (448.6f * 100 rounds within
-- 0.004 of 44860: ~0.00004 yd); a Vael-room technician's z 430 is int32(z * 100) >= 43000 (the truncation keeps
-- 429.99 at 42999: only a z within the float's rounding of 430, ~0.00004 yd, reads otherwise). Below z 420 is
-- condition 68 (strict), exact.
-- One point: a suppression device's aura (the C++ GetDistance <= 15) is 14 AT_MOST, < 15: only a player at exactly
-- 15.000 yd differs.
-- Gaps: a MAP_TIMER fires when its wait left is at most the map's diff, the C++'s `timer < diff` when below it: they
-- differ only for a wait left exactly equal to the diff (the C++ one update later). A step delay of whole seconds is
-- used nowhere a C++ gap was in milliseconds.
-- A suppression device's random waits (6-12 s, 4-6 s, 3-4 s) are MAP_TIMERs (113), urand(datalong2, datalong3) as the C++'s
-- urand; they count on the map's diff, the C++'s on the device's updates (the same while a player is near). Its fixed 6 s
-- waits stay GO_TIMERs (105).

CREATE TABLE IF NOT EXISTS `gameobject_use_generic_script` (
  `entry` int unsigned NOT NULL COMMENT 'gameobject_template.entry',
  `script_id` int unsigned NOT NULL COMMENT 'generic_scripts.id, started with the object as source and the user as target',
  `condition_id` int unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry, of the user (target), the map and the object (source); 0 always',
  `flags` int unsigned NOT NULL DEFAULT 0 COMMENT '0x1 USE_HANDLED: the use ends here, no default handling of the type; 0x2 USE_HANDLED_IF_MET: the same, only when the condition passed',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`entry`, `script_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='Generic script rows started when a gameobject entry is used';

CREATE TABLE IF NOT EXISTS `map_player_script` (
  `map_id` int unsigned NOT NULL COMMENT 'map_template.entry',
  `event` tinyint unsigned NOT NULL DEFAULT 0 COMMENT '0 a player enters the map, 1 one leaves it, 2 a tick every `interval` ms for each player in the map',
  `script_id` int unsigned NOT NULL COMMENT 'generic_scripts.id; the player is its source and target',
  `condition_id` int unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry, of the player and the map; 0 always',
  `flags` int unsigned NOT NULL DEFAULT 0 COMMENT '0x1 alive only, 0x2 not for a game master, 0x4 (event 2) the first passing player only',
  `interval` int unsigned NOT NULL DEFAULT 0 COMMENT 'event 2 only: ms between two ticks, counted on the map from its first update; above 0',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`map_id`, `event`, `script_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='trt E22, AC9: a map starting rows for a player entering or leaving it';
-- A world with AC9's table from before B285 lacks the tick's column (sql/wip_updates/map_player_script.sql adds it).
ALTER TABLE `map_player_script` ADD COLUMN IF NOT EXISTS `interval` int unsigned NOT NULL DEFAULT 0 COMMENT 'event 2 only: ms between two ticks, counted on the map from its first update; above 0' AFTER `flags`;

CREATE TABLE IF NOT EXISTS `aura_event_script` (
  `spell_id` int unsigned NOT NULL COMMENT 'spell_template.entry',
  `eff_index` tinyint unsigned NOT NULL DEFAULT 0 COMMENT 'the aura effect (0-2) the event runs for; a spell hook runs once per effect',
  `event` tinyint unsigned NOT NULL DEFAULT 0 COMMENT '0 apply, 1 remove (any mode), 2 expire (removed by its duration), 3 periodic tick (end of the tick), 4 dispel (once per aura, eff_index 0; before it is removed)',
  `script_id` int unsigned NOT NULL COMMENT 'generic_scripts.id; the aura target is its source, the aura caster its target',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`spell_id`, `eff_index`, `event`, `script_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='Generic script rows started on an aura event, where no aura script is bound to the spell';
CREATE TABLE IF NOT EXISTS `instance_hook_script` (`map` int unsigned NOT NULL, `event` tinyint unsigned NOT NULL DEFAULT 0 COMMENT '0 creature create (source and target the creature), 1 creature death (source the creature, target its killer), 2 custom spell cast (source the caster, target the target), 3 player death (source and target the dead player; entry 0)', `entry` int unsigned NOT NULL, `script_id` int unsigned NOT NULL, `condition_id` int unsigned NOT NULL DEFAULT 0, `comment` varchar(255) NOT NULL DEFAULT '', PRIMARY KEY (`map`,`event`,`entry`,`script_id`)) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='Generic script rows started by an instance hook, where no instance script is loaded for the map';
CREATE TABLE IF NOT EXISTS `spell_target_mod` (`spell_id` int unsigned NOT NULL, `eff_index` tinyint unsigned NOT NULL, `radius` float NOT NULL DEFAULT 0, `radius_aura` int unsigned NOT NULL DEFAULT 0, `radius_from` float NOT NULL DEFAULT 0, `radius_to` float NOT NULL DEFAULT 0, `targets_min` tinyint unsigned NOT NULL DEFAULT 0, `targets_max` tinyint unsigned NOT NULL DEFAULT 0, `zero_condition` int unsigned NOT NULL DEFAULT 0, PRIMARY KEY (`spell_id`, `eff_index`)) ENGINE=MyISAM DEFAULT CHARSET=utf8;

UPDATE `creature_template` SET `ai_name` = 'EventAI', `gossip_menu_id` = 1016200 WHERE `entry` = 10162;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11583;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11981;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11983;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `flags_extra` = `flags_extra` | 2 WHERE `entry` = 12017;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `flags_extra` = `flags_extra` | 256 WHERE `entry` = 12435;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12457;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12459;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12460;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12461;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12463;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12464;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12465;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `flags_extra` = `flags_extra` | 2 WHERE `entry` = 12467;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12468;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12557;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `gossip_menu_id` = 1302000 WHERE `entry` = 13020;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 13996;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `flags_extra` = `flags_extra` | 2 WHERE `entry` = 14020;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14022;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14023;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14024;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14025;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14261;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14262;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14263;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14264;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14265;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14302;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14453;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14456;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14601;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14662;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14663;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14664;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14666;


-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(469000, 34, 8, 3, 0, 0, 1),
(800033, 38, 14, 2, 0, 0, 0),
(189005, 38, 15, 1, 0, 0, 0),
(469110, 34, 8, 3, 0, 0, 0),
(229240, 34, 9, 0, 0, 0, 0),
(229251, 34, 3, 3, 0, 0, 1),
(230064, 34, 4, 3, 0, 0, 1),
(229237, 34, 6, 3, 0, 0, 1),
(230040, 34, 6, 3, 0, 0, 0),
(532003, 34, 3, 3, 0, 0, 0),
(33003, 34, 4, 3, 0, 0, 0),
(33004, 34, 5, 3, 0, 0, 0),
(329002, 34, 0, 0, 0, 0, 0),
(109037, 34, 11, 3, 0, 0, 1),
(48002, 34, 11, 3, 0, 0, 0),
(531071, 71, 1, 0, 0, 0, 0),
(229525, 71, 0, 0, 0, 0, 0),
(822002, 34, 0, 1, 0, 0, 0),
(329152, 71, 0, 0, 0, 0, 2),
(469168, 77, 2, 0, 0, 0, 0),
(533219, 71, 0, 1, 0, 0, 0),
(469181, 90, 0, 0, 0, 0, 1),
(533140, 34, 0, 1, 0, 0, 1),
(469186, 90, 1, 0, 0, 0, 1),
(531080, 71, 2, 0, 0, 0, 2),
(469192, 71, 3, 0, 0, 0, 0),
(469196, 91, 0, 0, 0, 0, 0),
(48004, 34, 12, 0, 0, 0, 0),
(309010, 34, 12, 1, 0, 0, 0),
(509123, 34, 12, 2, 0, 0, 0),
(48007, 34, 13, 2, 0, 0, 0),
(533112, 34, 12, 3, 0, 0, 0),
(48008, 34, 13, 3, 0, 0, 0),
(509125, 34, 12, 4, 0, 0, 0),
(48009, 34, 13, 4, 0, 0, 0),
(509126, 34, 12, 5, 0, 0, 0),
(533295, 71, 3, 1, 0, 0, 0),
(533296, 71, 3, 2, 0, 0, 0),
(533297, 71, 3, 3, 0, 0, 0),
(533298, 71, 3, 4, 0, 0, 0),
(26906, 28, 0, 0, 0, 0, 2),
(409407, 71, 0, 1, 0, 0, 2),
(800010, 55, 0, 0, 0, 0, 0),
(533393, 71, 2, 1, 0, 0, 0),
(469244, 34, 14, 0, 0, 0, 0),
(230050, 34, 7, 3, 0, 0, 0),
(229241, 34, 9, 1, 0, 0, 0),
(229216, 34, 14, 1, 0, 0, 0),
(229217, 34, 15, 1, 0, 0, 0),
(429070, 34, 15, 2, 0, 0, 0),
(289318, 34, 14, 3, 0, 0, 0),
(429072, 34, 15, 3, 0, 0, 0),
(429074, 34, 15, 4, 0, 0, 0),
(329123, 34, 14, 5, 0, 0, 0),
(429076, 34, 15, 5, 0, 0, 0),
(329132, 34, 16, 0, 0, 0, 0),
(229218, 34, 16, 1, 0, 0, 0),
(409316, 34, 16, 3, 0, 0, 0),
(329006, 34, 9, 4, 0, 0, 0),
(531082, 71, 1, 1, 0, 0, 2),
(531603, 71, 1, 1, 0, 0, 3),
(531601, 71, 0, 1, 0, 0, 3),
(531413, 71, 3, 0, 0, 0, 2),
(531312, 71, 3, 1, 0, 0, 2),
(531070, 71, 3, 2, 0, 0, 2),
(531313, 71, 3, 3, 0, 0, 2),
(531072, 71, 1, 1, 0, 0, 0),
(229537, 71, 0, 2, 0, 0, 0),
(229538, 71, 0, 3, 0, 0, 0),
(229539, 71, 0, 4, 0, 0, 0),
(229540, 71, 0, 5, 0, 0, 0),
(531073, 71, 1, 2, 0, 0, 0),
(533386, 71, 1, 3, 0, 0, 0),
(533387, 71, 1, 4, 0, 0, 0),
(533388, 71, 1, 5, 0, 0, 0),
(409413, 75, 1, 0, 0, 0, 0),
(531310, 71, 2, 1, 0, 0, 2),
(531612, 71, 2, 1, 0, 0, 3),
(189002, 37, 0, 0, 0, 0, 0),
(35017, 38, 4, 2, 0, 0, 0),
(9028001, 31, 46, 262144, 0, 0, 0),
(9028002, 31, 46, 4194304, 0, 0, 0),
(9028003, 31, 46, 8388608, 0, 0, 0),
(9028004, -2, 9028001, 9028002, 9028003, 0, 1),
(9028005, -1, 1000, 9028004, 0, 0, 0);

DELETE FROM `broadcast_text` WHERE `entry` BETWEEN 469000 AND 469999;
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(469101, 'None of your kind should be here! You''ve doomed only yourselves!', 'None of your kind should be here! You''ve doomed only yourselves!', 1, 8286, 0, 0, 0, 0, 0, 0, 0),
(469102, 'Ah...the heroes. You are persistent, aren''t you? Your ally here attempted to match his power against mine - and paid the price. Now he shall serve me...by slaughtering you.', 'Ah...the heroes. You are persistent, aren''t you? Your ally here attempted to match his power against mine - and paid the price. Now he shall serve me...by slaughtering you.', 1, 8279, 0, 0, 0, 0, 0, 0, 0),
(469103, 'Get up, little red wyrm...and destroy them!', 'Get up, little red wyrm...and destroy them!', 1, 0, 0, 1, 0, 0, 0, 0, 0),
(469104, 'I beg you, mortals - FLEE! Flee before I lose all sense of control! The black fire rages within my heart! I MUST- release it!', 'I beg you, mortals - FLEE! Flee before I lose all sense of control! The black fire rages within my heart! I MUST- release it!', 1, 8282, 0, 1, 0, 0, 0, 0, 0),
(469105, 'FLAME! DEATH! DESTRUCTION! Cower, mortals before the wrath of Lord...NO - I MUST fight this! Alexstrasza help me, I MUST fight it!', 'FLAME! DEATH! DESTRUCTION! Cower, mortals before the wrath of Lord...NO - I MUST fight this! Alexstrasza help me, I MUST fight it!', 1, 8283, 0, 15, 0, 0, 0, 0, 0),
(469106, 'Too late, friends! Nefarius'' corruption has taken hold...I cannot...control myself.', 'Too late, friends! Nefarius'' corruption has taken hold...I cannot...control myself.', 1, 8281, 0, 1, 0, 0, 0, 0, 0),
(469107, 'Forgive me, $N! Your death only adds to my failure!', 'Forgive me, $N! Your death only adds to my failure!', 1, 8284, 0, 0, 0, 0, 0, 0, 0),
(469108, 'Nefarius'' hate has made me stronger than ever before! You should have fled while you could, mortals! The fury of Blackrock courses through my veins!', 'Nefarius'' hate has made me stronger than ever before! You should have fled while you could, mortals! The fury of Blackrock courses through my veins!', 1, 8285, 0, 0, 0, 0, 0, 0, 0),
(469205, 'I''m free! That device shall never torment me again!', 'I''m free! That device shall never torment me again!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(469206, 'If I fall into the abyss, I''ll take all of you mortals with me!', 'If I fall into the abyss, I''ll take all of you mortals with me!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(469200, '%s casts Destroy Egg', '%s casts Destroy Egg', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(469201, 'You''ll pay for forcing me to do this!', 'You''ll pay for forcing me to do this!', 1, 8275, 0, 0, 0, 0, 0, 0, 0),
(469202, 'Fools! These eggs are more precious than you know!', 'Fools! These eggs are more precious than you know!', 1, 8276, 0, 0, 0, 0, 0, 0, 0),
(469203, 'No - not another one! I''ll have your heads for this atrocity!', 'No - not another one! I''ll have your heads for this atrocity!', 1, 8277, 0, 0, 0, 0, 0, 0, 0),
(469204, 'Nefarian''s troops flee as the power of the controlling power of the orb is drained.', 'Nefarian''s troops flee as the power of the controlling power of the orb is drained.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(469207, 'Cheating detected. Cannot leave boss room before encounter is complete.', 'Cheating detected. Cannot leave boss room before encounter is complete.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(469208, 'Clever Mortals but I am not so easily lured away from my sanctum!', 'Clever Mortals but I am not so easily lured away from my sanctum!', 1, 8287, 0, 0, 0, 0, 0, 0, 0),
(469209, '%s flinches as its skin shimmers.', '%s flinches as its skin shimmers.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(469301, 'In this world where time is your enemy, it is my greatest ally. This grand game of life that you think you play in fact plays you. To that I say...', 'In this world where time is your enemy, it is my greatest ally. This grand game of life that you think you play in fact plays you. To that I say...', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(469302, 'Let the games begin!', 'Let the games begin!', 1, 8280, 0, 0, 0, 0, 0, 0, 0),
(469303, 'I wonder, heroes, what will you do when I manage to destroy this shard? Will the world be beyond Salvation?', 'I wonder, heroes, what will you do when I manage to destroy this shard? Will the world be beyond Salvation?', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(469304, 'Lord Victor Nefarius''s laughter echoes through the halls of Blackwing.', 'Lord Victor Nefarius''s laughter echoes through the halls of Blackwing.', 3, 0, 0, 11, 0, 0, 0, 0, 0),
(469305, 'What''s this? A chip in the shard? Finally, a weakness exposed... It won''t be long now.', 'What''s this? A chip in the shard? Finally, a weakness exposed... It won''t be long now.', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(469306, 'Would it not be glorious if you somehow managed to defeat me, but not before I could destroy the only hope Kalimdor may have? I am giddy with anticipation. Soon... Soon it will be dust.', 'Would it not be glorious if you somehow managed to defeat me, but not before I could destroy the only hope Kalimdor may have? I am giddy with anticipation. Soon... Soon it will be dust.', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(469307, 'Not even my father could have planned such tragedy... such chaos. You will never make it! Time is running out!', 'Not even my father could have planned such tragedy... such chaos. You will never make it! Time is running out!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(469308, 'Ah, the protective layer is nearly gone. Do you hear that, heroes? That... That is the sound of inevitability. Of your hopes and dreams being crushed under the weight of my being.', 'Ah, the protective layer is nearly gone. Do you hear that, heroes? That... That is the sound of inevitability. Of your hopes and dreams being crushed under the weight of my being.', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(469309, 'The scepter shard is no more! Your beloved Kalimdor shall soon be a desolate wasteland. I will, of course, turn the Eastern Kingdoms into an ashen, lifeless void...', 'The scepter shard is no more! Your beloved Kalimdor shall soon be a desolate wasteland. I will, of course, turn the Eastern Kingdoms into an ashen, lifeless void...', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(469310, 'Lord Victor Nefarius''s laughter can once more be heard through the halls of Blackwing.', 'Lord Victor Nefarius''s laughter can once more be heard through the halls of Blackwing.', 3, 0, 0, 11, 0, 0, 0, 0, 0),
(469311, 'Looking for this: Red Scepter Shard? Come and get it...', 'Looking for this: Red Scepter Shard? Come and get it...', 1, 0, 0, 0, 0, 0, 0, 0, 0);

-- Existing rows taken away: the restore puts them back.
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246001;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246002;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246003;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246004;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246005;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246006;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246007;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246008;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246009;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246010;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246011;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246012;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246013;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246014;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246015;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246016;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246017;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246018;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246101;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246102;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246103;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246104;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246105;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246106;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246107;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246108;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246109;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246110;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246111;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246112;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246113;
DELETE FROM `creature_ai_events` WHERE `creature_id` = 12460;
DELETE FROM `creature_ai_events` WHERE `creature_id` = 12461;
DELETE FROM `creature_ai_events` WHERE `id` = 1246701;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246701;
DELETE FROM `creature_ai_events` WHERE `id` = 1246702;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246702;
DELETE FROM `creature_ai_events` WHERE `id` = 1246703;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246703;
DELETE FROM `creature_ai_events` WHERE `id` = 1246704;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246704;
DELETE FROM `creature_ai_events` WHERE `id` = 1246401;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246401;
DELETE FROM `creature_ai_events` WHERE `id` = 1246402;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1246402;
-- Ids an earlier version of this migration wrote: gone now.
DELETE FROM `creature_ai_events` WHERE `id` IN (1243514, 1399687);
-- Ids an earlier version of this migration wrote: gone now.
DELETE FROM `creature_ai_scripts` WHERE `id` IN (1243514, 1399687);
DELETE FROM `aura_event_script` WHERE `spell_id` = 22667 AND `eff_index` = 0 AND `event` = 1;
DELETE FROM `creature_ai_events` WHERE `id` IN (1016201, 1016202, 1016203, 1016204, 1016210, 1016211, 1016220, 1016221, 1016229, 1016230, 1016231, 1016232, 1016233, 1016234, 1016240, 1016250, 1016251, 1016260, 1016261, 1016262, 1016263, 1016290, 1158301, 1158302, 1158303, 1158304, 1158305, 1158310, 1158320, 1158322, 1158323, 1158324, 1158325, 1158326, 1158340, 1158341, 1198101, 1198102, 1198103, 1198106, 1198107, 1198191, 1198192, 1198193, 1198301, 1198302, 1198303, 1198304, 1198391, 1198392, 1198393, 1201701, 1201702, 1201703, 1201704, 1201705, 1201791, 1201792, 1201793, 1201794, 1201795, 1201796, 1243501, 1243502, 1243503, 1243510, 1243511, 1243512, 1243513, 1243515, 1243516, 1243517, 1243518, 1245780, 1245980, 1246051, 1246052, 1246053, 1246054, 1246055, 1246056, 1246080, 1246151, 1246152, 1246153, 1246154, 1246156, 1246180, 1246380, 1246411, 1246412, 1246413, 1246414, 1246415, 1246480, 1246580, 1246711, 1246712, 1246713, 1246714, 1246715, 1246716, 1246721, 1246722, 1246723, 1246724, 1246780, 1246880, 1255750, 1255780, 1302001, 1302002, 1302003, 1302004, 1302011, 1302012, 1302013, 1302014, 1302021, 1302022, 1302023, 1302024, 1302025, 1302026, 1302080, 1399680, 1399681, 1399682, 1399683, 1399684, 1399685, 1399688, 1399689, 1399690, 1399691, 1399692, 1399693, 1402001, 1402002, 1402003, 1402010, 1402011, 1402012, 1402013, 1402014, 1402015, 1402016, 1402017, 1402018, 1402019, 1402020, 1402021, 1402022, 1402023, 1402024, 1402025, 1402026, 1402027, 1402028, 1402091, 1402092, 1402093, 1402280, 1402281, 1402282, 1402283, 1402380, 1402381, 1402382, 1402383, 1402480, 1402481, 1402482, 1402483, 1402580, 1402581, 1402582, 1402583, 1426185, 1426285, 1426385, 1426485, 1426585, 1430285, 1445301, 1445302, 1445303, 1445304, 1445650, 1445680, 1460101, 1460102, 1460103, 1460104, 1460106, 1460191, 1460192, 1460193, 1466201, 1466202, 1466203, 1466301, 1466302, 1466303, 1466304, 1466401, 1466402, 1466403, 1466404, 1466601, 1466602, 1466603, 1466604);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(1198391, 11983, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1198391, 0, 0, 'Firemaw - aggro: in progress (3), the zone into the fight'),
(1198392, 11983, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1198392, 0, 0, 'Firemaw - home: failed (3)'),
(1198393, 11983, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1198393, 0, 0, 'Firemaw - dead: done (3)'),
(1198301, 11983, 0, 0, 0, 100, 9, 16000, 16000, 16000, 16000, 1198301, 0, 0, 'Firemaw - Shadow Flame'),
(1198302, 11983, 0, 0, 0, 100, 9, 30000, 30000, 30000, 30000, 1198302, 0, 0, 'Firemaw - Wing Buffet'),
(1198304, 11983, 0, 0, 0, 100, 9, 2000, 2000, 1800, 3000, 1198304, 0, 0, 'Firemaw - Flame Buffet'),
(1460191, 14601, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1460191, 0, 0, 'Ebonroc - aggro: in progress (4), the zone into the fight'),
(1460192, 14601, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1460192, 0, 0, 'Ebonroc - home: failed (4)'),
(1460193, 14601, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1460193, 0, 0, 'Ebonroc - dead: done (4)'),
(1460101, 14601, 0, 0, 0, 100, 9, 16000, 16000, 16000, 16000, 1460101, 0, 0, 'Ebonroc - Shadow Flame'),
(1460102, 14601, 0, 0, 0, 100, 9, 30000, 30000, 30000, 30000, 1460102, 0, 0, 'Ebonroc - Wing Buffet'),
(1460104, 14601, 0, 0, 0, 100, 9, 8000, 8000, 8000, 8000, 1460104, 0, 0, 'Ebonroc - Shadow of Ebonroc'),
(1198191, 11981, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1198191, 0, 0, 'Flamegor - aggro: in progress (5), the zone into the fight'),
(1198192, 11981, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1198192, 0, 0, 'Flamegor - home: failed (5)'),
(1198193, 11981, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1198193, 0, 0, 'Flamegor - dead: done (5)'),
(1198101, 11981, 0, 0, 0, 100, 9, 16000, 16000, 16000, 16000, 1198101, 0, 0, 'Flamegor - Shadow Flame'),
(1198102, 11981, 0, 0, 0, 100, 9, 30000, 30000, 30000, 30000, 1198102, 0, 0, 'Flamegor - Wing Buffet'),
(1198107, 11981, 0, 0, 0, 100, 9, 10000, 10000, 10000, 10000, 1198107, 0, 0, 'Flamegor - Frenzy, with its emote'),
(1201791, 12017, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1201791, 0, 0, 'Broodlord Lashlayer - aggro: in progress (2), his trash asleep, his line'),
(1201792, 12017, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1201792, 0, 0, 'Broodlord Lashlayer - home: failed (2), his trash awake'),
(1201793, 12017, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1201793, 0, 0, 'Broodlord Lashlayer - dead: done (2), his trash awake'),
(1201795, 12017, 0, 0, 0, 100, 1, 2000, 2000, 2000, 2000, 1201795, 0, 0, 'Broodlord Lashlayer - the zone pulled in every 2 s'),
(1201701, 12017, 0, 0, 0, 100, 9, 8000, 8000, 13000, 20000, 1201701, 0, 0, 'Broodlord Lashlayer - Cleave'),
(1201702, 12017, 0, 0, 0, 100, 9, 20000, 20000, 20000, 35000, 1201702, 0, 0, 'Broodlord Lashlayer - Blast Wave'),
(1201703, 12017, 0, 0, 0, 100, 9, 25000, 25000, 20000, 30000, 1201703, 0, 0, 'Broodlord Lashlayer - Mortal Strike'),
(1201704, 12017, 0, 0, 0, 100, 9, 20000, 25000, 12000, 25000, 1201704, 0, 0, 'Broodlord Lashlayer - Knock Away'),
(1201705, 12017, 0, 36, 0, 100, 1, 18670, 0, 0, 0, 1201705, 0, 0, 'Broodlord Lashlayer - Knock Away hit a player: his threat halved'),
(1246053, 12460, 0, 0, 0, 100, 9, 5000, 9000, 5000, 9000, 1246053, 0, 0, 'Death Talon Wyrmguard - Cleave'),
(1246054, 12460, 0, 0, 0, 100, 9, 8000, 8000, 8000, 14000, 1246054, 0, 0, 'Death Talon Wyrmguard - War Stomp'),
(1246055, 12460, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1246055, 0, 0, 'Death Talon Wyrmguard - aggro: calls for help'),
(1246153, 12461, 0, 0, 0, 100, 9, 5000, 9000, 5000, 9000, 1246153, 0, 0, 'Death Talon Overseer - Cleave'),
(1246154, 12461, 0, 0, 0, 100, 9, 8000, 8000, 10000, 10000, 1246154, 0, 0, 'Death Talon Overseer - Fire Blast at a random attacker'),
(1246711, 12467, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1246711, 0, 0, 'Death Talon Captain - at rest: his Aura of Flames, his pack''s taken away'),
(1246712, 12467, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1246712, 0, 0, 'Death Talon Captain - at rest: his Aura of Flames, his pack''s taken away'),
(1246713, 12467, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1246713, 0, 0, 'Death Talon Captain - dead: his pack''s Aura of Flames taken away'),
(1246714, 12467, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1246714, 0, 0, 'Death Talon Captain - aggro: his Aura of Flames kept, Commanding Shout'),
(1246715, 12467, 0, 10, 0, 100, 1, 1537, 29, 1000, 1000, 1246715, 0, 0, 'Death Talon Captain - a player within 29 yd: the fight'),
(1246716, 12467, 0, 0, 0, 100, 129, 100, 100, 100, 100, 1246716, 0, 0, 'Death Talon Captain - every second: the Aura of Flames on his pack within 15 yd'),
(1246721, 12467, 0, 0, 0, 100, 9, 4000, 8000, 4000, 8000, 1246721, 0, 0, 'Death Talon Captain - Cleave'),
(1246722, 12467, 0, 0, 0, 100, 9, 12000, 25000, 12000, 25000, 1246722, 0, 0, 'Death Talon Captain - Commanding Shout'),
(1246723, 12467, 0, 0, 0, 100, 9, 6000, 6000, 15000, 15000, 1246723, 0, 0, 'Death Talon Captain - Mark of Flames at a random attacker'),
(1246724, 12467, 0, 0, 0, 100, 1, 10000, 10000, 20000, 20000, 1246724, 0, 0, 'Death Talon Captain - Mark of Detonation, a random attacker on itself'),
(1246411, 12464, 0, 0, 0, 100, 9, 15000, 15000, 15000, 15000, 1246411, 0, 0, 'Death Talon Seether - Frenzy, with its emote'),
(1302002, 13020, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1302002, 0, 0, 'Vaelastrasz - evading: 30% health'),
(1302003, 13020, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1302003, 0, 0, 'Vaelastrasz - home: failed (1), hostile and standing, no gossip'),
(1302011, 13020, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1302011, 0, 0, 'Vaelastrasz - aggro: in progress (1), Essence of the Red, the zone into the fight'),
(1302012, 13020, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1302012, 0, 0, 'Vaelastrasz - dead: done (1)'),
(1302013, 13020, 0, 5, 0, 20, 1, 0, 0, 0, 0, 1302013, 0, 0, 'Vaelastrasz - a player killed: his line, one time in five'),
(1302014, 13020, 0, 2, 0, 100, 0, 14, 0, 0, 0, 1302014, 0, 0, 'Vaelastrasz - under 15% health: his line'),
(1302021, 13020, 0, 0, 0, 100, 9, 6000, 6000, 5000, 10000, 1302021, 0, 0, 'Vaelastrasz - Cleave'),
(1302022, 13020, 0, 0, 0, 100, 9, 8000, 8000, 5000, 10000, 1302022, 0, 0, 'Vaelastrasz - Flame Breath'),
(1302023, 13020, 0, 0, 0, 100, 9, 4000, 4000, 2000, 2000, 1302023, 0, 0, 'Vaelastrasz - Fire Nova'),
(1302024, 13020, 0, 0, 0, 100, 9, 8000, 8000, 4000, 6000, 1302024, 0, 0, 'Vaelastrasz - Tail Sweep'),
(1302026, 13020, 0, 0, 0, 100, 9, 45000, 45000, 45000, 45000, 1302026, 0, 0, 'Vaelastrasz - Burning Adrenaline, the tank on itself (retried till it takes)'),
(1243501, 12435, 48002, 6, 0, 100, 0, 0, 0, 0, 0, 1243501, 0, 0, 'Razorgore the Untamed - dead: done (0), the six bosses after him loaded'),
(1243502, 12435, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1243502, 0, 0, 'Razorgore the Untamed - aggro: in progress (0), his entry door shut'),
(1243503, 12435, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1243503, 0, 0, 'Razorgore the Untamed - home: failed (0), his entry door open'),
(1402091, 14020, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1402091, 0, 0, 'Chromaggus - aggro: in progress (6)'),
(1402092, 14020, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1402092, 0, 0, 'Chromaggus - home: failed (6)'),
(1402093, 14020, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1402093, 0, 0, 'Chromaggus - dead: done (6), his exit door open'),
(1255780, 12557, 532000, 11, 0, 100, 1, 0, 0, 0, 0, 1255780, 0, 0, 'Grethok the Controller - spawned with Razorgore''s encounter done: gone for a week'),
(1445680, 14456, 532000, 11, 0, 100, 1, 0, 0, 0, 0, 1445680, 0, 0, 'Blackwing Guardsman - spawned with Razorgore''s encounter done: gone for a week'),
(1302080, 13020, 532001, 11, 0, 100, 1, 0, 0, 0, 0, 1302080, 0, 0, 'Vaelastrasz the Corrupt - spawned with his encounter done: gone for a week'),
(1246780, 12467, 3704, 11, 0, 100, 1, 0, 0, 0, 0, 1246780, 0, 0, 'Death Talon Captain - spawned with Lashlayer''s encounter done: gone for a week'),
(1246480, 12464, 3704, 11, 0, 100, 1, 0, 0, 0, 0, 1246480, 0, 0, 'Death Talon Seether - spawned with Lashlayer''s encounter done: gone for a week'),
(1246380, 12463, 3704, 11, 0, 100, 1, 0, 0, 0, 0, 1246380, 0, 0, 'Death Talon Flamescale - spawned with Lashlayer''s encounter done: gone for a week'),
(1246580, 12465, 3704, 11, 0, 100, 1, 0, 0, 0, 0, 1246580, 0, 0, 'Death Talon Wyrmkin - spawned with Lashlayer''s encounter done: gone for a week'),
(1246880, 12468, 3704, 11, 0, 100, 1, 0, 0, 0, 0, 1246880, 0, 0, 'Death Talon Hatcher - spawned with Lashlayer''s encounter done: gone for a week'),
(1245980, 12459, 10469132, 11, 0, 100, 1, 0, 0, 0, 0, 1245980, 0, 0, 'Blackwing Warlock - spawned with the three drakes'' encounter done: gone for a week'),
(1246180, 12461, 10469132, 11, 0, 100, 1, 0, 0, 0, 0, 1246180, 0, 0, 'Death Talon Overseer - spawned with the three drakes'' encounter done: gone for a week'),
(1245780, 12457, 10469132, 11, 0, 100, 1, 0, 0, 0, 0, 1245780, 0, 0, 'Blackwing Spellbinder - spawned with the three drakes'' encounter done: gone for a week'),
(1246080, 12460, 10469132, 11, 0, 100, 1, 0, 0, 0, 0, 1246080, 0, 0, 'Death Talon Wyrmguard - spawned with the three drakes'' encounter done: gone for a week'),
(1399680, 13996, 10469132, 11, 0, 100, 1, 0, 0, 0, 0, 1399680, 0, 0, 'Blackwing Technician - spawned with the three drakes'' encounter done: gone for a week'),
(1399681, 13996, 469137, 11, 0, 100, 1, 0, 0, 0, 0, 1399681, 0, 0, 'Blackwing Technician - spawned in Vaelastrasz''s room, its event done: gone'),
(1402280, 14022, 3704, 11, 0, 100, 1, 0, 0, 0, 0, 1402280, 0, 0, 'Corrupted Red Whelp - spawned with Lashlayer''s encounter done: gone for a week'),
(1402281, 14022, 309310, 11, 0, 100, 1, 0, 0, 0, 0, 1402281, 0, 0, 'Corrupted Red Whelp - spawned while Lashlayer is in progress: gone till it respawns'),
(1402380, 14023, 3704, 11, 0, 100, 1, 0, 0, 0, 0, 1402380, 0, 0, 'Corrupted Green Whelp - spawned with Lashlayer''s encounter done: gone for a week'),
(1402381, 14023, 309310, 11, 0, 100, 1, 0, 0, 0, 0, 1402381, 0, 0, 'Corrupted Green Whelp - spawned while Lashlayer is in progress: gone till it respawns'),
(1402480, 14024, 3704, 11, 0, 100, 1, 0, 0, 0, 0, 1402480, 0, 0, 'Corrupted Blue Whelp - spawned with Lashlayer''s encounter done: gone for a week'),
(1402481, 14024, 309310, 11, 0, 100, 1, 0, 0, 0, 0, 1402481, 0, 0, 'Corrupted Blue Whelp - spawned while Lashlayer is in progress: gone till it respawns'),
(1402580, 14025, 3704, 11, 0, 100, 1, 0, 0, 0, 0, 1402580, 0, 0, 'Corrupted Bronze Whelp - spawned with Lashlayer''s encounter done: gone for a week'),
(1402581, 14025, 309310, 11, 0, 100, 1, 0, 0, 0, 0, 1402581, 0, 0, 'Corrupted Bronze Whelp - spawned while Lashlayer is in progress: gone till it respawns'),
(1399682, 13996, 469139, 11, 0, 100, 1, 0, 0, 0, 0, 1399682, 0, 0, 'Blackwing Technician - spawned: its work emote, 1 or 3 s on'),
(1399683, 13996, 531612, 7, 0, 100, 0, 0, 0, 0, 0, 1399683, 0, 0, 'Blackwing Technician - evading: its work emote, 1 or 3 s on'),
(1399684, 13996, 469141, 11, 0, 100, 1, 0, 0, 0, 0, 1399684, 0, 0, 'Blackwing Technician - spawned in Vaelastrasz''s room before Razorgore is done: not attackable'),
(1243510, 12435, 0, 0, 0, 100, 9, 9000, 9000, 5000, 10000, 1243510, 0, 0, 'Razorgore the Untamed - Cleave'),
(1243511, 12435, 0, 0, 0, 100, 9, 22000, 22000, 25000, 45000, 1243511, 0, 0, 'Razorgore the Untamed - War Stomp'),
(1243512, 12435, 0, 0, 0, 100, 9, 7000, 7000, 15000, 20000, 1243512, 0, 0, 'Razorgore the Untamed - Arcane Volley (Fireball Volley)'),
(1243513, 12435, 0, 0, 0, 100, 9, 12000, 12000, 15000, 25000, 1243513, 0, 0, 'Razorgore the Untamed - Conflagration'),
(1243515, 12435, 84, 0, 0, 100, 9, 10000, 10000, 10000, 10000, 1243515, 0, 0, 'Razorgore the Untamed - no path to his victim: Summon Player every 10 s'),
(1255750, 12557, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1255750, 0, 0, 'Grethok the Controller - aggro: the encounter in progress (0) if not started, Razorgore pulled in'),
(1445650, 14456, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1445650, 0, 0, 'Blackwing Guardsman - aggro: the encounter in progress (0) if not started, Razorgore pulled in'),
(1243516, 12435, 109037, 6, 0, 100, 0, 0, 0, 0, 0, 1243516, 0, 0, 'Razorgore the Untamed - dead before the eggs: his yell'),
(1243517, 12435, 349002, 11, 0, 100, 1, 0, 0, 0, 0, 1243517, 0, 0, 'Razorgore the Untamed - spawned: the initial situation 5 s on'),
(1445304, 14453, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1445304, 0, 0, 'Orb trigger - spawned: no chase, no blows (the C++ trigger never swings)'),
(1445301, 14453, 0, 38, 0, 100, 129, 0, 0, 100, 100, 1445301, 0, 0, 'Orb trigger - every 100 ms: the fight begun (0 = 1), once'),
(1445302, 14453, 0, 38, 0, 100, 129, 0, 0, 15000, 15000, 1445302, 0, 0, 'Orb trigger - every 15 s from the first 45 s: a wave of four add pops'),
(1445303, 14453, 0, 38, 0, 100, 129, 0, 0, 100, 100, 1445303, 0, 0, 'Orb trigger - every 100 ms: Razorgore possessed, the possession loop'),
(1243518, 12435, 109037, 6, 0, 100, 0, 0, 0, 0, 0, 1243518, 0, 0, 'Razorgore the Untamed - dead before 30 eggs: Explosion on the raid, the encounter failed (0 = 2), up again'),
(1302001, 13020, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1302001, 0, 0, 'Vaelastrasz - spawned: 30% health, his intro mark when created after the room''s event, at rest 2 s on'),
(1302004, 13020, 10469115, 1, 0, 100, 129, 100, 100, 100, 100, 1302004, 0, 0, 'Vaelastrasz - the room''s event done: Nefarius''s intro, once'),
(1302025, 13020, 0, 0, 0, 100, 1, 15000, 15000, 15000, 15000, 1302025, 0, 0, 'Vaelastrasz - Burning Adrenaline, a random mana user of his threat list on itself'),
(1201794, 12017, 469198, 10, 0, 100, 1, 1537, 40, 1000, 1000, 1201794, 0, 0, 'Broodlord Lashlayer - a player within 40 yd, without a stealth aura: the zone into the fight'),
(1201796, 12017, 0, 0, 0, 100, 129, 2500, 2500, 2500, 2500, 1201796, 0, 0, 'Broodlord Lashlayer - every 2.5 s at z 448.60 or under: evades with his leash yell'),
(1198303, 11983, 85, 36, 0, 100, 1, 23339, 0, 0, 0, 1198303, 0, 0, 'Firemaw - Wing Buffet hit a player: his threat halved'),
(1460103, 14601, 85, 36, 0, 100, 1, 23339, 0, 0, 0, 1460103, 0, 0, 'Ebonroc - Wing Buffet hit a player: his threat halved'),
(1198103, 11981, 85, 36, 0, 100, 1, 23339, 0, 0, 0, 1198103, 0, 0, 'Flamegor - Wing Buffet hit a player: his threat halved'),
(1460106, 14601, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1460106, 0, 0, 'Ebonroc - spawned: Thrash on one swing in three'),
(1198106, 11981, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1198106, 0, 0, 'Flamegor - spawned: Thrash on one swing in three'),
(1402001, 14020, 48004, 11, 0, 100, 1, 0, 0, 0, 0, 1402001, 0, 0, 'Chromaggus - spawned with no pair of breaths yet: the draw, kept by the instance'),
(1402010, 14020, 309010, 0, 0, 100, 9, 30000, 30000, 60000, 60000, 1402010, 0, 0, 'Chromaggus - first breath Incinerate: 30 s, then every 60 s'),
(1402015, 14020, 14351, 0, 0, 100, 9, 60000, 60000, 60000, 60000, 1402015, 0, 0, 'Chromaggus - second breath Incinerate: every 60 s'),
(1402011, 14020, 509123, 0, 0, 100, 9, 30000, 30000, 60000, 60000, 1402011, 0, 0, 'Chromaggus - first breath Time Lapse: 30 s, then every 60 s'),
(1402016, 14020, 48007, 0, 0, 100, 9, 60000, 60000, 60000, 60000, 1402016, 0, 0, 'Chromaggus - second breath Time Lapse: every 60 s'),
(1402012, 14020, 533112, 0, 0, 100, 9, 30000, 30000, 60000, 60000, 1402012, 0, 0, 'Chromaggus - first breath Corrosive Acid: 30 s, then every 60 s'),
(1402017, 14020, 48008, 0, 0, 100, 9, 60000, 60000, 60000, 60000, 1402017, 0, 0, 'Chromaggus - second breath Corrosive Acid: every 60 s'),
(1402013, 14020, 509125, 0, 0, 100, 9, 30000, 30000, 60000, 60000, 1402013, 0, 0, 'Chromaggus - first breath Ignite Flesh: 30 s, then every 60 s'),
(1402018, 14020, 48009, 0, 0, 100, 9, 60000, 60000, 60000, 60000, 1402018, 0, 0, 'Chromaggus - second breath Ignite Flesh: every 60 s'),
(1402014, 14020, 509126, 0, 0, 100, 9, 30000, 30000, 60000, 60000, 1402014, 0, 0, 'Chromaggus - first breath Frost Burn: 30 s, then every 60 s'),
(1402019, 14020, 469210, 0, 0, 100, 9, 60000, 60000, 60000, 60000, 1402019, 0, 0, 'Chromaggus - second breath Frost Burn: every 60 s'),
(1402020, 14020, 0, 0, 0, 100, 9, 0, 0, 20000, 20000, 1402020, 0, 0, 'Chromaggus - a school vulnerability at the pull, then every 20 s'),
(1402021, 14020, 0, 0, 0, 100, 9, 15000, 15000, 15000, 15000, 1402021, 0, 0, 'Chromaggus - Frenzy, with its emote'),
(1402022, 14020, 0, 2, 0, 100, 8, 19, 0, 0, 0, 1402022, 0, 0, 'Chromaggus - under 20% health: Enrage, retried till it takes'),
(1402023, 14020, 0, 0, 0, 100, 1, 7500, 7500, 7500, 7500, 1402023, 0, 0, 'Chromaggus - an affliction kind every 7.5 s: 11 to 15 passes'),
(1402024, 14020, 469231, 10, 0, 100, 1, 1537, 60, 1000, 1000, 1402024, 0, 0, 'Chromaggus - engaged once, a player within 54 yd on the ground plane: the attack'),
(1402002, 14020, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1402002, 0, 0, 'Chromaggus - spawned: asleep, then by the side door; not engaged, the clock at 0'),
(1402003, 14020, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1402003, 0, 0, 'Chromaggus - evades: the mutated die, the marks and the clock off, the door-state flags'),
(1402025, 14020, 329152, 1, 0, 100, 129, 100, 100, 100, 100, 1402025, 0, 0, 'Chromaggus - not engaged yet, every 100 ms: the door and the lever clock'),
(1402026, 14020, 0, 29, 0, 100, 1, 8, 0, 0, 0, 1402026, 0, 0, 'Chromaggus - point 0 reached: on to the other room'),
(1402027, 14020, 0, 29, 0, 100, 1, 8, 1, 0, 0, 1402027, 0, 0, 'Chromaggus - point 1 reached: back to the lever spot'),
(1402028, 14020, 0, 29, 0, 100, 1, 8, 2, 0, 0, 1402028, 0, 0, 'Chromaggus - point 2 reached: home, the encounter failed (6)'),
(1016201, 10162, 469239, 11, 0, 100, 1, 0, 0, 0, 0, 1016201, 0, 0, 'Lord Victor Nefarius - spawned: friendly, sitting, gossip, phase 0, no drake killed'),
(1016202, 10162, 469245, 11, 0, 100, 1, 0, 0, 0, 0, 1016202, 0, 0, 'Lord Victor Nefarius - spawned with no pair of drakes yet: the draw, kept by the instance'),
(1016203, 10162, 469247, 11, 0, 100, 1, 0, 0, 0, 0, 1016203, 0, 0, 'Lord Victor Nefarius - spawned with Nefarian done: gone for a week'),
(1016290, 10162, 4622, 11, 0, 100, 1, 0, 0, 0, 0, 1016290, 0, 0, 'Lord Victor Nefarius - spawned in Upper Blackrock Spire: not selectable (the C++: NullAI)'),
(1016210, 10162, 469239, 4, 0, 100, 0, 0, 0, 0, 0, 1016210, 0, 0, 'Lord Victor Nefarius - aggro: in progress (7), the zone, the door shut'),
(1016211, 10162, 469239, 21, 0, 100, 0, 0, 0, 0, 0, 1016211, 0, 0, 'Lord Victor Nefarius - home: friendly, failed (7), the bones gone, gone for 10 s'),
(1016220, 10162, 469239, 0, 4, 100, 1, 6000, 6000, 6000, 7000, 1016220, 0, 0, 'Lord Victor Nefarius - a drake at each opening, every 6-7 s'),
(1016221, 10162, 469239, 0, 4, 100, 1, 7000, 9000, 35000, 35000, 1016221, 0, 0, 'Lord Victor Nefarius - a Chromatic Drakonid at each opening, at 7-9 s, then every 35 s'),
(1016230, 10162, 469239, 0, 6, 100, 9, 5000, 5000, 3000, 10000, 1016230, 0, 0, 'Lord Victor Nefarius - Shadow Bolt'),
(1016231, 10162, 469239, 0, 6, 100, 9, 15000, 15000, 15000, 15000, 1016231, 0, 0, 'Lord Victor Nefarius - Shadow Bolt Volley'),
(1016232, 10162, 469239, 0, 6, 100, 9, 8000, 8000, 15000, 25000, 1016232, 0, 0, 'Lord Victor Nefarius - Fear'),
(1016233, 10162, 469239, 0, 6, 100, 9, 20000, 20000, 25000, 40000, 1016233, 0, 0, 'Lord Victor Nefarius - Silence'),
(1016229, 10162, 469239, 0, 6, 100, 129, 0, 0, 1, 1, 1016229, 0, 0, 'Lord Victor Nefarius - every update: a charmed player without Shadow Command given back'),
(1016234, 10162, 469239, 0, 6, 100, 137, 25000, 25000, 25000, 40000, 1016234, 0, 0, 'Lord Victor Nefarius - Shadow Command on a random player but the top, his threat kept'),
(1016240, 10162, 469239, 0, 6, 100, 1, 1000, 1000, 60000, 60000, 1016240, 0, 0, 'Lord Victor Nefarius - Shadow Blink: 1 s on, then every 20-25 s'),
(1426385, 14263, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 1426385, 0, 0, 'bronze Drakonid - dead: one more killed, on Victor Nefarius'),
(1426185, 14261, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 1426185, 0, 0, 'blue Drakonid - dead: one more killed, on Victor Nefarius'),
(1426485, 14264, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 1426485, 0, 0, 'red Drakonid - dead: one more killed, on Victor Nefarius'),
(1426285, 14262, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 1426285, 0, 0, 'green Drakonid - dead: one more killed, on Victor Nefarius'),
(1426585, 14265, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 1426585, 0, 0, 'black Drakonid - dead: one more killed, on Victor Nefarius'),
(1430285, 14302, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 1430285, 0, 0, 'Chromatic Drakonid - dead: one more killed, on Victor Nefarius'),
(1016250, 10162, 469264, 0, 6, 100, 128, 0, 0, 0, 0, 1016250, 0, 0, 'Lord Victor Nefarius - 40 drakes killed: Nefarian'),
(1016251, 10162, 469265, 0, 5, 100, 128, 0, 0, 0, 0, 1016251, 0, 0, 'Lord Victor Nefarius - 42 drakes killed: the waves stop'),
(1016260, 10162, 469239, 38, 0, 100, 128, 0, 0, 0, 0, 1016260, 0, 0, 'Lord Victor Nefarius - the Scepter clock: a taunt, or the run failed at the end'),
(1016261, 10162, 469268, 38, 0, 100, 129, 0, 0, 1, 1, 1016261, 0, 0, 'Lord Victor Nefarius - the Scepter clock kept every update (17)'),
(1016262, 10162, 469282, 1, 0, 100, 129, 100, 100, 100, 100, 1016262, 0, 0, 'Lord Victor Nefarius - out of combat, every 100 ms: the Scepter run begins when special'),
(1016263, 10162, 469282, 0, 0, 100, 129, 100, 100, 100, 100, 1016263, 0, 0, 'Lord Victor Nefarius - in combat, every 100 ms: the Scepter run begins when special'),
(1016204, 10162, 469268, 11, 0, 100, 1, 0, 0, 0, 0, 1016204, 0, 0, 'Lord Victor Nefarius - spawned with the Scepter run in progress: the clock armed again'),
(1158340, 11583, 43001, 29, 0, 100, 1, 8, 1, 0, 0, 1158340, 0, 0, 'Nefarian - the first point reached: on to the second'),
(1158341, 11583, 43001, 29, 0, 100, 1, 8, 2, 0, 0, 1158341, 0, 0, 'Nefarian - the second point reached: he lands'),
(1158322, 11583, 43001, 0, 4, 100, 137, 18000, 25000, 18000, 25000, 1158322, 0, 0, 'Nefarian - Shadow Flame, after the flight, while he has a victim (nef:314)'),
(1158323, 11583, 43001, 0, 4, 100, 137, 25000, 30000, 25000, 30000, 1158323, 0, 0, 'Nefarian - Bellowing Roar, after the flight, while he has a victim (nef:314)'),
(1158324, 11583, 43001, 0, 4, 100, 137, 15000, 15000, 10000, 15000, 1158324, 0, 0, 'Nefarian - Veil of Shadow, after the flight, while he has a victim (nef:314)'),
(1158325, 11583, 43001, 0, 4, 100, 137, 7000, 10000, 7000, 10000, 1158325, 0, 0, 'Nefarian - Cleave, after the flight, while he has a victim (nef:314)'),
(1158326, 11583, 43001, 0, 4, 100, 137, 10000, 10000, 4000, 8000, 1158326, 0, 0, 'Nefarian - Tail Lash, after the flight, while he has a victim (nef:314)'),
(1158305, 11583, 43001, 11, 0, 100, 1, 0, 0, 0, 0, 1158305, 0, 0, 'Nefarian - spawned: nine classes free, Windfury, stage 0 at 100 ms (his Reset)'),
(1158301, 11583, 43001, 7, 0, 100, 0, 0, 0, 0, 0, 1158301, 0, 0, 'Nefarian - evading: failed (7), Victor evades, gone'),
(1158302, 11583, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 1158302, 0, 0, 'Nefarian - dead: his yell, the Scepter result, done (7), the door open, Victor gone'),
(1158303, 11583, 43001, 5, 0, 20, 1, 0, 0, 0, 0, 1158303, 0, 0, 'Nefarian - a player killed: his line, one time in five'),
(1158304, 11583, 43001, 2, 0, 100, 0, 19, 0, 0, 0, 1158304, 0, 0, 'Nefarian - under 20% health: the bones rise'),
(1158320, 11583, 43001, 0, 4, 100, 128, 25000, 35000, 0, 0, 1158320, 0, 0, 'Nefarian - a class call, while he has a victim (nef:314)'),
(1158310, 11583, 43001, 0, 5, 100, 129, 0, 0, 5000, 5000, 1158310, 0, 0, 'Nefarian - every 5 s, in phase 1: each marked mage with the call polymorphs a unit'),
(1466201, 14662, 43001, 11, 0, 100, 1, 0, 0, 0, 0, 1466201, 0, 0, 'Corrupted totem 14662 - spawned: rooted and avoiding'),
(1466202, 14662, 43001, 4, 0, 100, 0, 0, 0, 0, 0, 1466202, 0, 0, 'Corrupted totem 14662 - aggro: the zone into the fight'),
(1466203, 14662, 43001, 0, 0, 100, 0, 100, 100, 0, 0, 1466203, 0, 0, 'Corrupted Fire Nova Totem - in the fight: Fire Nova, gone'),
(1466301, 14663, 43001, 11, 0, 100, 1, 0, 0, 0, 0, 1466301, 0, 0, 'Corrupted totem 14663 - spawned: rooted and avoiding'),
(1466302, 14663, 43001, 4, 0, 100, 0, 0, 0, 0, 0, 1466302, 0, 0, 'Corrupted totem 14663 - aggro: the zone into the fight'),
(1466303, 14663, 43001, 0, 0, 100, 1, 1000, 1000, 1000, 1000, 1466303, 0, 0, 'Corrupted Stoneskin Totem - every second in the fight: Stoneskin on the creatures within 40 yd, off beyond'),
(1466304, 14663, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 1466304, 0, 0, 'Corrupted Stoneskin Totem - dead: Stoneskin off every creature near'),
(1466401, 14664, 43001, 11, 0, 100, 1, 0, 0, 0, 0, 1466401, 0, 0, 'Corrupted totem 14664 - spawned: rooted and avoiding'),
(1466402, 14664, 43001, 4, 0, 100, 0, 0, 0, 0, 0, 1466402, 0, 0, 'Corrupted totem 14664 - aggro: the zone into the fight'),
(1466403, 14664, 43001, 0, 0, 100, 1, 1000, 1000, 1000, 1000, 1466403, 0, 0, 'Corrupted Healing Stream Totem - every second in the fight: Healing Stream on the creatures within 40 yd, off beyond'),
(1466404, 14664, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 1466404, 0, 0, 'Corrupted Healing Stream Totem - dead: Healing Stream off every creature near'),
(1466601, 14666, 43001, 11, 0, 100, 1, 0, 0, 0, 0, 1466601, 0, 0, 'Corrupted totem 14666 - spawned: rooted and avoiding'),
(1466602, 14666, 43001, 4, 0, 100, 0, 0, 0, 0, 0, 1466602, 0, 0, 'Corrupted totem 14666 - aggro: the zone into the fight'),
(1466603, 14666, 43001, 0, 0, 100, 1, 1000, 1000, 1000, 1000, 1466603, 0, 0, 'Corrupted Windfury Totem - every second in the fight: Windfury on the creatures within 40 yd, off beyond'),
(1466604, 14666, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 1466604, 0, 0, 'Corrupted Windfury Totem - dead: Windfury off every creature near'),
(1246051, 12460, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1246051, 0, 0, 'Death Talon Wyrmguard - spawned: its brood power and vulnerability drawn (one in five each)'),
(1246052, 12460, 0, 1, 0, 100, 129, 100, 100, 100, 100, 1246052, 0, 0, 'Death Talon Wyrmguard - every 100 ms out of a fight: a brood power or vulnerability aura gone is put back'),
(1246056, 12460, 0, 0, 0, 100, 129, 100, 100, 100, 100, 1246056, 0, 0, 'Death Talon Wyrmguard - every 100 ms in a fight: a brood power or vulnerability aura gone is put back'),
(1246151, 12461, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1246151, 0, 0, 'Death Talon Overseer - spawned: its brood power and vulnerability drawn (one in five each)'),
(1246152, 12461, 0, 1, 0, 100, 129, 100, 100, 100, 100, 1246152, 0, 0, 'Death Talon Overseer - every 100 ms out of a fight: a brood power or vulnerability aura gone is put back'),
(1246156, 12461, 0, 0, 0, 100, 129, 100, 100, 100, 100, 1246156, 0, 0, 'Death Talon Overseer - every 100 ms in a fight: a brood power or vulnerability aura gone is put back'),
(1246413, 12464, 10469504, 0, 0, 100, 129, 100, 100, 100, 100, 1246413, 0, 0, 'Death Talon Seether - every 100 ms: his victim in melee reach for the first time, engaged'),
(1246412, 12464, 409407, 38, 0, 100, 137, 0, 0, 8000, 12000, 1246412, 0, 0, 'Death Talon Seether - Flame Buffet, 5-10 s after engaging, then every 8-12 s'),
(1246414, 12464, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1246414, 0, 0, 'Death Talon Seether - spawned: not engaged'),
(1246415, 12464, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1246415, 0, 0, 'Death Talon Seether - evading: not engaged'),
(1399688, 13996, 43001, 4, 0, 100, 0, 0, 0, 0, 0, 1399688, 0, 0, 'Blackwing Technician - aggro: joins the instance threat pool 1, the bottle due in 2 s'),
(1399689, 13996, 43001, 7, 0, 100, 0, 0, 0, 0, 0, 1399689, 0, 0, 'Blackwing Technician - evading: leaves the pool'),
(1399690, 13996, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 1399690, 0, 0, 'Blackwing Technician - dead: leaves the pool'),
(1399691, 13996, 0, 38, 0, 100, 128, 0, 0, 0, 0, 1399691, 0, 0, 'Blackwing Technician - the bottle is due (1 = 1)'),
(1399692, 13996, 469136, 11, 0, 100, 1, 0, 0, 0, 0, 1399692, 0, 0, 'Blackwing Technician - spawned below z 420 (Vaelastrasz''s room): marked, no aggro by sight, its z watched'),
(1399693, 13996, 0, 38, 0, 100, 129, 0, 0, 1, 1, 1399693, 0, 0, 'Blackwing Technician - every update, a Vael-room one at z 430 or above: gone'),
(1399685, 13996, 469509, 0, 0, 100, 129, 100, 100, 100, 100, 1399685, 0, 0, 'Blackwing Technician - every 100 ms in sight of its victim: the bottle if due, else the bomb'),
(1402282, 14022, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1402282, 0, 0, 'Corrupted Red Whelp - spawned: one of the four colours, with its immunity'),
(1402283, 14022, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1402283, 0, 0, 'Corrupted Red Whelp - evading: the immunity of the colour it now is'),
(1402382, 14023, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1402382, 0, 0, 'Corrupted Green Whelp - spawned: one of the four colours, with its immunity'),
(1402383, 14023, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1402383, 0, 0, 'Corrupted Green Whelp - evading: the immunity of the colour it now is'),
(1402482, 14024, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1402482, 0, 0, 'Corrupted Blue Whelp - spawned: one of the four colours, with its immunity'),
(1402483, 14024, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1402483, 0, 0, 'Corrupted Blue Whelp - evading: the immunity of the colour it now is'),
(1402582, 14025, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1402582, 0, 0, 'Corrupted Bronze Whelp - spawned: one of the four colours, with its immunity'),
(1402583, 14025, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1402583, 0, 0, 'Corrupted Bronze Whelp - evading: the immunity of the colour it now is');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (1016201, 1016202, 1016203, 1016204, 1016210, 1016211, 1016220, 1016221, 1016229, 1016230, 1016231, 1016232, 1016233, 1016234, 1016240, 1016250, 1016251, 1016260, 1016261, 1016262, 1016263, 1016290, 1158301, 1158302, 1158303, 1158304, 1158305, 1158310, 1158320, 1158322, 1158323, 1158324, 1158325, 1158326, 1158340, 1158341, 1198101, 1198102, 1198103, 1198106, 1198107, 1198191, 1198192, 1198193, 1198301, 1198302, 1198303, 1198304, 1198391, 1198392, 1198393, 1201701, 1201702, 1201703, 1201704, 1201705, 1201791, 1201792, 1201793, 1201794, 1201795, 1201796, 1243501, 1243502, 1243503, 1243510, 1243511, 1243512, 1243513, 1243515, 1243516, 1243517, 1243518, 1245780, 1245980, 1246051, 1246052, 1246053, 1246054, 1246055, 1246056, 1246080, 1246151, 1246152, 1246153, 1246154, 1246156, 1246180, 1246380, 1246411, 1246412, 1246413, 1246414, 1246415, 1246480, 1246580, 1246711, 1246712, 1246713, 1246714, 1246715, 1246716, 1246721, 1246722, 1246723, 1246724, 1246780, 1246880, 1255750, 1255780, 1302001, 1302002, 1302003, 1302004, 1302011, 1302012, 1302013, 1302014, 1302021, 1302022, 1302023, 1302024, 1302025, 1302026, 1302080, 1399680, 1399681, 1399682, 1399683, 1399684, 1399685, 1399688, 1399689, 1399690, 1399691, 1399692, 1399693, 1402001, 1402002, 1402003, 1402010, 1402011, 1402012, 1402013, 1402014, 1402015, 1402016, 1402017, 1402018, 1402019, 1402020, 1402021, 1402022, 1402023, 1402024, 1402025, 1402026, 1402027, 1402028, 1402091, 1402092, 1402093, 1402280, 1402281, 1402282, 1402283, 1402380, 1402381, 1402382, 1402383, 1402480, 1402481, 1402482, 1402483, 1402580, 1402581, 1402582, 1402583, 1426185, 1426285, 1426385, 1426485, 1426585, 1430285, 1445301, 1445302, 1445303, 1445304, 1445650, 1445680, 1460101, 1460102, 1460103, 1460104, 1460106, 1460191, 1460192, 1460193, 1466201, 1466202, 1466203, 1466301, 1466302, 1466303, 1466304, 1466401, 1466402, 1466403, 1466404, 1466601, 1466602, 1466603, 1466604);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1198391, 0, 0, 37, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firemaw - in progress'),
(1198391, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firemaw - the zone into the fight'),
(1198392, 0, 0, 37, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firemaw - failed'),
(1198393, 0, 0, 37, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firemaw - done'),
(1198301, 0, 0, 15, 22539, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firemaw - Shadow Flame'),
(1198302, 0, 0, 15, 23339, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firemaw - Wing Buffet'),
(1198304, 0, 0, 15, 23341, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firemaw - Flame Buffet'),
(1460191, 0, 0, 37, 4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ebonroc - in progress'),
(1460191, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ebonroc - the zone into the fight'),
(1460192, 0, 0, 37, 4, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ebonroc - failed'),
(1460193, 0, 0, 37, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ebonroc - done'),
(1460101, 0, 0, 15, 22539, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ebonroc - Shadow Flame'),
(1460102, 0, 0, 15, 23339, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ebonroc - Wing Buffet'),
(1460104, 0, 0, 15, 23340, 32, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ebonroc - Shadow of Ebonroc'),
(1198191, 0, 0, 37, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamegor - in progress'),
(1198191, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamegor - the zone into the fight'),
(1198192, 0, 0, 37, 5, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamegor - failed'),
(1198193, 0, 0, 37, 5, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamegor - done'),
(1198101, 0, 0, 15, 22539, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamegor - Shadow Flame'),
(1198102, 0, 0, 15, 23339, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamegor - Wing Buffet'),
(1198107, 0, 0, 15, 23342, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamegor - Frenzy, with its emote'),
(1198107, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 1191, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamegor - "%s goes into a frenzy!"'),
(1201791, 0, 0, 37, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord - in progress'),
(1201791, 0, 1, 68, 4690001, 2, 12459, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his trash asleep (12459)'),
(1201791, 0, 2, 68, 4690001, 2, 13996, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his trash asleep (13996)'),
(1201791, 0, 3, 68, 4690001, 2, 12457, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his trash asleep (12457)'),
(1201791, 0, 4, 68, 4690001, 2, 12461, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his trash asleep (12461)'),
(1201791, 0, 5, 0, 1, 0, 0, 0, 0, 0, 0, 0, 469101, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his aggro line'),
(1201791, 0, 6, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord - the zone'),
(1201792, 0, 0, 37, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord - failed'),
(1201792, 0, 1, 68, 4690002, 2, 12459, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his trash awake (12459)'),
(1201792, 0, 2, 68, 4690002, 2, 13996, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his trash awake (13996)'),
(1201792, 0, 3, 68, 4690002, 2, 12457, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his trash awake (12457)'),
(1201792, 0, 4, 68, 4690002, 2, 12461, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his trash awake (12461)'),
(1201793, 0, 0, 37, 2, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord - done'),
(1201793, 0, 1, 68, 4690002, 2, 12459, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his trash awake (12459)'),
(1201793, 0, 2, 68, 4690002, 2, 13996, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his trash awake (13996)'),
(1201793, 0, 3, 68, 4690002, 2, 12457, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his trash awake (12457)'),
(1201793, 0, 4, 68, 4690002, 2, 12461, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his trash awake (12461)'),
(1201795, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord - the zone'),
(1201701, 0, 0, 15, 15284, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - Cleave'),
(1201702, 0, 0, 15, 23331, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - Blast Wave'),
(1201703, 0, 0, 15, 24573, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - Mortal Strike'),
(1201704, 0, 0, 15, 18670, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - Knock Away'),
(1201705, 0, 0, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -50, 0, 0, 0, 0, 'Broodlord Lashlayer - the hit player''s threat halved'),
(1246053, 0, 0, 15, 15284, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Wyrmguard - Cleave'),
(1246054, 0, 0, 15, 24375, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Wyrmguard - War Stomp'),
(1246055, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 0, 0, 0, 0, 'Death Talon Wyrmguard - calls for help'),
(1246153, 0, 0, 15, 15284, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Overseer - Cleave'),
(1246154, 0, 0, 15, 20623, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Overseer - Fire Blast at a random attacker'),
(1246711, 0, 0, 15, 22436, 32, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - Aura of Flames'),
(1246711, 0, 1, 68, 4690004, 2, 12463, 50, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - the pack''s Aura of Flames off (12463)'),
(1246711, 0, 2, 68, 4690004, 2, 12465, 50, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - the pack''s Aura of Flames off (12465)'),
(1246711, 0, 3, 68, 4690004, 2, 12464, 50, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - the pack''s Aura of Flames off (12464)'),
(1246712, 0, 0, 15, 22436, 32, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - Aura of Flames'),
(1246712, 0, 1, 68, 4690004, 2, 12463, 50, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - the pack''s Aura of Flames off (12463)'),
(1246712, 0, 2, 68, 4690004, 2, 12465, 50, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - the pack''s Aura of Flames off (12465)'),
(1246712, 0, 3, 68, 4690004, 2, 12464, 50, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - the pack''s Aura of Flames off (12464)'),
(1246713, 0, 0, 68, 4690004, 2, 12463, 50, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - the pack''s Aura of Flames off (12463)'),
(1246713, 0, 1, 68, 4690004, 2, 12465, 50, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - the pack''s Aura of Flames off (12465)'),
(1246713, 0, 2, 68, 4690004, 2, 12464, 50, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - the pack''s Aura of Flames off (12464)'),
(1246714, 0, 0, 74, 22436, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469105, 'Death Talon Captain - Aura of Flames, if gone'),
(1246714, 0, 1, 15, 22440, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - Commanding Shout'),
(1246715, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - at the player seen'),
(1246716, 0, 0, 68, 4690005, 2, 12463, 50, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - the pack''s Aura of Flames by distance (12463)'),
(1246716, 0, 1, 68, 4690005, 2, 12465, 50, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - the pack''s Aura of Flames by distance (12465)'),
(1246716, 0, 2, 68, 4690005, 2, 12464, 50, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - the pack''s Aura of Flames by distance (12464)'),
(1246721, 0, 0, 15, 15496, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - Cleave'),
(1246722, 0, 0, 15, 22440, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 9028005, 'Death Talon Captain - Commanding Shout'),
(1246723, 0, 0, 15, 25050, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - Mark of Flames at a random attacker'),
(1246724, 0, 0, 15, 22438, 2, 0, 0, 0, 0, 4, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - Mark of Detonation (the attacker casts it on itself)'),
(1246411, 0, 0, 15, 22428, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Seether - Frenzy, with its emote'),
(1246411, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 7797, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Seether - "goes into a killing frenzy!"'),
(1302002, 0, 0, 94, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - 30% health'),
(1302003, 0, 0, 37, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - failed'),
(1302003, 0, 1, 22, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - hostile'),
(1302003, 0, 2, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - up'),
(1302003, 0, 3, 4, 46, 512, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - immune to creatures'),
(1302003, 0, 4, 4, 147, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - no gossip, no quest'),
(1302003, 0, 5, 94, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - 30% health'),
(1302011, 0, 0, 37, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - in progress'),
(1302011, 0, 1, 15, 23513, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - Essence of the Red'),
(1302011, 0, 2, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - the zone into the fight'),
(1302012, 0, 0, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - done'),
(1302013, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 469107, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - "Forgive me, $n!..."'),
(1302014, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 469108, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - "Nefarius'' hate has made me stronger..."'),
(1302021, 0, 0, 15, 19983, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - Cleave'),
(1302022, 0, 0, 15, 23461, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - Flame Breath'),
(1302023, 0, 0, 15, 23462, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - Fire Nova'),
(1302024, 0, 0, 15, 15847, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - Tail Sweep'),
(1302026, 0, 0, 15, 23620, 2, 0, 0, 0, 0, 1, 14, 0, 0, 0, 0, 0, 0, 0, 0, 469118, 'Vaelastrasz - Burning Adrenaline (the tank, without it, casts it on itself)'),
(1243501, 0, 0, 37, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - done'),
(1243501, 0, 1, 39, 4690012, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the six bosses after him loaded'),
(1243502, 0, 0, 37, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - in progress'),
(1243502, 0, 1, 80, 1, 0, 0, 0, 232301, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - his entry door shut'),
(1243503, 0, 0, 37, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - failed'),
(1243503, 0, 1, 80, 0, 0, 0, 0, 232301, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - his entry door open'),
(1243501, 0, 2, 80, 0, 0, 0, 0, 232302, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - his exit door open'),
(1243501, 0, 3, 80, 0, 0, 0, 0, 232301, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - his entry door open'),
(1302011, 0, 3, 80, 1, 0, 0, 0, 232302, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - Razorgore''s exit door shut'),
(1302003, 0, 6, 80, 0, 0, 0, 0, 232302, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - Razorgore''s exit door open'),
(1302012, 0, 1, 80, 0, 0, 0, 0, 232302, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - Razorgore''s exit door open'),
(1302012, 0, 2, 80, 0, 0, 0, 0, 232300, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - his door open'),
(1201793, 0, 5, 80, 0, 0, 0, 0, 232297, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord Lashlayer - his door open'),
(1402091, 0, 0, 37, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - in progress'),
(1402092, 0, 0, 37, 6, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - failed'),
(1402093, 0, 0, 37, 6, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - done'),
(1402093, 0, 1, 80, 0, 0, 0, 0, 232299, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - his exit door open'),
(1255780, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grethok the Controller - gone, for a week'),
(1445680, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Guardsman - gone, for a week'),
(1302080, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz the Corrupt - gone, for a week'),
(1246780, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Captain - gone, for a week'),
(1246480, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Seether - gone, for a week'),
(1246380, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Flamescale - gone, for a week'),
(1246580, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Wyrmkin - gone, for a week'),
(1246880, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Hatcher - gone, for a week'),
(1245980, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Warlock - gone, for a week'),
(1246180, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Overseer - gone, for a week'),
(1245780, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Spellbinder - gone, for a week'),
(1246080, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Wyrmguard - gone, for a week'),
(1399680, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - gone, for a week'),
(1399681, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - gone, for a week'),
(1402280, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Red Whelp - gone, for a week'),
(1402281, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Red Whelp - gone, its own respawn time'),
(1402380, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Green Whelp - gone, for a week'),
(1402381, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Green Whelp - gone, its own respawn time'),
(1402480, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Blue Whelp - gone, for a week'),
(1402481, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Blue Whelp - gone, its own respawn time'),
(1402580, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Bronze Whelp - gone, for a week'),
(1402581, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Bronze Whelp - gone, its own respawn time'),
(1399682, 0, 0, 39, 4690013, 4690014, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - its work emote, one of the two'),
(1399683, 0, 0, 39, 4690013, 4690014, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - its work emote, one of the two'),
(1399684, 0, 0, 4, 46, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - not attackable (spawning)'),
(1243501, 0, 4, 68, 4690016, 2, 13996, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the Vael room''s technicians attackable again'),
(1243510, 0, 0, 15, 19632, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - Cleave'),
(1243511, 0, 0, 15, 24375, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - War Stomp'),
(1243512, 0, 0, 15, 22425, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - Arcane Volley (Fireball Volley)'),
(1243513, 0, 0, 15, 23023, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - Conflagration'),
(1243515, 0, 0, 15, 24776, 2, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - Summon Player at his victim'),
(1243502, 0, 2, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the zone into the fight'),
(1243502, 0, 3, 39, 4690017, 0, 0, 0, 14453, 250, 8, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the orb trigger''s channel cleared'),
(1243502, 0, 4, 68, 4690018, 2, 12557, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - Grethok pulled into the zone'),
(1255750, 0, 0, 37, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 329002, 'Grethok the Controller - Razorgore in progress (0 = 1) if not started'),
(1255750, 0, 1, 49, 1, 0, 0, 0, 12435, 250, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grethok the Controller - Razorgore into the zone'),
(1445650, 0, 0, 37, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 329002, 'Blackwing Guardsman - Razorgore in progress (0 = 1) if not started'),
(1445650, 0, 1, 49, 1, 0, 0, 0, 12435, 250, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Guardsman - Razorgore into the zone'),
(1243503, 0, 2, 39, 4690020, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the initial situation'),
(1243503, 0, 3, 39, 4690022, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the 30 eggs back'),
(1243503, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 469205, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - "I''m free! That device shall never torment me again!"'),
(1243516, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 469206, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - "If I fall into the abyss, I''ll take all of you mortals with me!"'),
(1243517, 0, 0, 39, 4690021, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the initial situation, 5 s on'),
(1445304, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - combat movement off'),
(1445304, 0, 1, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - melee off'),
(1445301, 0, 0, 39, 4690033, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 10469161, 'Orb trigger - the fight begun: the zone, the guards and Grethok, the first wave'),
(1445302, 0, 0, 39, 4690054, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 10469162, 'Orb trigger - a wave: the first add pop'),
(1445303, 0, 0, 39, 4690035, 0, 0, 0, 12435, 250, 8, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469158, 'Orb trigger - the possession loop, with Razorgore as target'),
(1243518, 0, 0, 68, 4690043, 5, 0, 0, 0, 0, 0, 0, 469182, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - every living player but a game master: Explosion'),
(1243518, 0, 1, 37, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - failed (0 = 2)'),
(1243518, 0, 2, 39, 4690053, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - up again where he fell, 2 s on, then the initial situation and the eggs'),
(1243518, 0, 3, 80, 0, 0, 0, 0, 232301, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - dead before 30 eggs: his entry door open (inst:640-650)'),
(1302001, 0, 0, 94, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - 30% health'),
(1302001, 0, 1, 114, 2, 1, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 469194, 'Vaelastrasz - created after the room''s event: no intro (2 = 1)'),
(1302001, 0, 2, 114, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - created, not respawned again (3 = 1)'),
(1302001, 0, 3, 39, 4690006, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - at rest'),
(1302004, 0, 0, 39, 4690008, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - Nefarius''s intro'),
(1302004, 0, 1, 114, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - the intro begun (2 = 1)'),
(1302025, 0, 0, 15, 23620, 2, 0, 0, 0, 21, 36, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469197, 'Vaelastrasz - Burning Adrenaline (a mana user without it casts it on itself)'),
(1201794, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord - the zone'),
(1201796, 0, 0, 114, 0, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord - his z, in hundredths (0)'),
(1201796, 0, 1, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469199, 'Broodlord - evades (z 448.60 or under, down the ramp)'),
(1201796, 0, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 469208, 0, 0, 0, 0, 0, 0, 0, 469199, 'Broodlord - the leash yell'),
(1198303, 0, 0, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -50, 0, 0, 0, 0, 'Firemaw - the hit player''s threat halved'),
(1460103, 0, 0, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -50, 0, 0, 0, 0, 'Ebonroc - the hit player''s threat halved'),
(1198103, 0, 0, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -50, 0, 0, 0, 0, 'Flamegor - the hit player''s threat halved'),
(1460106, 0, 0, 151, 3391, 0, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ebonroc - Thrash (3391) on himself, one roll in 3 per swing, before the swing'),
(1198106, 0, 0, 151, 3391, 0, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamegor - Thrash (3391) on himself, one roll in 3 per swing, before the swing'),
(1402001, 0, 0, 39, 4690119, 4690124, 0, 0, 0, 0, 0, 0, 20, 80, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the first breath: one in five Incinerate, else one of the other four'),
(1402010, 0, 0, 15, 23308, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Incinerate'),
(1402015, 0, 0, 15, 23308, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Incinerate'),
(1402011, 0, 0, 15, 23310, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Time Lapse'),
(1402016, 0, 0, 15, 23310, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Time Lapse'),
(1402012, 0, 0, 15, 23313, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Corrosive Acid'),
(1402017, 0, 0, 15, 23313, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Corrosive Acid'),
(1402013, 0, 0, 15, 23315, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Ignite Flesh'),
(1402018, 0, 0, 15, 23315, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Ignite Flesh'),
(1402014, 0, 0, 15, 23187, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Frost Burn'),
(1402019, 0, 0, 15, 23187, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Frost Burn'),
(1402020, 0, 0, 14, 22277, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the old vulnerability 22277 off'),
(1402020, 0, 1, 14, 22278, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the old vulnerability 22278 off'),
(1402020, 0, 2, 14, 22279, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the old vulnerability 22279 off'),
(1402020, 0, 3, 14, 22280, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the old vulnerability 22280 off'),
(1402020, 0, 4, 14, 22281, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the old vulnerability 22281 off'),
(1402020, 0, 5, 114, 2, 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the pick pool, five bits (2 = 31)'),
(1402020, 0, 6, 134, 2, 5, 3, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - one of the five schools (3 = the pick)'),
(1402020, 0, 7, 15, 22277, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 469192, 'Chromaggus - vulnerability 22277 on himself'),
(1402020, 0, 8, 15, 22278, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 533295, 'Chromaggus - vulnerability 22278 on himself'),
(1402020, 0, 9, 15, 22279, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 533296, 'Chromaggus - vulnerability 22279 on himself'),
(1402020, 0, 10, 15, 22280, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 533297, 'Chromaggus - vulnerability 22280 on himself'),
(1402020, 0, 11, 15, 22281, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 533298, 'Chromaggus - vulnerability 22281 on himself'),
(1402020, 0, 12, 0, 2, 0, 0, 0, 0, 0, 0, 8, 469209, 0, 0, 0, 0, 0, 0, 0, 469530, 'Chromaggus - "%s flinches as its skin shimmers."'),
(1402021, 0, 0, 15, 23128, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Frenzy, with its emote'),
(1402021, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 7797, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - "%s goes into a killing frenzy!"'),
(1402022, 0, 0, 15, 28747, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Enrage'),
(1402023, 0, 0, 39, 4690131, 4690156, 0, 0, 0, 0, 0, 0, 20, 80, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - one in five blue, else one of the other four'),
(1402024, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - at the player seen'),
(1402091, 0, 1, 4, 46, 33554946, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - awake'),
(1402091, 0, 2, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the zone into the fight'),
(1402002, 0, 0, 4, 46, 33554946, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - not selectable, spawning, immune to creatures (chrom:87)'),
(1402002, 0, 1, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - not engaged once (0 = 0)'),
(1402002, 0, 2, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the lever clock at 0 (1 = 0)'),
(1402002, 0, 3, 39, 4690159, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the door state of his flags'),
(1402003, 0, 0, 68, 4690160, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the red and mutated marks off'),
(1402003, 0, 1, 68, 4690161, 5, 0, 0, 0, 0, 0, 0, 469234, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - every player with the Chromatic Mutation dies (chrom:127-134)'),
(1402003, 0, 2, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the lever clock at 0 (1 = 0)'),
(1402003, 0, 3, 39, 4690159, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the door state of his flags'),
(1402093, 0, 2, 68, 4690160, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - dead: the marks off, no heal is retried'),
(1402025, 0, 0, 39, 4690163, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the door and the clock'),
(1402026, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 1, 0, 0, 0, -7379.223, -1002.1122, 477.0402, 3.7662, 0, 'Chromaggus - to point 1'),
(1402027, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 2, 0, 0, 0, -7484.609385, -1075.678101, 477.144623, 0.616172, 0, 'Chromaggus - to point 2'),
(1402028, 0, 0, 37, 6, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - failed (the JustReachedHome the C++ gets at home)'),
(1016201, 0, 0, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - friendly'),
(1016201, 0, 1, 28, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - sitting'),
(1016201, 0, 2, 4, 147, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - gossip'),
(1016201, 0, 3, 39, 4690170, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - phase 0'),
(1016201, 0, 4, 114, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - no drake killed (3 = 0)'),
(1016202, 0, 0, 39, 4690191, 4690196, 0, 0, 0, 0, 0, 0, 20, 80, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the first drake kind: one in five bronze, else one of the other four'),
(1016203, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - gone, for a week'),
(1016290, 0, 0, 4, 46, 33554432, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - not selectable'),
(1016210, 0, 0, 37, 7, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - in progress'),
(1016210, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the zone into the fight'),
(1016210, 0, 2, 80, 1, 0, 0, 0, 232298, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian''s door shut'),
(1016211, 0, 0, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - friendly'),
(1016211, 0, 1, 4, 46, 33554432, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - selectable'),
(1016211, 0, 2, 37, 7, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - failed'),
(1016211, 0, 3, 80, 0, 0, 0, 0, 232298, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian''s door open'),
(1016211, 0, 4, 68, 4690199, 0, 179804, 250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the drakonid bones within 250 yd gone'),
(1016211, 0, 5, 115, 1016260, 17, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 229241, 'Lord Victor Nefarius - the Scepter clock kept (17)'),
(1016211, 0, 6, 100, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - back in 10 s'),
(1016211, 0, 7, 18, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - gone, back in 10 s'),
(1016220, 0, 0, 10, 14263, 10000, 0, 0, 0, 0, 4, 16, 0, 4690200, -1, 4, -7599.32, -1191.72, 475.545, 5.0, 229216, 'bronze drakonid - at the opening, joining the fight'),
(1016220, 0, 1, 10, 14263, 10000, 0, 0, 0, 0, 4, 16, 0, 4690200, -1, 4, -7526.27, -1135.04, 473.445, 5.0, 229217, 'bronze drakonid - at the opening, joining the fight'),
(1016220, 0, 2, 10, 14261, 10000, 0, 0, 0, 0, 4, 16, 0, 4690200, -1, 4, -7599.32, -1191.72, 475.545, 5.0, 469251, 'blue drakonid - at the opening, joining the fight'),
(1016220, 0, 3, 10, 14261, 10000, 0, 0, 0, 0, 4, 16, 0, 4690200, -1, 4, -7526.27, -1135.04, 473.445, 5.0, 429070, 'blue drakonid - at the opening, joining the fight'),
(1016220, 0, 4, 10, 14264, 10000, 0, 0, 0, 0, 4, 16, 0, 4690200, -1, 4, -7599.32, -1191.72, 475.545, 5.0, 289318, 'red drakonid - at the opening, joining the fight'),
(1016220, 0, 5, 10, 14264, 10000, 0, 0, 0, 0, 4, 16, 0, 4690200, -1, 4, -7526.27, -1135.04, 473.445, 5.0, 429072, 'red drakonid - at the opening, joining the fight'),
(1016220, 0, 6, 10, 14262, 10000, 0, 0, 0, 0, 4, 16, 0, 4690200, -1, 4, -7599.32, -1191.72, 475.545, 5.0, 469255, 'green drakonid - at the opening, joining the fight'),
(1016220, 0, 7, 10, 14262, 10000, 0, 0, 0, 0, 4, 16, 0, 4690200, -1, 4, -7526.27, -1135.04, 473.445, 5.0, 429074, 'green drakonid - at the opening, joining the fight'),
(1016220, 0, 8, 10, 14265, 10000, 0, 0, 0, 0, 4, 16, 0, 4690200, -1, 4, -7599.32, -1191.72, 475.545, 5.0, 329123, 'black drakonid - at the opening, joining the fight'),
(1016220, 0, 9, 10, 14265, 10000, 0, 0, 0, 0, 4, 16, 0, 4690200, -1, 4, -7526.27, -1135.04, 473.445, 5.0, 429076, 'black drakonid - at the opening, joining the fight'),
(1016221, 0, 0, 10, 14302, 10000, 0, 0, 0, 0, 4, 16, 0, 4690200, -1, 4, -7599.32, -1191.72, 475.545, 5.0, 0, 'Chromatic Drakonid - at the opening, joining the fight'),
(1016221, 0, 1, 10, 14302, 10000, 0, 0, 0, 0, 4, 16, 0, 4690200, -1, 4, -7526.27, -1135.04, 473.445, 5.0, 0, 'Chromatic Drakonid - at the opening, joining the fight'),
(1016230, 0, 0, 15, 22677, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - Shadow Bolt'),
(1016231, 0, 0, 15, 22665, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - Shadow Bolt Volley'),
(1016232, 0, 0, 15, 22678, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - Fear'),
(1016233, 0, 0, 15, 22666, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - Silence'),
(1016229, 0, 0, 107, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the scratch slot 0 cleared'),
(1016229, 0, 1, 107, 0, 0, 0, 0, 1, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469263, 'Lord Victor Nefarius - a player still charmed copied to slot 0'),
(1016229, 0, 2, 98, 3, 1, 0, 0, 1, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469261, 'Lord Victor Nefarius - the threat on a charmed player without Shadow Command set back (slot 1)'),
(1016229, 0, 3, 39, 4690904, 0, 0, 0, 1, 0, 31, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469261, 'Lord Victor Nefarius - rooted again after a give-back'),
(1016229, 0, 4, 107, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the charmed slot 1 cleared'),
(1016229, 0, 5, 107, 1, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the player still charmed back in slot 1'),
(1016234, 0, 0, 107, 1, 0, 0, 0, 0, 0, 5, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - a random one but the top remembered (slot 1)'),
(1016234, 0, 1, 98, 0, 1, 0, 0, 1, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - its threat kept (slot 1)'),
(1016234, 0, 2, 15, 22667, 32, 0, 0, 1, 0, 31, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - Shadow Command'),
(1016240, 0, 0, 39, 4690216, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the smoke, then the jump'),
(1426385, 0, 0, 114, 3, 1, 1, 0, 0, 0, 32, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - one more drake killed (3 + 1)'),
(1426185, 0, 0, 114, 3, 1, 1, 0, 0, 0, 32, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - one more drake killed (3 + 1)'),
(1426485, 0, 0, 114, 3, 1, 1, 0, 0, 0, 32, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - one more drake killed (3 + 1)'),
(1426285, 0, 0, 114, 3, 1, 1, 0, 0, 0, 32, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - one more drake killed (3 + 1)'),
(1426585, 0, 0, 114, 3, 1, 1, 0, 0, 0, 32, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - one more drake killed (3 + 1)'),
(1430285, 0, 0, 114, 3, 1, 1, 0, 0, 0, 32, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - one more drake killed (3 + 1)'),
(1016250, 0, 0, 39, 4690220, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the hand-off to Nefarian'),
(1016251, 0, 0, 39, 4690217, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - phase 2'),
(1016260, 0, 0, 39, 4690221, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 469266, 'Lord Victor Nefarius - the next taunt'),
(1016260, 0, 1, 39, 4690222, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 469267, 'Lord Victor Nefarius - the run failed'),
(1016261, 0, 0, 115, 1016260, 17, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the clock left (17)'),
(1016262, 0, 0, 39, 4690224, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the Scepter run begins'),
(1016263, 0, 0, 39, 4690224, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the Scepter run begins'),
(1016204, 0, 0, 115, 1016260, 17, 0, 0, 0, 0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 0, 'the Scepter run - the clock from slot 17'),
(1016204, 0, 1, 115, 1016261, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 'the Scepter run - the clock kept every update'),
(1158340, 0, 0, 3, 0, 4692, 0, 2, 0, 0, 0, 0, 2, 0, 0, 0, -7495.964, -1252.402, 476.795, 0, 0, 'Nefarian - to the second point'),
(1158341, 0, 0, 113, 4690226, 100, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - stage 1, 100 ms on'),
(1158322, 0, 0, 15, 22539, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Shadow Flame'),
(1158323, 0, 0, 15, 22686, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Bellowing Roar'),
(1158324, 0, 0, 15, 22687, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Veil of Shadow'),
(1158325, 0, 0, 15, 20691, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Cleave'),
(1158326, 0, 0, 15, 23364, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Tail Lash'),
(1158305, 0, 0, 114, 2, 511, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - nine classes free (2 = 511)'),
(1158305, 0, 1, 151, 10610, 2, 5, 3, 0, 0, 0, 0, 469285, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Windfury Totem (10610) on himself one swing in five after the swing, with the totem aura on him'),
(1158305, 0, 2, 113, 4690228, 100, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - stage 0, 100 ms on'),
(1158305, 0, 3, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - phase 2: the flight, no fight timer counts (nef:102 b_TransitionDone = false)'),
(1158301, 0, 0, 37, 7, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - failed'),
(1158301, 0, 1, 33, 0, 0, 0, 0, 0, 0, 32, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Victor Nefarius - evades'),
(1158301, 0, 2, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - gone'),
(1158302, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 9971, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - "Defeat... my... minions..."'),
(1158302, 0, 1, 68, 4690229, 5, 0, 0, 0, 0, 0, 4, 469291, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - a player with the Scepter quest incomplete'),
(1158302, 0, 2, 39, 4690230, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the Scepter run - the result'),
(1158302, 0, 3, 37, 7, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - done'),
(1158302, 0, 4, 80, 0, 0, 0, 0, 232298, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian''s door open'),
(1158302, 0, 5, 18, 0, 604800, 0, 0, 0, 0, 32, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - gone, for a week'),
(1158303, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 9972, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - "I have prepared a special surprise for you..."'),
(1158304, 0, 0, 39, 4690100, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the bones rise'),
(1158320, 0, 0, 39, 4690252, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - a class call'),
(1158310, 0, 0, 68, 4690254, 5, 0, 0, 0, 0, 0, 4, 10469465, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every mage with the call'),
(1466201, 0, 0, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted totem - rooted'),
(1466201, 0, 1, 74, 23198, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted totem - avoidance'),
(1466202, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted totem - the zone into the fight'),
(1466203, 0, 0, 74, 11311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Fire Nova Totem - Fire Nova'),
(1466203, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Fire Nova Totem - gone'),
(1466301, 0, 0, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted totem - rooted'),
(1466301, 0, 1, 74, 23198, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted totem - avoidance'),
(1466302, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted totem - the zone into the fight'),
(1466303, 0, 0, 68, 4690255, 2, 11583, 55, 0, 0, 0, 4, 469468, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 11583 within 40 yd, without it'),
(1466303, 0, 1, 68, 4690255, 2, 14605, 55, 0, 0, 0, 4, 469468, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14605 within 40 yd, without it'),
(1466303, 0, 2, 68, 4690255, 2, 14263, 55, 0, 0, 0, 4, 469468, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14263 within 40 yd, without it'),
(1466303, 0, 3, 68, 4690255, 2, 14261, 55, 0, 0, 0, 4, 469468, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14261 within 40 yd, without it'),
(1466303, 0, 4, 68, 4690255, 2, 14264, 55, 0, 0, 0, 4, 469468, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14264 within 40 yd, without it'),
(1466303, 0, 5, 68, 4690255, 2, 14262, 55, 0, 0, 0, 4, 469468, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14262 within 40 yd, without it'),
(1466303, 0, 6, 68, 4690255, 2, 14265, 55, 0, 0, 0, 4, 469468, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14265 within 40 yd, without it'),
(1466303, 0, 7, 68, 4690255, 2, 14302, 55, 0, 0, 0, 4, 469468, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14302 within 40 yd, without it'),
(1466303, 0, 8, 68, 4690258, 2, 11583, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 11583 beyond 40 yd, off'),
(1466303, 0, 9, 68, 4690258, 2, 14605, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14605 beyond 40 yd, off'),
(1466303, 0, 10, 68, 4690258, 2, 14263, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14263 beyond 40 yd, off'),
(1466303, 0, 11, 68, 4690258, 2, 14261, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14261 beyond 40 yd, off'),
(1466303, 0, 12, 68, 4690258, 2, 14264, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14264 beyond 40 yd, off'),
(1466303, 0, 13, 68, 4690258, 2, 14262, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14262 beyond 40 yd, off'),
(1466303, 0, 14, 68, 4690258, 2, 14265, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14265 beyond 40 yd, off'),
(1466303, 0, 15, 68, 4690258, 2, 14302, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14302 beyond 40 yd, off'),
(1466304, 0, 0, 68, 4690258, 2, 11583, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 11583, off'),
(1466304, 0, 1, 68, 4690258, 2, 14605, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14605, off'),
(1466304, 0, 2, 68, 4690258, 2, 14263, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14263, off'),
(1466304, 0, 3, 68, 4690258, 2, 14261, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14261, off'),
(1466304, 0, 4, 68, 4690258, 2, 14264, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14264, off'),
(1466304, 0, 5, 68, 4690258, 2, 14262, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14262, off'),
(1466304, 0, 6, 68, 4690258, 2, 14265, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14265, off'),
(1466304, 0, 7, 68, 4690258, 2, 14302, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Stoneskin Totem - the creature 14302, off'),
(1466401, 0, 0, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted totem - rooted'),
(1466401, 0, 1, 74, 23198, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted totem - avoidance'),
(1466402, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted totem - the zone into the fight'),
(1466403, 0, 0, 68, 4690256, 2, 11583, 55, 0, 0, 0, 4, 469472, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 11583 within 40 yd, without it'),
(1466403, 0, 1, 68, 4690256, 2, 14605, 55, 0, 0, 0, 4, 469472, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14605 within 40 yd, without it'),
(1466403, 0, 2, 68, 4690256, 2, 14263, 55, 0, 0, 0, 4, 469472, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14263 within 40 yd, without it'),
(1466403, 0, 3, 68, 4690256, 2, 14261, 55, 0, 0, 0, 4, 469472, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14261 within 40 yd, without it'),
(1466403, 0, 4, 68, 4690256, 2, 14264, 55, 0, 0, 0, 4, 469472, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14264 within 40 yd, without it'),
(1466403, 0, 5, 68, 4690256, 2, 14262, 55, 0, 0, 0, 4, 469472, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14262 within 40 yd, without it'),
(1466403, 0, 6, 68, 4690256, 2, 14265, 55, 0, 0, 0, 4, 469472, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14265 within 40 yd, without it'),
(1466403, 0, 7, 68, 4690256, 2, 14302, 55, 0, 0, 0, 4, 469472, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14302 within 40 yd, without it'),
(1466403, 0, 8, 68, 4690259, 2, 11583, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 11583 beyond 40 yd, off'),
(1466403, 0, 9, 68, 4690259, 2, 14605, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14605 beyond 40 yd, off'),
(1466403, 0, 10, 68, 4690259, 2, 14263, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14263 beyond 40 yd, off'),
(1466403, 0, 11, 68, 4690259, 2, 14261, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14261 beyond 40 yd, off'),
(1466403, 0, 12, 68, 4690259, 2, 14264, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14264 beyond 40 yd, off'),
(1466403, 0, 13, 68, 4690259, 2, 14262, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14262 beyond 40 yd, off'),
(1466403, 0, 14, 68, 4690259, 2, 14265, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14265 beyond 40 yd, off'),
(1466403, 0, 15, 68, 4690259, 2, 14302, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14302 beyond 40 yd, off'),
(1466404, 0, 0, 68, 4690259, 2, 11583, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 11583, off'),
(1466404, 0, 1, 68, 4690259, 2, 14605, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14605, off'),
(1466404, 0, 2, 68, 4690259, 2, 14263, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14263, off'),
(1466404, 0, 3, 68, 4690259, 2, 14261, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14261, off'),
(1466404, 0, 4, 68, 4690259, 2, 14264, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14264, off'),
(1466404, 0, 5, 68, 4690259, 2, 14262, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14262, off'),
(1466404, 0, 6, 68, 4690259, 2, 14265, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14265, off'),
(1466404, 0, 7, 68, 4690259, 2, 14302, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Healing Stream Totem - the creature 14302, off'),
(1466601, 0, 0, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted totem - rooted'),
(1466601, 0, 1, 74, 23198, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted totem - avoidance'),
(1466602, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted totem - the zone into the fight'),
(1466603, 0, 0, 68, 4690257, 2, 11583, 55, 0, 0, 0, 4, 469474, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 11583 within 40 yd, without it'),
(1466603, 0, 1, 68, 4690257, 2, 14605, 55, 0, 0, 0, 4, 469474, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14605 within 40 yd, without it'),
(1466603, 0, 2, 68, 4690257, 2, 14263, 55, 0, 0, 0, 4, 469474, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14263 within 40 yd, without it'),
(1466603, 0, 3, 68, 4690257, 2, 14261, 55, 0, 0, 0, 4, 469474, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14261 within 40 yd, without it'),
(1466603, 0, 4, 68, 4690257, 2, 14264, 55, 0, 0, 0, 4, 469474, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14264 within 40 yd, without it'),
(1466603, 0, 5, 68, 4690257, 2, 14262, 55, 0, 0, 0, 4, 469474, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14262 within 40 yd, without it'),
(1466603, 0, 6, 68, 4690257, 2, 14265, 55, 0, 0, 0, 4, 469474, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14265 within 40 yd, without it'),
(1466603, 0, 7, 68, 4690257, 2, 14302, 55, 0, 0, 0, 4, 469474, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14302 within 40 yd, without it'),
(1466603, 0, 8, 68, 4690260, 2, 11583, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 11583 beyond 40 yd, off'),
(1466603, 0, 9, 68, 4690260, 2, 14605, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14605 beyond 40 yd, off'),
(1466603, 0, 10, 68, 4690260, 2, 14263, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14263 beyond 40 yd, off'),
(1466603, 0, 11, 68, 4690260, 2, 14261, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14261 beyond 40 yd, off'),
(1466603, 0, 12, 68, 4690260, 2, 14264, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14264 beyond 40 yd, off'),
(1466603, 0, 13, 68, 4690260, 2, 14262, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14262 beyond 40 yd, off'),
(1466603, 0, 14, 68, 4690260, 2, 14265, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14265 beyond 40 yd, off'),
(1466603, 0, 15, 68, 4690260, 2, 14302, 55, 0, 0, 0, 4, 469470, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14302 beyond 40 yd, off'),
(1466604, 0, 0, 68, 4690260, 2, 11583, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 11583, off'),
(1466604, 0, 1, 68, 4690260, 2, 14605, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14605, off'),
(1466604, 0, 2, 68, 4690260, 2, 14263, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14263, off'),
(1466604, 0, 3, 68, 4690260, 2, 14261, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14261, off'),
(1466604, 0, 4, 68, 4690260, 2, 14264, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14264, off'),
(1466604, 0, 5, 68, 4690260, 2, 14262, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14262, off'),
(1466604, 0, 6, 68, 4690260, 2, 14265, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14265, off'),
(1466604, 0, 7, 68, 4690260, 2, 14302, 55, 0, 0, 0, 4, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Windfury Totem - the creature 14302, off'),
(1246051, 0, 0, 39, 4690261, 4690271, 0, 0, 0, 0, 0, 0, 20, 80, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - the brood power: one in five the first, else one of the other four'),
(1246051, 0, 1, 39, 4690266, 4690272, 0, 0, 0, 0, 0, 0, 20, 80, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - the vulnerability: one in five the first, else one of the other four'),
(1246052, 0, 0, 74, 22285, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469476, 'Death Talon - the brood power 22285, if gone'),
(1246052, 0, 1, 74, 22287, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 469479, 'Death Talon - the brood power 22287, if gone'),
(1246052, 0, 2, 74, 22286, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 469482, 'Death Talon - the brood power 22286, if gone'),
(1246052, 0, 3, 74, 22283, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 469485, 'Death Talon - the brood power 22283, if gone'),
(1246052, 0, 4, 74, 22288, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 469488, 'Death Talon - the brood power 22288, if gone'),
(1246052, 0, 5, 74, 22277, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469490, 'Death Talon - the vulnerability 22277, if gone'),
(1246052, 0, 6, 74, 22278, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469493, 'Death Talon - the vulnerability 22278, if gone'),
(1246052, 0, 7, 74, 22279, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469496, 'Death Talon - the vulnerability 22279, if gone'),
(1246052, 0, 8, 74, 22280, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469499, 'Death Talon - the vulnerability 22280, if gone'),
(1246052, 0, 9, 74, 22281, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469502, 'Death Talon - the vulnerability 22281, if gone'),
(1246056, 0, 0, 74, 22285, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469476, 'Death Talon - the brood power 22285, if gone'),
(1246056, 0, 1, 74, 22287, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 469479, 'Death Talon - the brood power 22287, if gone'),
(1246056, 0, 2, 74, 22286, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 469482, 'Death Talon - the brood power 22286, if gone'),
(1246056, 0, 3, 74, 22283, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 469485, 'Death Talon - the brood power 22283, if gone'),
(1246056, 0, 4, 74, 22288, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 469488, 'Death Talon - the brood power 22288, if gone'),
(1246056, 0, 5, 74, 22277, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469490, 'Death Talon - the vulnerability 22277, if gone'),
(1246056, 0, 6, 74, 22278, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469493, 'Death Talon - the vulnerability 22278, if gone'),
(1246056, 0, 7, 74, 22279, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469496, 'Death Talon - the vulnerability 22279, if gone'),
(1246056, 0, 8, 74, 22280, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469499, 'Death Talon - the vulnerability 22280, if gone'),
(1246056, 0, 9, 74, 22281, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469502, 'Death Talon - the vulnerability 22281, if gone'),
(1246151, 0, 0, 39, 4690266, 4690272, 0, 0, 0, 0, 0, 0, 20, 80, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - the vulnerability: one in five the first, else one of the other four'),
(1246152, 0, 0, 74, 22277, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469490, 'Death Talon - the vulnerability 22277, if gone'),
(1246152, 0, 1, 74, 22278, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469493, 'Death Talon - the vulnerability 22278, if gone'),
(1246152, 0, 2, 74, 22279, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469496, 'Death Talon - the vulnerability 22279, if gone'),
(1246152, 0, 3, 74, 22280, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469499, 'Death Talon - the vulnerability 22280, if gone'),
(1246152, 0, 4, 74, 22281, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469502, 'Death Talon - the vulnerability 22281, if gone'),
(1246156, 0, 0, 74, 22277, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469490, 'Death Talon - the vulnerability 22277, if gone'),
(1246156, 0, 1, 74, 22278, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469493, 'Death Talon - the vulnerability 22278, if gone'),
(1246156, 0, 2, 74, 22279, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469496, 'Death Talon - the vulnerability 22279, if gone'),
(1246156, 0, 3, 74, 22280, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469499, 'Death Talon - the vulnerability 22280, if gone'),
(1246156, 0, 4, 74, 22281, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10469502, 'Death Talon - the vulnerability 22281, if gone'),
(1246413, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Seether - engaged (0 = 1)'),
(1246413, 0, 1, 115, 1246412, 5000, 0, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Seether - Flame Buffet armed (5-10 s)'),
(1246412, 0, 0, 15, 22433, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Seether - Flame Buffet'),
(1246414, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Seether - not engaged (0 = 0)'),
(1246415, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Seether - not engaged (0 = 0)'),
(1399688, 0, 0, 153, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - joins pool 1'),
(1399688, 0, 1, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - the bottle not due (1 = 0)'),
(1399688, 0, 2, 115, 1399691, 2000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - the bottle due in 2 s'),
(1399689, 0, 0, 153, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - leaves pool 1'),
(1399690, 0, 0, 153, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - leaves pool 1'),
(1399691, 0, 0, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - the bottle due (1 = 1)'),
(1399692, 0, 0, 114, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - a Vael-room one (2 = 1)'),
(1399692, 0, 1, 112, 0, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - no aggro by sight (its distance and call for help kept)'),
(1399692, 0, 2, 115, 1399693, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - its z read every update'),
(1399693, 0, 0, 114, 0, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - its z, in hundredths (0)'),
(1399693, 0, 1, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469507, 'Blackwing Technician - at z 430 or above: gone, for a week'),
(1399685, 0, 0, 15, 22334, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 531603, 'Blackwing Technician - Bomb at its victim (the bottle not due)'),
(1399685, 0, 1, 15, 22335, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 531082, 'Blackwing Technician - Bottle of Poison (due; a failed cast or a not-due update ends the script here)'),
(1399685, 0, 2, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - the bottle not due (1 = 0)'),
(1399685, 0, 3, 115, 1399691, 3500, 0, 6000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - the next bottle due in 3.5-6 s'),
(1402282, 0, 0, 39, 4690282, 4690283, 4690284, 4690285, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Red Whelp - the colour, one of four'),
(1402283, 0, 0, 74, 7942, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469517, 'Corrupted Red Whelp - the immunity 7942 again (it is 14022)'),
(1402283, 0, 1, 74, 7941, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469518, 'Corrupted Red Whelp - the immunity 7941 again (it is 14023)'),
(1402283, 0, 2, 74, 7940, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469519, 'Corrupted Red Whelp - the immunity 7940 again (it is 14024)'),
(1402283, 0, 3, 74, 33020, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469520, 'Corrupted Red Whelp - the immunity 33020 again (it is 14025)'),
(1402382, 0, 0, 39, 4690282, 4690283, 4690284, 4690285, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Green Whelp - the colour, one of four'),
(1402383, 0, 0, 74, 7942, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469517, 'Corrupted Green Whelp - the immunity 7942 again (it is 14022)'),
(1402383, 0, 1, 74, 7941, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469518, 'Corrupted Green Whelp - the immunity 7941 again (it is 14023)'),
(1402383, 0, 2, 74, 7940, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469519, 'Corrupted Green Whelp - the immunity 7940 again (it is 14024)'),
(1402383, 0, 3, 74, 33020, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469520, 'Corrupted Green Whelp - the immunity 33020 again (it is 14025)'),
(1402482, 0, 0, 39, 4690282, 4690283, 4690284, 4690285, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Blue Whelp - the colour, one of four'),
(1402483, 0, 0, 74, 7942, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469517, 'Corrupted Blue Whelp - the immunity 7942 again (it is 14022)'),
(1402483, 0, 1, 74, 7941, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469518, 'Corrupted Blue Whelp - the immunity 7941 again (it is 14023)'),
(1402483, 0, 2, 74, 7940, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469519, 'Corrupted Blue Whelp - the immunity 7940 again (it is 14024)'),
(1402483, 0, 3, 74, 33020, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469520, 'Corrupted Blue Whelp - the immunity 33020 again (it is 14025)'),
(1402582, 0, 0, 39, 4690282, 4690283, 4690284, 4690285, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Bronze Whelp - the colour, one of four'),
(1402583, 0, 0, 74, 7942, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469517, 'Corrupted Bronze Whelp - the immunity 7942 again (it is 14022)'),
(1402583, 0, 1, 74, 7941, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469518, 'Corrupted Bronze Whelp - the immunity 7941 again (it is 14023)'),
(1402583, 0, 2, 74, 7940, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469519, 'Corrupted Bronze Whelp - the immunity 7940 again (it is 14024)'),
(1402583, 0, 3, 74, 33020, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469520, 'Corrupted Bronze Whelp - the immunity 33020 again (it is 14025)');

DELETE FROM `generic_scripts` WHERE `id` BETWEEN 4690000 AND 4699999;
DELETE FROM `areatrigger_generic_script` WHERE `script_id` BETWEEN 4690000 AND 4699999;
DELETE FROM `aura_event_script` WHERE `script_id` BETWEEN 4690000 AND 4699999;
DELETE FROM `gameobject_use_generic_script` WHERE `script_id` BETWEEN 4690000 AND 4699999;
DELETE FROM `instance_hook_script` WHERE `script_id` BETWEEN 4690000 AND 4699999;
DELETE FROM `map_player_script` WHERE `script_id` BETWEEN 4690000 AND 4699999;
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4690001, 0, 0, 4, 46, 33554946, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord''s trash - put to sleep'),
(4690002, 0, 0, 4, 46, 33554946, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodlord''s trash - awake'),
(4690003, 0, 0, 37, 8, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vael room - its event done (8 = 3): the technicians run'),
(4690004, 0, 0, 14, 22436, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon pack - Aura of Flames off'),
(4690005, 0, 0, 74, 22436, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10469100, 'Death Talon pack - Aura of Flames, within 15 yd of the Captain'),
(4690005, 0, 1, 14, 22436, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 189005, 'Death Talon pack - Aura of Flames off, farther than 15 yd'),
(4690009, 10, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 469104, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - "I beg you, mortals - FLEE!..."'),
(4690009, 26, 1, 0, 1, 0, 0, 0, 0, 0, 0, 16, 469105, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - "FLAME! DEATH! DESTRUCTION!..."'),
(4690010, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bone Construct - the zone into the fight'),
(4690011, 0, 0, 10, 14605, 10000, 0, 0, 0, 0, 0, 16, 262144, 4690010, -1, 4, 0, 0, 0, 0, 0, 'Drakonid Bones - a Bone Construct where they lie, gone 10 s out of combat'),
(4690011, 0, 1, 81, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Drakonid Bones - gone'),
(4690100, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 9883, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - "Impossible! Rise my minions! Serve your master once more!"'),
(4690100, 0, 1, 68, 4690011, 0, 179804, 200, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - each drakonid''s bones within 200 yd rise'),
(4690012, 0, 0, 91, 84512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 349003, 'Blackwing Lair - Vaelastrasz loaded unless done (1 = 3)'),
(4690012, 0, 1, 91, 84387, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230090, 'Blackwing Lair - Broodlord Lashlayer loaded unless done (2 = 3)'),
(4690012, 0, 2, 91, 84572, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 229251, 'Blackwing Lair - Firemaw loaded unless done (3 = 3)'),
(4690012, 0, 3, 91, 85780, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230064, 'Blackwing Lair - Ebonroc loaded unless done (4 = 3)'),
(4690012, 0, 4, 91, 85783, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3705, 'Blackwing Lair - Flamegor loaded unless done (5 = 3)'),
(4690012, 0, 5, 91, 85784, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 229237, 'Blackwing Lair - Chromaggus loaded unless done (6 = 3)'),
(4690013, 1, 0, 1, 133, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - its work emote, 1 s on'),
(4690014, 3, 0, 1, 133, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Technician - its work emote, 3 s on'),
(4690015, 0, 0, 3, 0, 0, 5, 2, 0, 0, 0, 16, 469, 0, 0, 0, -7608.0, -888.0, 432.0, 0, 531310, 'Blackwing Technician - runs up the passage out of Vaelastrasz''s room (a marked one)'),
(4690003, 0, 1, 68, 4690015, 2, 13996, 1000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vael room - the room''s technicians run'),
(4690016, 0, 0, 4, 46, 2, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 531310, 'Blackwing Technician - Razorgore done: attackable again (a marked one)'),
(4690017, 0, 0, 2, 20, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - its channel object low cleared'),
(4690017, 0, 1, 2, 21, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - its channel object high cleared'),
(4690017, 0, 2, 2, 144, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - its channel spell cleared'),
(4690018, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the zone into the fight'),
(4690019, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grethok - the zone into the fight'),
(4690019, 0, 1, 2, 144, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grethok - his channel spell cleared (raz:603)'),
(4690021, 5, 0, 39, 4690020, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the initial situation, 5 s on (raz:110, the init timer)'),
(4690024, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 469201, 469202, 469203, 0, 0, 0, 0, 0, 0, 'Razorgore - one of the three egg yells'),
(4690025, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - every aura off (the eggs are done)'),
(4690025, 0, 1, 94, 450000, 6, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - his maximum health 450000'),
(4690025, 0, 2, 15, 23040, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - Warming Flames'),
(4690023, 0, 0, 37, 10, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg - one more broken (10)'),
(4690023, 0, 1, 39, 4690026, 0, 0, 0, 14453, 250, 8, 22, 100, 0, 0, 0, 0, 0, 0, 0, 469148, 'Razorgore''s egg - the 30th: the phase switch (before the egg slot is written)'),
(4690023, 0, 2, 37, 11, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469147, 'Razorgore''s egg - the 30th: the egg slot done (11 = 3)'),
(4690023, 0, 3, 0, 2, 0, 0, 0, 0, 0, 0, 17, 469200, 0, 0, 0, 0, 0, 0, 0, 469149, 'Razorgore - "%s casts Destroy Egg"'),
(4690023, 0, 4, 39, 4690024, 0, 0, 0, 0, 0, 0, 21, 50, 0, 0, 0, 0, 0, 0, 0, 469149, 'Razorgore''s egg - half the time, one of three yells'),
(4690023, 0, 5, 39, 4690025, 0, 0, 0, 0, 0, 0, 21, 100, 0, 0, 0, 0, 0, 0, 0, 469151, 'Razorgore''s egg - the eggs are done: Warming Flames'),
(4690023, 0, 6, 41, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg - gone'),
(4690022, 0, 0, 82, 232228, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232228 - back'),
(4690022, 0, 1, 82, 232229, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232229 - back'),
(4690022, 0, 2, 82, 232230, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232230 - back'),
(4690022, 0, 3, 82, 232231, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232231 - back'),
(4690022, 0, 4, 82, 232232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232232 - back'),
(4690022, 0, 5, 82, 232233, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232233 - back'),
(4690022, 0, 6, 82, 232234, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232234 - back'),
(4690022, 0, 7, 82, 232235, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232235 - back'),
(4690022, 0, 8, 82, 232236, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232236 - back'),
(4690022, 0, 9, 82, 232237, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232237 - back'),
(4690022, 0, 10, 82, 232238, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232238 - back'),
(4690022, 0, 11, 82, 232239, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232239 - back'),
(4690022, 0, 12, 82, 232240, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232240 - back'),
(4690022, 0, 13, 82, 232241, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232241 - back'),
(4690022, 0, 14, 82, 232242, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232242 - back'),
(4690022, 0, 15, 82, 232243, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232243 - back'),
(4690022, 0, 16, 82, 232244, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232244 - back'),
(4690022, 0, 17, 82, 232245, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232245 - back'),
(4690022, 0, 18, 82, 232246, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232246 - back'),
(4690022, 0, 19, 82, 232247, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232247 - back'),
(4690022, 0, 20, 82, 232248, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232248 - back'),
(4690022, 0, 21, 82, 232249, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232249 - back'),
(4690022, 0, 22, 82, 232250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232250 - back'),
(4690022, 0, 23, 82, 232251, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232251 - back'),
(4690022, 0, 24, 82, 232252, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232252 - back'),
(4690022, 0, 25, 82, 232253, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232253 - back'),
(4690022, 0, 26, 82, 232254, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232254 - back'),
(4690022, 0, 27, 82, 232255, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232255 - back'),
(4690022, 0, 28, 82, 232256, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232256 - back'),
(4690022, 0, 29, 82, 232257, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s egg 232257 - back'),
(4690022, 0, 30, 37, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s eggs - the count back to 0 (10)'),
(4690022, 0, 31, 37, 11, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore''s eggs - the egg slot failed (11 = 2)'),
(4690029, 0, 0, 39, 4690030, 0, 0, 0, 12435, 250, 8, 17, 100, 0, 0, 0, 0, 0, 0, 0, 469155, 'Orb of Domination - the user and Razorgore checked, the possession started'),
(4690030, 0, 0, 15, 23958, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The user - Mind Exhaustion'),
(4690030, 0, 1, 15, 19832, 2, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The user - Razorgore possessed'),
(4690030, 0, 2, 39, 4690031, 0, 0, 0, 0, 0, 0, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - threat on the orb trigger'),
(4690030, 0, 3, 39, 4690050, 0, 0, 0, 14453, 250, 8, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'The orb trigger - its possessor remembered'),
(4690030, 0, 4, 39, 4690032, 0, 0, 0, 14453, 250, 8, 19, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'The orb trigger - its channel to Razorgore'),
(4690031, 0, 0, 75, 100, 0, 0, 0, 14453, 250, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - 100 threat on the orb trigger'),
(4690050, 0, 0, 107, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The orb trigger - the possessor remembered'),
(4690032, 0, 0, 2, 20, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The orb trigger - its channel object Razorgore'),
(4690032, 0, 1, 2, 144, 23014, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The orb trigger - its channel spell 23014'),
(4690034, 0, 0, 115, 1445301, 100, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - the fight-begun tick armed'),
(4690034, 0, 1, 115, 1445303, 100, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - the possession tick armed'),
(4690033, 0, 0, 114, 1, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - the fight-begun mark set'),
(4690033, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - the zone into the fight'),
(4690033, 0, 2, 68, 4690018, 2, 12435, 150, 0, 0, 0, 16, 117, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - Razorgore pulled in'),
(4690033, 0, 3, 68, 4690018, 2, 14456, 150, 0, 0, 0, 16, 117, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - the guards pulled in'),
(4690033, 0, 4, 68, 4690019, 2, 12557, 150, 0, 0, 0, 16, 117, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - Grethok pulled in, his channel spell cleared'),
(4690033, 0, 5, 115, 1445302, 45000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - the first wave in 45 s'),
(4690036, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - possessed: combat movement off'),
(4690036, 0, 1, 115, 1243510, 18, 0, 0, 0, 0, 0, 16, 0, 0, 1, 0, 0, 0, 0, 0, 0, 'Razorgore - the wait left on timer event 1243510 kept (slot 18)'),
(4690036, 0, 2, 115, 1243510, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - timer event 1243510 parked while he is possessed'),
(4690036, 0, 3, 115, 1243511, 19, 0, 0, 0, 0, 0, 16, 0, 0, 1, 0, 0, 0, 0, 0, 0, 'Razorgore - the wait left on timer event 1243511 kept (slot 19)'),
(4690036, 0, 4, 115, 1243511, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - timer event 1243511 parked while he is possessed'),
(4690036, 0, 5, 115, 1243512, 20, 0, 0, 0, 0, 0, 16, 0, 0, 1, 0, 0, 0, 0, 0, 0, 'Razorgore - the wait left on timer event 1243512 kept (slot 20)'),
(4690036, 0, 6, 115, 1243512, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - timer event 1243512 parked while he is possessed'),
(4690036, 0, 7, 115, 1243513, 21, 0, 0, 0, 0, 0, 16, 0, 0, 1, 0, 0, 0, 0, 0, 0, 'Razorgore - the wait left on timer event 1243513 kept (slot 21)'),
(4690036, 0, 8, 115, 1243513, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - timer event 1243513 parked while he is possessed'),
(4690036, 0, 9, 115, 1243515, 22, 0, 0, 0, 0, 0, 16, 0, 0, 1, 0, 0, 0, 0, 0, 0, 'Razorgore - the wait left on timer event 1243515 kept (slot 22)'),
(4690036, 0, 10, 115, 1243515, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - timer event 1243515 parked while he is possessed'),
(4690037, 0, 0, 98, 0, 1, 1, 0, 12435, 250, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add - its threat on Razorgore stored (slot 1)'),
(4690037, 0, 1, 98, 3, 1, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add - that threat on the possessor (slot 1)'),
(4690038, 0, 0, 14, 19832, 0, 0, 0, 12435, 250, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the possession off, its possessor dead'),
(4690038, 0, 1, 33, 0, 0, 0, 0, 12435, 250, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 999, 'Razorgore - evades when no one fights him (the C++: an empty threat list)'),
(4690039, 0, 0, 5, 0, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The possessor - its channel broken, Razorgore past 80 yd from the room''s centre'),
(4690035, 0, 0, 94, 225000, 6, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469159, 'Razorgore - possessed: his maximum health 225000'),
(4690035, 0, 1, 39, 4690036, 0, 0, 0, 0, 0, 0, 18, 100, 0, 0, 0, 0, 0, 0, 0, 469166, 'Razorgore - possessed the first time: combat movement off'),
(4690035, 0, 2, 114, 0, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329152, 'Orb trigger - the first tick done (0 = 1)'),
(4690035, 0, 3, 68, 4690037, 2, 12416, 150, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add 12416 - its threat on the possessor as on Razorgore'),
(4690035, 0, 4, 68, 4690037, 2, 12420, 150, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add 12420 - its threat on the possessor as on Razorgore'),
(4690035, 0, 5, 68, 4690037, 2, 12422, 150, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add 12422 - its threat on the possessor as on Razorgore'),
(4690035, 0, 6, 39, 4690038, 0, 0, 0, 0, 0, 31, 16, 100, 0, 0, 0, 0, 0, 0, 0, 121, 'Orb trigger - the possessor dead'),
(4690035, 0, 7, 39, 4690039, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469170, 'Orb trigger - Razorgore past 80 yd from the room: the possessor interrupted'),
(4690041, 0, 0, 29, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Add - its threat on Razorgore dropped'),
(4690040, 0, 0, 115, 1243510, 18, 0, 0, 0, 0, 0, 16, 0, 0, 2, 0, 0, 0, 0, 0, 533219, 'Razorgore - timer event 1243510 armed with the wait kept in slot 18'),
(4690040, 0, 1, 115, 1243511, 19, 0, 0, 0, 0, 0, 16, 0, 0, 2, 0, 0, 0, 0, 0, 533219, 'Razorgore - timer event 1243511 armed with the wait kept in slot 19'),
(4690040, 0, 2, 115, 1243512, 20, 0, 0, 0, 0, 0, 16, 0, 0, 2, 0, 0, 0, 0, 0, 533219, 'Razorgore - timer event 1243512 armed with the wait kept in slot 20'),
(4690040, 0, 3, 115, 1243513, 21, 0, 0, 0, 0, 0, 16, 0, 0, 2, 0, 0, 0, 0, 0, 533219, 'Razorgore - timer event 1243513 armed with the wait kept in slot 21'),
(4690040, 0, 4, 115, 1243515, 22, 0, 0, 0, 0, 0, 16, 0, 0, 2, 0, 0, 0, 0, 0, 533219, 'Razorgore - timer event 1243515 armed with the wait kept in slot 22'),
(4690040, 0, 5, 94, 450000, 6, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - his maximum health 450000'),
(4690040, 0, 6, 29, 6, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Razorgore - every threat cleared'),
(4690040, 0, 7, 43, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - combat movement on'),
(4690040, 0, 8, 75, 1000000, 0, 0, 0, 0, 0, 31, 272, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - 1000000 threat on his possessor'),
(4690040, 0, 9, 26, 0, 0, 0, 0, 0, 0, 31, 272, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - on his possessor'),
(4690040, 0, 10, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the zone into the fight'),
(4690040, 0, 11, 68, 4690041, 2, 12416, 150, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add 12416 - its threat on Razorgore dropped'),
(4690040, 0, 12, 68, 4690041, 2, 12420, 150, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add 12420 - its threat on Razorgore dropped'),
(4690040, 0, 13, 68, 4690041, 2, 12422, 150, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add 12422 - its threat on Razorgore dropped'),
(4690040, 0, 14, 39, 4690017, 0, 0, 0, 0, 0, 0, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - its channel cleared'),
(4690040, 0, 15, 114, 0, 0, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - the first tick forgotten (0 = 0)'),
(4690048, 0, 0, 39, 4690040, 0, 0, 0, 14453, 250, 8, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10469172, 'Razorgore - the possession over: his own again'),
(4690042, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add - the zone into the fight'),
(4690042, 0, 1, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add - on Razorgore'),
(4690042, 0, 2, 75, 10, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add - 10 threat on Razorgore'),
(4690047, 0, 0, 114, 2, 1, 1, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - one more orc counted (2)'),
(4690059, 0, 0, 10, 12416, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7530.4072, -1062.4177, 407.2, 0.0, 0, 'Blackwing Legionnaire - summoned at spot 1a, to Razorgore''s fight'),
(4690060, 0, 0, 10, 12416, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7547.8886, -1041.3544, 407.206, 0.0, 0, 'Blackwing Legionnaire - summoned at spot 1b, to Razorgore''s fight'),
(4690061, 0, 0, 10, 12420, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7530.4072, -1062.4177, 407.2, 0.0, 0, 'Blackwing Mage - summoned at spot 1a, to Razorgore''s fight'),
(4690062, 0, 0, 10, 12420, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7547.8886, -1041.3544, 407.206, 0.0, 0, 'Blackwing Mage - summoned at spot 1b, to Razorgore''s fight'),
(4690063, 0, 0, 10, 12422, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7530.4072, -1062.4177, 407.2, 0.0, 0, 'Death Talon Dragonspawn - summoned at spot 1a, to Razorgore''s fight'),
(4690064, 0, 0, 10, 12422, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7547.8886, -1041.3544, 407.206, 0.0, 0, 'Death Talon Dragonspawn - summoned at spot 1b, to Razorgore''s fight'),
(4690065, 0, 0, 39, 4690059, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaire - both of spot 1''s pair'),
(4690065, 0, 1, 39, 4690060, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaire - both of spot 1''s pair'),
(4690066, 0, 0, 39, 4690061, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Mage - both of spot 1''s pair'),
(4690066, 0, 1, 39, 4690062, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Mage - both of spot 1''s pair'),
(4690056, 0, 0, 39, 4690065, 4690059, 4690060, 0, 0, 0, 0, 16, 50, 25, 25, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaire - two (half) or one of the pair''s sides (a quarter each)'),
(4690057, 0, 0, 39, 4690066, 4690061, 4690062, 0, 0, 0, 0, 16, 50, 25, 25, 0, 0, 0, 0, 0, 0, 'Blackwing Mage - two (half) or one of the pair''s sides (a quarter each)'),
(4690058, 0, 0, 39, 4690063, 4690064, 0, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Dragonspawn - one, at either side'),
(4690055, 0, 0, 39, 4690056, 4690057, 0, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 469177, 'Add pop 1 - drakes at 12: a legionnaire or a mage'),
(4690055, 0, 1, 39, 4690058, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469178, 'Add pop 1 - orcs at 40: a dragonspawn'),
(4690055, 0, 2, 39, 4690056, 4690057, 4690058, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 469179, 'Add pop 1 - one of the three'),
(4690055, 1, 3, 39, 4690067, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 1 - the next pop, a second on (so it counts this one''s summon)'),
(4690054, 0, 0, 114, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 1 - the orc count back to 0'),
(4690054, 0, 1, 68, 4690047, 2, 12416, 250, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 1 - the Blackwing Legionnaires counted, corpses too'),
(4690054, 0, 2, 68, 4690047, 2, 12420, 250, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 1 - the Blackwing Mages counted, corpses too'),
(4690054, 0, 3, 39, 4690055, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 1 - what is summoned'),
(4690072, 0, 0, 10, 12416, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7659.7128, -1043.3569, 407.2, 0.0, 0, 'Blackwing Legionnaire - summoned at spot 2a, to Razorgore''s fight'),
(4690073, 0, 0, 10, 12416, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7643.7973, -1065.2515, 407.207, 0.0, 0, 'Blackwing Legionnaire - summoned at spot 2b, to Razorgore''s fight'),
(4690074, 0, 0, 10, 12420, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7659.7128, -1043.3569, 407.2, 0.0, 0, 'Blackwing Mage - summoned at spot 2a, to Razorgore''s fight'),
(4690075, 0, 0, 10, 12420, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7643.7973, -1065.2515, 407.207, 0.0, 0, 'Blackwing Mage - summoned at spot 2b, to Razorgore''s fight'),
(4690076, 0, 0, 10, 12422, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7659.7128, -1043.3569, 407.2, 0.0, 0, 'Death Talon Dragonspawn - summoned at spot 2a, to Razorgore''s fight'),
(4690077, 0, 0, 10, 12422, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7643.7973, -1065.2515, 407.207, 0.0, 0, 'Death Talon Dragonspawn - summoned at spot 2b, to Razorgore''s fight'),
(4690078, 0, 0, 39, 4690072, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaire - both of spot 2''s pair'),
(4690078, 0, 1, 39, 4690073, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaire - both of spot 2''s pair'),
(4690079, 0, 0, 39, 4690074, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Mage - both of spot 2''s pair'),
(4690079, 0, 1, 39, 4690075, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Mage - both of spot 2''s pair'),
(4690069, 0, 0, 39, 4690078, 4690072, 4690073, 0, 0, 0, 0, 16, 50, 25, 25, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaire - two (half) or one of the pair''s sides (a quarter each)'),
(4690070, 0, 0, 39, 4690079, 4690074, 4690075, 0, 0, 0, 0, 16, 50, 25, 25, 0, 0, 0, 0, 0, 0, 'Blackwing Mage - two (half) or one of the pair''s sides (a quarter each)'),
(4690071, 0, 0, 39, 4690076, 4690077, 0, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Dragonspawn - one, at either side'),
(4690068, 0, 0, 39, 4690069, 4690070, 0, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 469177, 'Add pop 2 - drakes at 12: a legionnaire or a mage'),
(4690068, 0, 1, 39, 4690071, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469178, 'Add pop 2 - orcs at 40: a dragonspawn'),
(4690068, 0, 2, 39, 4690069, 4690070, 4690071, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 469179, 'Add pop 2 - one of the three'),
(4690068, 1, 3, 39, 4690080, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 2 - the next pop, a second on (so it counts this one''s summon)'),
(4690067, 0, 0, 114, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 2 - the orc count back to 0'),
(4690067, 0, 1, 68, 4690047, 2, 12416, 250, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 2 - the Blackwing Legionnaires counted, corpses too'),
(4690067, 0, 2, 68, 4690047, 2, 12420, 250, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 2 - the Blackwing Mages counted, corpses too'),
(4690067, 0, 3, 39, 4690068, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 2 - what is summoned'),
(4690085, 0, 0, 10, 12416, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7607.4643, -1116.4702, 407.2, 0.0, 0, 'Blackwing Legionnaire - summoned at spot 3a, to Razorgore''s fight'),
(4690086, 0, 0, 10, 12416, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7623.4433, -1094.6033, 407.206, 0.0, 0, 'Blackwing Legionnaire - summoned at spot 3b, to Razorgore''s fight'),
(4690087, 0, 0, 10, 12420, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7607.4643, -1116.4702, 407.2, 0.0, 0, 'Blackwing Mage - summoned at spot 3a, to Razorgore''s fight'),
(4690088, 0, 0, 10, 12420, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7623.4433, -1094.6033, 407.206, 0.0, 0, 'Blackwing Mage - summoned at spot 3b, to Razorgore''s fight'),
(4690089, 0, 0, 10, 12422, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7607.4643, -1116.4702, 407.2, 0.0, 0, 'Death Talon Dragonspawn - summoned at spot 3a, to Razorgore''s fight'),
(4690090, 0, 0, 10, 12422, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7623.4433, -1094.6033, 407.206, 0.0, 0, 'Death Talon Dragonspawn - summoned at spot 3b, to Razorgore''s fight'),
(4690091, 0, 0, 39, 4690085, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaire - both of spot 3''s pair'),
(4690091, 0, 1, 39, 4690086, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaire - both of spot 3''s pair'),
(4690092, 0, 0, 39, 4690087, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Mage - both of spot 3''s pair'),
(4690092, 0, 1, 39, 4690088, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Mage - both of spot 3''s pair'),
(4690082, 0, 0, 39, 4690091, 4690085, 4690086, 0, 0, 0, 0, 16, 50, 25, 25, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaire - two (half) or one of the pair''s sides (a quarter each)'),
(4690083, 0, 0, 39, 4690092, 4690087, 4690088, 0, 0, 0, 0, 16, 50, 25, 25, 0, 0, 0, 0, 0, 0, 'Blackwing Mage - two (half) or one of the pair''s sides (a quarter each)'),
(4690084, 0, 0, 39, 4690089, 4690090, 0, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Dragonspawn - one, at either side'),
(4690081, 0, 0, 39, 4690082, 4690083, 0, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 469177, 'Add pop 3 - drakes at 12: a legionnaire or a mage'),
(4690081, 0, 1, 39, 4690084, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469178, 'Add pop 3 - orcs at 40: a dragonspawn'),
(4690081, 0, 2, 39, 4690082, 4690083, 4690084, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 469179, 'Add pop 3 - one of the three'),
(4690081, 1, 3, 39, 4690093, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 3 - the next pop, a second on (so it counts this one''s summon)'),
(4690080, 0, 0, 114, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 3 - the orc count back to 0'),
(4690080, 0, 1, 68, 4690047, 2, 12416, 250, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 3 - the Blackwing Legionnaires counted, corpses too'),
(4690080, 0, 2, 68, 4690047, 2, 12420, 250, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 3 - the Blackwing Mages counted, corpses too'),
(4690080, 0, 3, 39, 4690081, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 3 - what is summoned'),
(4690098, 0, 0, 10, 12416, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7584.3247, -990.5787, 407.2, 0.0, 0, 'Blackwing Legionnaire - summoned at spot 4a, to Razorgore''s fight'),
(4690099, 0, 0, 10, 12416, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7567.9516, -1012.5256, 407.206, 0.0, 0, 'Blackwing Legionnaire - summoned at spot 4b, to Razorgore''s fight'),
(4690101, 0, 0, 10, 12420, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7584.3247, -990.5787, 407.2, 0.0, 0, 'Blackwing Mage - summoned at spot 4a, to Razorgore''s fight'),
(4690102, 0, 0, 10, 12420, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7567.9516, -1012.5256, 407.206, 0.0, 0, 'Blackwing Mage - summoned at spot 4b, to Razorgore''s fight'),
(4690103, 0, 0, 10, 12422, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7584.3247, -990.5787, 407.2, 0.0, 0, 'Death Talon Dragonspawn - summoned at spot 4a, to Razorgore''s fight'),
(4690104, 0, 0, 10, 12422, 0, 0, 0, 12435, 250, 8, 16, 0, 4690042, -1, 5, -7567.9516, -1012.5256, 407.206, 0.0, 0, 'Death Talon Dragonspawn - summoned at spot 4b, to Razorgore''s fight'),
(4690105, 0, 0, 39, 4690098, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaire - both of spot 4''s pair'),
(4690105, 0, 1, 39, 4690099, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaire - both of spot 4''s pair'),
(4690106, 0, 0, 39, 4690101, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Mage - both of spot 4''s pair'),
(4690106, 0, 1, 39, 4690102, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Mage - both of spot 4''s pair'),
(4690095, 0, 0, 39, 4690105, 4690098, 4690099, 0, 0, 0, 0, 16, 50, 25, 25, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaire - two (half) or one of the pair''s sides (a quarter each)'),
(4690096, 0, 0, 39, 4690106, 4690101, 4690102, 0, 0, 0, 0, 16, 50, 25, 25, 0, 0, 0, 0, 0, 0, 'Blackwing Mage - two (half) or one of the pair''s sides (a quarter each)'),
(4690097, 0, 0, 39, 4690103, 4690104, 0, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Dragonspawn - one, at either side'),
(4690094, 0, 0, 39, 4690095, 4690096, 0, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 469177, 'Add pop 4 - drakes at 12: a legionnaire or a mage'),
(4690094, 0, 1, 39, 4690097, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469178, 'Add pop 4 - orcs at 40: a dragonspawn'),
(4690094, 0, 2, 39, 4690095, 4690096, 4690097, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 469179, 'Add pop 4 - one of the three'),
(4690093, 0, 0, 114, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 4 - the orc count back to 0'),
(4690093, 0, 1, 68, 4690047, 2, 12416, 250, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 4 - the Blackwing Legionnaires counted, corpses too'),
(4690093, 0, 2, 68, 4690047, 2, 12420, 250, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 4 - the Blackwing Mages counted, corpses too'),
(4690093, 0, 3, 39, 4690094, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Add pop 4 - what is summoned'),
(4690028, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -7555.55, -1025.16, 408.4914, 0.65, 0, 'Add - home at Razorgore''s door'),
(4690028, 0, 1, 4, 46, 139778, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add - immune to NPCs, spawning, pacified, silenced'),
(4690028, 0, 2, 33, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add - evades'),
(4690051, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add - evades'),
(4690027, 0, 0, 68, 4690051, 2, 12416, 250, 0, 0, 0, 16, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaires evade (raz:256-268)'),
(4690027, 0, 1, 68, 4690051, 2, 12420, 250, 0, 0, 0, 16, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Mages evade (raz:256-268)'),
(4690027, 0, 2, 68, 4690051, 2, 12422, 250, 0, 0, 0, 16, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Dragonspawns evade (raz:256-268)'),
(4690026, 0, 0, 0, 2, 0, 0, 0, 12435, 250, 8, 18, 469204, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - flees (the eggs are done)'),
(4690026, 0, 1, 68, 4690028, 2, 12416, 250, 0, 0, 0, 16, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Legionnaires - home, frozen, evading'),
(4690026, 0, 2, 68, 4690028, 2, 12420, 250, 0, 0, 0, 16, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Mages - home, frozen, evading'),
(4690026, 0, 3, 68, 4690028, 2, 12422, 250, 0, 0, 0, 16, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon Dragonspawns - home, frozen, evading'),
(4690026, 0, 4, 39, 4690017, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - its channel cleared'),
(4690026, 0, 5, 4, 9, 16, 1, 0, 67867, 0, 12, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb of Domination - no interaction'),
(4690026, 0, 6, 39, 4690040, 0, 0, 0, 12435, 250, 8, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - his own again, after his possessor'),
(4690026, 0, 7, 113, 4690027, 5000, 5000, 0, 12435, 250, 8, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the troops evade 5 s on'),
(4690026, 2, 8, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - gone, 2 s on'),
(4690043, 0, 0, 15, 20038, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The player - Explosion on himself'),
(4690053, 2, 0, 71, 0, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - respawned where he fell (after his death has run out)'),
(4690053, 3, 1, 39, 4690020, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the initial situation'),
(4690053, 3, 2, 39, 4690022, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorgore - the 30 eggs back'),
(4690052, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Add - gone'),
(4690044, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - evades'),
(4690044, 0, 1, 2, 20, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - its channel object Razorgore'),
(4690044, 0, 2, 2, 144, 23014, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - its channel spell'),
(4690044, 0, 3, 23, 11686, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - invisible'),
(4690044, 0, 4, 4, 46, 33554432, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - not selectable'),
(4690044, 0, 5, 114, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - the first tick forgotten (0 = 0)'),
(4690044, 0, 6, 114, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Orb trigger - the fight-begun mark forgotten (1 = 0)'),
(4690045, 0, 0, 71, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Guardsman - up again'),
(4690046, 0, 0, 71, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grethok - up again'),
(4690046, 0, 1, 2, 144, 19832, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grethok - his channel spell 19832 (raz:242)'),
(4690020, 0, 0, 68, 4690052, 2, 12416, 250, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 533140, 'Blackwing Legionnaires gone'),
(4690020, 0, 1, 68, 4690052, 2, 12420, 250, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 533140, 'Blackwing Mages gone'),
(4690020, 0, 2, 68, 4690052, 2, 12422, 250, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 533140, 'Death Talon Dragonspawns gone'),
(4690020, 0, 3, 10, 14453, 86400000, 0, 0, 0, 0, 0, 16, 0, 4690034, -1, 8, -7615.05, -1026.24, 413.381, -0.959931, 10469185, 'Orb trigger - summoned at the orb if missing'),
(4690020, 0, 4, 39, 4690044, 0, 0, 0, 14453, 250, 8, 18, 100, 0, 0, 0, 0, 0, 0, 0, 533140, 'Orb trigger - reset: channel to Razorgore, invisible, not selectable'),
(4690020, 0, 5, 68, 4690045, 2, 14456, 150, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 533140, 'The guards up again'),
(4690020, 0, 6, 68, 4690046, 2, 12557, 150, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 533140, 'Grethok up again'),
(4690020, 0, 7, 4, 9, 16, 2, 0, 67867, 0, 12, 18, 0, 0, 0, 0, 0, 0, 0, 0, 533140, 'Orb of Domination - interaction back'),
(4690020, 0, 8, 6, 469, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -7571.69, -1088.25, 413.465, 2.16421, 0, 'Razorgore - back at his spawn'),
(4690049, 0, 0, 0, 9, 0, 0, 0, 0, 0, 0, 16, 469207, 0, 0, 0, 0, 0, 0, 0, 0, 'The player - "Cheating detected. Cannot leave boss room before encounter is complete."'),
(4690049, 0, 1, 6, 469, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -7596.1, -1053.41, 408.15, 0.0, 0, 'The player - back at the room''s centre'),
(4690006, 2, 0, 22, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469110, 'Vaelastrasz - hostile: created after the room''s event'),
(4690006, 2, 1, 28, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469110, 'Vaelastrasz - standing: created after the room''s event'),
(4690006, 2, 2, 22, 35, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469000, 'Vaelastrasz - friendly'),
(4690006, 2, 3, 28, 7, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469000, 'Vaelastrasz - lying hurt'),
(4690006, 2, 4, 4, 46, 512, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - immune to creatures'),
(4690006, 2, 5, 4, 147, 3, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - no gossip, no quest'),
(4690007, 0, 0, 4, 46, 33554432, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - not selectable'),
(4690007, 1, 1, 2, 20, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - his channel object Vaelastrasz (vael:255)'),
(4690007, 1, 2, 2, 144, 16404, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - his channel spell Banishment of Scale (vael:256)'),
(4690007, 1, 3, 0, 1, 0, 0, 0, 0, 0, 0, 16, 469102, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - "Ah...the heroes. You are persistent..."'),
(4690008, 1, 0, 10, 10162, 25000, 0, 0, 0, 0, 0, 20, 16, 4690007, -1, 3, -7466.16, -1040.8, 412.053, 2.14675, 0, 'Vaelastrasz - Lord Victor Nefarius at the throne for 25 s, no AI of his own'),
(4690008, 2, 1, 74, 23642, 0, 0, 24000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - Nefarius''s Corruption for 24 s (the spell is endless)'),
(4690008, 2, 2, 113, 4690107, 15750, 15750, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - the second line and SPECIAL 15.75 s on'),
(4690107, 0, 0, 0, 1, 0, 0, 0, 10162, 250, 8, 18, 469103, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - "Get up, little red wyrm...and destroy them!"'),
(4690107, 0, 1, 37, 1, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - corrupted (1 = 4)'),
(4690107, 0, 2, 113, 4690108, 8250, 8250, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - the gossip and quest 8.25 s on'),
(4690108, 0, 0, 4, 147, 3, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - gossip and quest'),
(4690109, 0, 0, 37, 13, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - second breath Incinerate (13 = 1)'),
(4690110, 0, 0, 37, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - second breath Time Lapse (13 = 2)'),
(4690111, 0, 0, 37, 13, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - second breath Corrosive Acid (13 = 3)'),
(4690112, 0, 0, 37, 13, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - second breath Ignite Flesh (13 = 4)'),
(4690113, 0, 0, 37, 13, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - second breath Frost Burn (13 = 5)'),
(4690114, 0, 0, 39, 4690110, 4690111, 4690112, 4690113, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the second breath, one of the four other than Incinerate'),
(4690115, 0, 0, 39, 4690109, 4690111, 4690112, 4690113, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the second breath, one of the four other than Time Lapse'),
(4690116, 0, 0, 39, 4690109, 4690110, 4690112, 4690113, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the second breath, one of the four other than Corrosive Acid'),
(4690117, 0, 0, 39, 4690109, 4690110, 4690111, 4690113, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the second breath, one of the four other than Ignite Flesh'),
(4690118, 0, 0, 39, 4690109, 4690110, 4690111, 4690112, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the second breath, one of the four other than Frost Burn'),
(4690119, 0, 0, 37, 12, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - first breath Incinerate (12 = 1)'),
(4690119, 0, 1, 39, 4690114, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the second breath next'),
(4690120, 0, 0, 37, 12, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - first breath Time Lapse (12 = 2)'),
(4690120, 0, 1, 39, 4690115, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the second breath next'),
(4690121, 0, 0, 37, 12, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - first breath Corrosive Acid (12 = 3)'),
(4690121, 0, 1, 39, 4690116, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the second breath next'),
(4690122, 0, 0, 37, 12, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - first breath Ignite Flesh (12 = 4)'),
(4690122, 0, 1, 39, 4690117, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the second breath next'),
(4690123, 0, 0, 37, 12, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - first breath Frost Burn (12 = 5)'),
(4690123, 0, 1, 39, 4690118, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the second breath next'),
(4690124, 0, 0, 39, 4690120, 4690121, 4690122, 4690123, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the first breath, one of the other four'),
(4690125, 0, 0, 114, 3, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the red mark off the player (3 = 0)'),
(4690126, 0, 0, 107, 0, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: a random unit of his threat list, pets too, remembered'),
(4690126, 0, 1, 15, 23153, 2, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469228, 'Chromaggus - blue: the affliction on it unless it is mutated'),
(4690126, 0, 2, 74, 23174, 0, 1, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the Chromatic Mutation of Chromaggus on a player with all five'),
(4690126, 0, 3, 74, 23175, 0, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutation: damage and haste'),
(4690126, 0, 4, 74, 23177, 0, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutation: health and healing'),
(4690126, 0, 5, 114, 2, 1, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutated mark on the player (2 = 1)'),
(4690126, 0, 6, 48, 100, 1, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469225, 'a unit that is no player with all five dies'),
(4690126, 0, 7, 14, 23153, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: blue'),
(4690126, 0, 8, 14, 23154, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: black'),
(4690126, 0, 9, 14, 23155, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: red'),
(4690126, 0, 10, 14, 23170, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: bronze'),
(4690126, 0, 11, 14, 23169, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: green'),
(4690127, 0, 0, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 15'),
(4690128, 0, 0, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 14'),
(4690128, 0, 1, 39, 4690127, 0, 0, 0, 0, 0, 0, 16, 20, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: on to pass 15'),
(4690129, 0, 0, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 13'),
(4690129, 0, 1, 39, 4690128, 0, 0, 0, 0, 0, 0, 16, 40, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: on to pass 14'),
(4690130, 0, 0, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 12'),
(4690130, 0, 1, 39, 4690129, 0, 0, 0, 0, 0, 0, 16, 60, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: on to pass 13'),
(4690131, 0, 0, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 1'),
(4690131, 0, 1, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 2'),
(4690131, 0, 2, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 3'),
(4690131, 0, 3, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 4'),
(4690131, 0, 4, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 5'),
(4690131, 0, 5, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 6'),
(4690131, 0, 6, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 7'),
(4690131, 0, 7, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 8'),
(4690131, 0, 8, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 9'),
(4690131, 0, 9, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 10'),
(4690131, 0, 10, 39, 4690126, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: pass 11'),
(4690131, 0, 11, 39, 4690130, 0, 0, 0, 0, 0, 0, 16, 80, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - blue: on to pass 12, four times in five'),
(4690132, 0, 0, 107, 0, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: a random unit of his threat list, pets too, remembered'),
(4690132, 0, 1, 15, 23154, 2, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469228, 'Chromaggus - black: the affliction on it unless it is mutated'),
(4690132, 0, 2, 74, 23174, 0, 1, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the Chromatic Mutation of Chromaggus on a player with all five'),
(4690132, 0, 3, 74, 23175, 0, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutation: damage and haste'),
(4690132, 0, 4, 74, 23177, 0, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutation: health and healing'),
(4690132, 0, 5, 114, 2, 1, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutated mark on the player (2 = 1)'),
(4690132, 0, 6, 48, 100, 1, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469225, 'a unit that is no player with all five dies'),
(4690132, 0, 7, 14, 23153, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: blue'),
(4690132, 0, 8, 14, 23154, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: black'),
(4690132, 0, 9, 14, 23155, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: red'),
(4690132, 0, 10, 14, 23170, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: bronze'),
(4690132, 0, 11, 14, 23169, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: green'),
(4690133, 0, 0, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 15'),
(4690134, 0, 0, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 14'),
(4690134, 0, 1, 39, 4690133, 0, 0, 0, 0, 0, 0, 16, 20, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: on to pass 15'),
(4690135, 0, 0, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 13'),
(4690135, 0, 1, 39, 4690134, 0, 0, 0, 0, 0, 0, 16, 40, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: on to pass 14'),
(4690136, 0, 0, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 12'),
(4690136, 0, 1, 39, 4690135, 0, 0, 0, 0, 0, 0, 16, 60, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: on to pass 13'),
(4690137, 0, 0, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 1'),
(4690137, 0, 1, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 2'),
(4690137, 0, 2, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 3'),
(4690137, 0, 3, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 4'),
(4690137, 0, 4, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 5'),
(4690137, 0, 5, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 6'),
(4690137, 0, 6, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 7'),
(4690137, 0, 7, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 8'),
(4690137, 0, 8, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 9'),
(4690137, 0, 9, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 10'),
(4690137, 0, 10, 39, 4690132, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: pass 11'),
(4690137, 0, 11, 39, 4690136, 0, 0, 0, 0, 0, 0, 16, 80, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - black: on to pass 12, four times in five'),
(4690138, 0, 0, 107, 0, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: a random unit of his threat list, pets too, remembered'),
(4690138, 0, 1, 15, 23155, 2, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469228, 'Chromaggus - red: the affliction on it unless it is mutated'),
(4690138, 0, 2, 114, 3, 1, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469227, 'the red mark on the player hit (3 = 1)'),
(4690138, 0, 3, 74, 23174, 0, 1, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the Chromatic Mutation of Chromaggus on a player with all five'),
(4690138, 0, 4, 74, 23175, 0, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutation: damage and haste'),
(4690138, 0, 5, 74, 23177, 0, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutation: health and healing'),
(4690138, 0, 6, 114, 2, 1, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutated mark on the player (2 = 1)'),
(4690138, 0, 7, 48, 100, 1, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469225, 'a unit that is no player with all five dies'),
(4690138, 0, 8, 14, 23153, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: blue'),
(4690138, 0, 9, 14, 23154, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: black'),
(4690138, 0, 10, 14, 23155, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: red'),
(4690138, 0, 11, 14, 23170, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: bronze'),
(4690138, 0, 12, 14, 23169, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: green'),
(4690139, 0, 0, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 15'),
(4690140, 0, 0, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 14'),
(4690140, 0, 1, 39, 4690139, 0, 0, 0, 0, 0, 0, 16, 20, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: on to pass 15'),
(4690141, 0, 0, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 13'),
(4690141, 0, 1, 39, 4690140, 0, 0, 0, 0, 0, 0, 16, 40, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: on to pass 14'),
(4690142, 0, 0, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 12'),
(4690142, 0, 1, 39, 4690141, 0, 0, 0, 0, 0, 0, 16, 60, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: on to pass 13'),
(4690143, 0, 0, 68, 4690125, 5, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the red list cleared'),
(4690143, 0, 1, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 1'),
(4690143, 0, 2, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 2'),
(4690143, 0, 3, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 3'),
(4690143, 0, 4, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 4'),
(4690143, 0, 5, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 5'),
(4690143, 0, 6, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 6'),
(4690143, 0, 7, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 7'),
(4690143, 0, 8, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 8'),
(4690143, 0, 9, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 9'),
(4690143, 0, 10, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 10'),
(4690143, 0, 11, 39, 4690138, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: pass 11'),
(4690143, 0, 12, 39, 4690142, 0, 0, 0, 0, 0, 0, 16, 80, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - red: on to pass 12, four times in five'),
(4690144, 0, 0, 107, 0, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: a random unit of his threat list, pets too, remembered'),
(4690144, 0, 1, 15, 23170, 2, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469228, 'Chromaggus - bronze: the affliction on it unless it is mutated'),
(4690144, 0, 2, 74, 23174, 0, 1, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the Chromatic Mutation of Chromaggus on a player with all five'),
(4690144, 0, 3, 74, 23175, 0, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutation: damage and haste'),
(4690144, 0, 4, 74, 23177, 0, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutation: health and healing'),
(4690144, 0, 5, 114, 2, 1, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutated mark on the player (2 = 1)'),
(4690144, 0, 6, 48, 100, 1, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469225, 'a unit that is no player with all five dies'),
(4690144, 0, 7, 14, 23153, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: blue'),
(4690144, 0, 8, 14, 23154, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: black'),
(4690144, 0, 9, 14, 23155, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: red'),
(4690144, 0, 10, 14, 23170, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: bronze'),
(4690144, 0, 11, 14, 23169, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: green'),
(4690145, 0, 0, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 15'),
(4690146, 0, 0, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 14'),
(4690146, 0, 1, 39, 4690145, 0, 0, 0, 0, 0, 0, 16, 20, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: on to pass 15'),
(4690147, 0, 0, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 13'),
(4690147, 0, 1, 39, 4690146, 0, 0, 0, 0, 0, 0, 16, 40, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: on to pass 14'),
(4690148, 0, 0, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 12'),
(4690148, 0, 1, 39, 4690147, 0, 0, 0, 0, 0, 0, 16, 60, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: on to pass 13'),
(4690149, 0, 0, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 1'),
(4690149, 0, 1, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 2'),
(4690149, 0, 2, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 3'),
(4690149, 0, 3, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 4'),
(4690149, 0, 4, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 5'),
(4690149, 0, 5, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 6'),
(4690149, 0, 6, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 7'),
(4690149, 0, 7, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 8'),
(4690149, 0, 8, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 9'),
(4690149, 0, 9, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 10'),
(4690149, 0, 10, 39, 4690144, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: pass 11'),
(4690149, 0, 11, 39, 4690148, 0, 0, 0, 0, 0, 0, 16, 80, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - bronze: on to pass 12, four times in five'),
(4690150, 0, 0, 107, 0, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: a random unit of his threat list, pets too, remembered'),
(4690150, 0, 1, 15, 23169, 2, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469228, 'Chromaggus - green: the affliction on it unless it is mutated'),
(4690150, 0, 2, 74, 23174, 0, 1, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the Chromatic Mutation of Chromaggus on a player with all five'),
(4690150, 0, 3, 74, 23175, 0, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutation: damage and haste'),
(4690150, 0, 4, 74, 23177, 0, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutation: health and healing'),
(4690150, 0, 5, 114, 2, 1, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469223, 'the mutated mark on the player (2 = 1)'),
(4690150, 0, 6, 48, 100, 1, 0, 0, 0, 0, 31, 22, 0, 0, 0, 0, 0, 0, 0, 0, 469225, 'a unit that is no player with all five dies'),
(4690150, 0, 7, 14, 23153, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: blue'),
(4690150, 0, 8, 14, 23154, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: black'),
(4690150, 0, 9, 14, 23155, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: red'),
(4690150, 0, 10, 14, 23170, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: bronze'),
(4690150, 0, 11, 14, 23169, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 469221, 'the five afflictions off: green'),
(4690151, 0, 0, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 15'),
(4690152, 0, 0, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 14'),
(4690152, 0, 1, 39, 4690151, 0, 0, 0, 0, 0, 0, 16, 20, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: on to pass 15'),
(4690153, 0, 0, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 13'),
(4690153, 0, 1, 39, 4690152, 0, 0, 0, 0, 0, 0, 16, 40, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: on to pass 14'),
(4690154, 0, 0, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 12'),
(4690154, 0, 1, 39, 4690153, 0, 0, 0, 0, 0, 0, 16, 60, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: on to pass 13'),
(4690155, 0, 0, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 1'),
(4690155, 0, 1, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 2'),
(4690155, 0, 2, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 3'),
(4690155, 0, 3, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 4'),
(4690155, 0, 4, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 5'),
(4690155, 0, 5, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 6'),
(4690155, 0, 6, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 7'),
(4690155, 0, 7, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 8'),
(4690155, 0, 8, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 9'),
(4690155, 0, 9, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 10'),
(4690155, 0, 10, 39, 4690150, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: pass 11'),
(4690155, 0, 11, 39, 4690154, 0, 0, 0, 0, 0, 0, 16, 80, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - green: on to pass 12, four times in five'),
(4690156, 0, 0, 39, 4690137, 4690143, 4690149, 4690155, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the affliction, one of the other four'),
(4690157, 0, 0, 4, 46, 33554434, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the side door open: selectable'),
(4690158, 0, 0, 4, 46, 33554946, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the side door shut: asleep'),
(4690159, 0, 0, 39, 4690157, 0, 0, 0, 232296, 0, 12, 16, 100, 0, 0, 0, 0, 0, 0, 0, 800010, 'Chromaggus - the side door open: selectable'),
(4690159, 0, 1, 39, 4690158, 0, 0, 0, 232296, 0, 12, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469233, 'Chromaggus - the side door shut: asleep'),
(4690160, 0, 0, 114, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the mutated mark off (2 = 0)'),
(4690160, 0, 1, 114, 3, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the red mark off (3 = 0)'),
(4690161, 0, 0, 14, 23175, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the mutation: damage and haste off'),
(4690161, 0, 1, 14, 23177, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the mutation: health and healing off'),
(4690161, 0, 2, 48, 100, 1, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the mutated player dies'),
(4690162, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -7484.609385, -1075.678101, 477.144623, 0.616172, 0, 'Chromaggus - home at the lever spot'),
(4690162, 0, 1, 4, 46, 33554946, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the three flags off'),
(4690162, 0, 2, 114, 0, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - engaged once (0 = 1)'),
(4690162, 0, 3, 25, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - walks'),
(4690162, 0, 4, 3, 0, 0, 1, 2, 0, 0, 0, 16, 0, 0, 0, 0, -7484.609385, -1075.678101, 477.144623, 0, 0, 'Chromaggus - to the lever spot, point 0'),
(4690163, 0, 0, 114, 1, 100, 1, 0, 232296, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 800010, 'Chromaggus - the lever clock +100 ms while the door is open'),
(4690163, 0, 1, 39, 4690162, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 469235, 'Chromaggus - the clock at 2000 ms: the walk'),
(4690163, 0, 2, 39, 4690158, 0, 0, 0, 232296, 0, 12, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469233, 'Chromaggus - the door shut: asleep'),
(4690164, 0, 0, 113, 4690165, 100, 100, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the red heal again in 100 ms unless it is made'),
(4690164, 0, 1, 15, 23168, 0, 0, 0, 14020, 300, 8, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Chroma Heal, a red-marked player dead or gone'),
(4690164, 0, 2, 114, 3, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the red mark off (3 = 0)'),
(4690165, 0, 0, 39, 4690164, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 533295, 'Chromaggus - the red heal again'),
(4690166, 0, 0, 14, 23175, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the mutation: damage and haste off'),
(4690166, 0, 1, 14, 23177, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the mutation: health and healing off'),
(4690166, 0, 2, 113, 4690167, 100, 100, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - the mutated heal again in 100 ms unless it is made'),
(4690166, 0, 3, 15, 23168, 0, 0, 0, 14020, 300, 8, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chromaggus - Chroma Heal, a mutated player dead'),
(4690166, 0, 4, 114, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the mutated mark off (2 = 0)'),
(4690167, 0, 0, 39, 4690166, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 533393, 'Chromaggus - the mutated heal again'),
(4690168, 0, 0, 39, 4690164, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 533295, 'Chromaggus - a red-marked player died: Chroma Heal'),
(4690168, 0, 1, 39, 4690166, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 533393, 'Chromaggus - a mutated player died: Chroma Heal'),
(4690169, 0, 0, 114, 3, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 469238, 'the red mark off a live player who lost the red aura (3 = 0)'),
(4690170, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - phase 0 (Reset does not reset it)'),
(4690171, 0, 0, 37, 15, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind blue (15 = 2)'),
(4690172, 0, 0, 37, 15, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind blue (15 = 2)'),
(4690173, 0, 0, 37, 15, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind red (15 = 3)'),
(4690174, 0, 0, 37, 15, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind green (15 = 4)'),
(4690175, 0, 0, 37, 15, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind bronze (15 = 1)'),
(4690176, 0, 0, 37, 15, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind red (15 = 3)'),
(4690177, 0, 0, 37, 15, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind red (15 = 3)'),
(4690178, 0, 0, 37, 15, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind green (15 = 4)'),
(4690179, 0, 0, 37, 15, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind bronze (15 = 1)'),
(4690180, 0, 0, 37, 15, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind blue (15 = 2)'),
(4690181, 0, 0, 37, 15, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind green (15 = 4)'),
(4690182, 0, 0, 37, 15, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind green (15 = 4)'),
(4690183, 0, 0, 37, 15, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind bronze (15 = 1)'),
(4690184, 0, 0, 37, 15, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind blue (15 = 2)'),
(4690185, 0, 0, 37, 15, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind red (15 = 3)'),
(4690186, 0, 0, 37, 15, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind black (15 = 5)'),
(4690187, 0, 0, 37, 15, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind bronze (15 = 1)'),
(4690188, 0, 0, 37, 15, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind blue (15 = 2)'),
(4690189, 0, 0, 37, 15, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind red (15 = 3)'),
(4690190, 0, 0, 37, 15, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind green (15 = 4)'),
(4690191, 0, 0, 37, 14, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the first drake kind bronze (14 = 1)'),
(4690191, 0, 1, 39, 4690171, 4690172, 4690173, 4690174, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind: one of four of the draw after bronze'),
(4690192, 0, 0, 37, 14, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the first drake kind blue (14 = 2)'),
(4690192, 0, 1, 39, 4690175, 4690176, 4690177, 4690178, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind: one of four of the draw after blue'),
(4690193, 0, 0, 37, 14, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the first drake kind red (14 = 3)'),
(4690193, 0, 1, 39, 4690179, 4690180, 4690181, 4690182, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind: one of four of the draw after red'),
(4690194, 0, 0, 37, 14, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the first drake kind green (14 = 4)'),
(4690194, 0, 1, 39, 4690183, 4690184, 4690185, 4690186, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind: one of four of the draw after green'),
(4690195, 0, 0, 37, 14, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the first drake kind black (14 = 5)'),
(4690195, 0, 1, 39, 4690187, 4690188, 4690189, 4690190, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second drake kind: one of four of the draw after black'),
(4690196, 0, 0, 39, 4690192, 4690193, 4690194, 4690195, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the first drake kind, one of the other four'),
(4690197, 0, 0, 75, 10000, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - 10000 threat on a player'),
(4690198, 0, 0, 113, 4690901, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the first line 1 s on'),
(4690901, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 469301, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - "In this world where time is your enemy..."'),
(4690901, 0, 1, 113, 4690902, 7000, 7000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the second line 7 s on'),
(4690902, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 469302, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - "Let the games begin!"'),
(4690902, 0, 1, 113, 4690903, 4000, 4000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the games 4 s on'),
(4690903, 0, 0, 15, 22663, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - Nefarius'' Barrier'),
(4690903, 0, 1, 22, 103, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - black dragon faction'),
(4690903, 0, 2, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the zone into the fight'),
(4690903, 0, 3, 68, 4690197, 5, 0, 0, 0, 0, 0, 20, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - 10000 threat on every living player'),
(4690903, 0, 4, 15, 17507, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - rooted'),
(4690199, 0, 0, 81, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Drakonid Bones - gone'),
(4690200, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Drakonid - the zone into the fight'),
(4690200, 0, 1, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Drakonid - at the player picked'),
(4690200, 0, 2, 100, 604800, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Drakonid - back in a week'),
(4690904, 0, 0, 15, 17507, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - rooted again'),
(4690202, 0, 0, 6, 469, 0, 14, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - to the spot kept (object data 0-2), his facing kept'),
(4690202, 0, 1, 15, 24180, 8192, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the smoke again'),
(4690202, 0, 2, 26, 0, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - at the player'),
(4690202, 0, 3, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the zone into the fight'),
(4690202, 0, 4, 15, 17507, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - rooted'),
(4690202, 0, 5, 115, 1016240, 20000, 0, 25000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the next blink in 20-25 s'),
(4690202, 0, 6, 115, 1016230, 3000, 0, 6000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - Shadow Bolt in 3-6 s'),
(4690203, 0, 0, 114, 0, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - x + 0 yd'),
(4690204, 0, 0, 114, 0, 100, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - x + 1 yd'),
(4690205, 0, 0, 114, 0, 200, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - x + 2 yd'),
(4690206, 0, 0, 114, 0, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - x + 0 yd'),
(4690207, 0, 0, 114, 0, 300, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - x + 3 yd'),
(4690208, 0, 0, 114, 0, 600, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - x + 6 yd'),
(4690209, 0, 0, 114, 1, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - y + 0 yd'),
(4690210, 0, 0, 114, 1, 100, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - y + 1 yd'),
(4690211, 0, 0, 114, 1, 200, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - y + 2 yd'),
(4690212, 0, 0, 114, 1, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - y + 0 yd'),
(4690213, 0, 0, 114, 1, 300, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - y + 3 yd'),
(4690214, 0, 0, 114, 1, 600, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - y + 6 yd'),
(4690215, 0, 0, 107, 0, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - a random player remembered'),
(4690215, 0, 1, 114, 0, 1, 3, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the player''s x kept (object data 0)'),
(4690215, 0, 2, 114, 1, 2, 3, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the player''s y kept (object data 1)'),
(4690215, 0, 3, 114, 2, 3, 3, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the player''s z kept (object data 2)'),
(4690215, 0, 4, 39, 4690203, 4690204, 4690205, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - x + 0-2 yd'),
(4690215, 0, 5, 39, 4690206, 4690207, 4690208, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - x + 0, 3, 6 yd'),
(4690215, 0, 6, 39, 4690209, 4690210, 4690211, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - y + 0-2 yd'),
(4690215, 0, 7, 39, 4690212, 4690213, 4690214, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - y + 0, 3, 6 yd'),
(4690215, 0, 8, 39, 4690202, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the jump'),
(4690216, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - his casts interrupted'),
(4690216, 0, 1, 15, 24180, 8192, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the smoke'),
(4690216, 0, 2, 113, 4690215, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the jump a second on'),
(4690217, 0, 0, 44, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - phase 2: the waves stop'),
(4690218, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - phase 1: no spells, the waves go on'),
(4690220, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - his casts interrupted'),
(4690220, 0, 1, 15, 17507, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - rooted'),
(4690220, 0, 2, 103, 0, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - unseen, held (no target pick, spells or melee)'),
(4690220, 0, 3, 10, 11583, 0, 0, 0, 0, 0, 0, 16, 2, 4690219, -1, 8, -7515.644, -1222.698, 534.7169, 0.0, 0, 'Nefarian - summoned above the room, active, never despawned'),
(4690220, 0, 4, 39, 4690218, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469242, 'Lord Victor Nefarius - phase 1'),
(4690220, 0, 5, 39, 4690217, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469243, 'Lord Victor Nefarius - phase 2: 42 killed already'),
(4690221, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 469303, 0, 0, 0, 0, 0, 0, 0, 469270, 'Lord Victor Nefarius - "I wonder, heroes, what will you do when I manage to destroy this shard?..."'),
(4690221, 0, 1, 0, 3, 0, 0, 0, 0, 0, 0, 16, 469304, 0, 0, 0, 0, 0, 0, 0, 469270, 'Lord Victor Nefarius''s laughter echoes through the halls of Blackwing.'),
(4690221, 0, 2, 0, 1, 0, 0, 0, 0, 0, 0, 16, 469305, 0, 0, 0, 0, 0, 0, 0, 469272, 'Lord Victor Nefarius - the Scepter taunt 1'),
(4690221, 0, 3, 0, 1, 0, 0, 0, 0, 0, 0, 16, 469306, 0, 0, 0, 0, 0, 0, 0, 469274, 'Lord Victor Nefarius - the Scepter taunt 2'),
(4690221, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 16, 469307, 0, 0, 0, 0, 0, 0, 0, 469276, 'Lord Victor Nefarius - the Scepter taunt 3'),
(4690221, 0, 5, 0, 1, 0, 0, 0, 0, 0, 0, 16, 469308, 0, 0, 0, 0, 0, 0, 0, 469278, 'Lord Victor Nefarius - the Scepter taunt 4'),
(4690221, 0, 6, 37, 16, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 229241, 'the Scepter run - one more taunt made (16 + 1)'),
(4690221, 0, 7, 39, 4690223, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 229241, 'Lord Victor Nefarius - the clock for the next'),
(4690223, 0, 0, 115, 1016260, 3000000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469279, 'Lord Victor Nefarius - the next taunt in 50 min'),
(4690223, 0, 1, 115, 1016260, 1500000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469280, 'Lord Victor Nefarius - the end in 25 min'),
(4690222, 0, 0, 37, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Scepter run - failed'),
(4690222, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 16, 469309, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - "The scepter shard is no more!..."'),
(4690222, 0, 2, 0, 3, 0, 0, 0, 0, 0, 0, 16, 469310, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius''s laughter can once more be heard through the halls of Blackwing.'),
(4690224, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 469311, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - "Looking for this: Red Scepter Shard? Come and get it..."'),
(4690224, 0, 1, 37, 9, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Scepter run - in progress'),
(4690224, 0, 2, 37, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Scepter run - no taunt made'),
(4690224, 0, 3, 115, 1016260, 1500000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Scepter run - the first taunt in 25 min'),
(4690224, 0, 4, 115, 1016260, 17, 0, 0, 0, 0, 0, 16, 0, 0, 1, 0, 0, 0, 0, 0, 0, 'the Scepter run - the clock left (17), from its start'),
(4690224, 0, 5, 115, 1016261, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Scepter run - the clock kept every update'),
(4690225, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Summon - the zone into the fight'),
(4690228, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - no chase while he flies'),
(4690228, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the zone into the fight'),
(4690228, 0, 2, 77, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - flying'),
(4690228, 0, 3, 15, 22992, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Shadow Flame, the first'),
(4690228, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 16, 9973, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - "Well done, my minions..."'),
(4690228, 0, 5, 3, 0, 7576, 0, 2, 0, 0, 0, 16, 1, 0, 0, 0, -7449.145, -1320.647, 476.795, 0, 0, 'Nefarian - to the first point'),
(4690226, 0, 0, 77, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - on the ground'),
(4690226, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 16, 9974, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - "BURN! You wretches! BURN!"'),
(4690226, 0, 2, 1, 293, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - lands'),
(4690226, 0, 3, 113, 4690227, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - stage 2, a second on'),
(4690227, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - walks'),
(4690227, 0, 1, 14, 17131, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - no hover'),
(4690227, 0, 2, 43, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the chase'),
(4690227, 0, 3, 26, 0, 0, 0, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - at his victim'),
(4690227, 0, 4, 115, 1158322, 18000, 0, 25000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Shadow Flame armed'),
(4690227, 0, 5, 115, 1158323, 25000, 0, 30000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Bellowing Roar armed'),
(4690227, 0, 6, 115, 1158324, 15000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Veil of Shadow armed'),
(4690227, 0, 7, 115, 1158325, 7000, 0, 10000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Cleave armed'),
(4690227, 0, 8, 115, 1158326, 10000, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Tail Lash armed'),
(4690227, 0, 9, 115, 1158320, 25000, 0, 35000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the class call armed (25-35 s)'),
(4690227, 0, 10, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - phase 0: the transition done, his timers count while he has a victim (nef:314)'),
(4690219, 0, 0, 15, 17131, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - Hover'),
(4690219, 0, 1, 77, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - flying'),
(4690229, 0, 0, 114, 1, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - a Scepter champion is in the room (1 = 1)'),
(4690230, 0, 0, 37, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10469289, 'the Scepter run - failed: not in progress, or no champion in the room'),
(4690230, 0, 1, 37, 9, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10469290, 'the Scepter run - done'),
(4690231, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 9855, 0, 0, 0, 0, 0, 0, 0, 10469302, 'Nefarian - the warrior call'),
(4690231, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 16, 9853, 0, 0, 0, 0, 0, 0, 0, 10469303, 'Nefarian - the paladin call'),
(4690231, 0, 2, 0, 1, 0, 0, 0, 0, 0, 0, 16, 9849, 0, 0, 0, 0, 0, 0, 0, 10469304, 'Nefarian - the hunter call'),
(4690231, 0, 3, 0, 1, 0, 0, 0, 0, 0, 0, 16, 9856, 0, 0, 0, 0, 0, 0, 0, 10469305, 'Nefarian - the rogue call'),
(4690231, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 16, 9848, 0, 0, 0, 0, 0, 0, 0, 469306, 'Nefarian - the priest call'),
(4690231, 0, 5, 0, 1, 0, 0, 0, 0, 0, 0, 16, 9854, 0, 0, 0, 0, 0, 0, 0, 469307, 'Nefarian - the shaman call'),
(4690231, 0, 6, 0, 1, 0, 0, 0, 0, 0, 0, 16, 9850, 0, 0, 0, 0, 0, 0, 0, 469308, 'Nefarian - the mage call'),
(4690231, 0, 7, 0, 1, 0, 0, 0, 0, 0, 0, 16, 9852, 0, 0, 0, 0, 0, 0, 0, 469309, 'Nefarian - the warlock call'),
(4690231, 0, 8, 0, 1, 0, 0, 0, 0, 0, 0, 16, 9851, 0, 0, 0, 0, 0, 0, 0, 469310, 'Nefarian - the druid call'),
(4690231, 0, 9, 114, 2, 1, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10469302, 'Nefarian - the warrior bit back in the pool'),
(4690231, 0, 10, 114, 2, 2, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10469303, 'Nefarian - the paladin bit back in the pool'),
(4690231, 0, 11, 114, 2, 4, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10469304, 'Nefarian - the hunter bit back in the pool'),
(4690231, 0, 12, 114, 2, 8, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10469305, 'Nefarian - the rogue bit back in the pool'),
(4690231, 0, 13, 114, 2, 16, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469306, 'Nefarian - the priest bit back in the pool'),
(4690231, 0, 14, 114, 2, 32, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469307, 'Nefarian - the shaman bit back in the pool'),
(4690231, 0, 15, 114, 2, 64, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469308, 'Nefarian - the mage bit back in the pool'),
(4690231, 0, 16, 114, 2, 128, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469309, 'Nefarian - the warlock bit back in the pool'),
(4690231, 0, 17, 114, 2, 256, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 469310, 'Nefarian - the druid bit back in the pool'),
(4690231, 0, 18, 115, 1158320, 25000, 0, 35000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Nefarian - the next class call in 25-35 s'),
(4690231, 0, 19, 115, 1158320, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 531601, 'Nefarian - no one of that class: the next try the next update'),
(4690232, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - someone of the class called (0 = 1)'),
(4690232, 0, 1, 74, 23397, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a warrior - the class call 23397'),
(4690233, 0, 0, 68, 4690232, 5, 0, 0, 0, 0, 0, 20, 469312, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every living warrior'),
(4690233, 0, 1, 39, 4690231, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the call resolved'),
(4690234, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - someone of the class called (0 = 1)'),
(4690234, 0, 1, 15, 23418, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a paladin - the class call 23418'),
(4690235, 0, 0, 68, 4690234, 5, 0, 0, 0, 0, 0, 20, 469314, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every living paladin'),
(4690235, 0, 1, 39, 4690231, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the call resolved'),
(4690236, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - someone of the class called (0 = 1)'),
(4690236, 0, 1, 15, 23436, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a hunter - the class call 23436'),
(4690237, 0, 0, 68, 4690236, 5, 0, 0, 0, 0, 0, 20, 469316, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every living hunter'),
(4690237, 0, 1, 39, 4690231, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the call resolved'),
(4690238, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - someone of the class called (0 = 1)'),
(4690238, 0, 1, 6, 469, 4, 15, 0, 0, 0, 0, 16, 0, 0, 0, 0, 5.0, 0.0, 0.5, 0.0, 0, 'a rogue - behind Nefarian, 5 yd out at a random angle, 0.5 up'),
(4690238, 0, 2, 74, 23414, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a rogue - the class call 23414'),
(4690239, 0, 0, 68, 4690238, 5, 0, 0, 0, 0, 0, 20, 469318, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every living rogue'),
(4690239, 0, 1, 39, 4690231, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the call resolved'),
(4690240, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - someone of the class called (0 = 1)'),
(4690240, 0, 1, 74, 23401, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a priest - the class call 23401'),
(4690241, 0, 0, 68, 4690240, 5, 0, 0, 0, 0, 0, 20, 469320, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every living priest'),
(4690241, 0, 1, 39, 4690231, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the call resolved'),
(4690242, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - someone of the class called (0 = 1)'),
(4690242, 0, 1, 74, 23425, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a shaman - the class call 23425'),
(4690243, 0, 0, 68, 4690242, 5, 0, 0, 0, 0, 0, 20, 469322, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every living shaman'),
(4690243, 0, 1, 39, 4690231, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the call resolved'),
(4690244, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - someone of the class called (0 = 1)'),
(4690244, 0, 1, 74, 23410, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a mage - the class call 23410'),
(4690244, 0, 2, 114, 1, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a mage - marked (1 = 1)'),
(4690244, 0, 3, 44, 1, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - phase 1: the mages polymorph'),
(4690245, 0, 0, 68, 4690244, 5, 0, 0, 0, 0, 0, 20, 469324, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every living mage'),
(4690245, 0, 1, 39, 4690231, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the call resolved'),
(4690246, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - someone of the class called (0 = 1)'),
(4690246, 0, 1, 15, 23427, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a warlock - the class call 23427'),
(4690246, 0, 2, 10, 14668, 10000, 0, 0, 0, 0, 0, 17, 65536, 4690225, -1, 4, 0, 0, 0, 0, 0, 'Nefarian - a Corrupted Infernal 1 where the warlock stands, gone 10 s out of combat'),
(4690246, 0, 3, 10, 14668, 10000, 0, 0, 0, 0, 0, 17, 65536, 4690225, -1, 4, 0, 0, 0, 0, 0, 'Nefarian - a Corrupted Infernal 2 where the warlock stands, gone 10 s out of combat'),
(4690247, 0, 0, 68, 4690246, 5, 0, 0, 0, 0, 0, 20, 469326, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every living warlock'),
(4690247, 0, 1, 39, 4690231, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the call resolved'),
(4690248, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - someone of the class called (0 = 1)'),
(4690248, 0, 1, 74, 23398, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a druid - the class call 23398'),
(4690249, 0, 0, 68, 4690248, 5, 0, 0, 0, 0, 0, 20, 469328, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every living druid'),
(4690249, 0, 1, 39, 4690231, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - the call resolved'),
(4690250, 0, 0, 18, 0, 0, 0, 0, 0, 0, 7, 16, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Field Repair Bot 75B - gone, its owner alive'),
(4690251, 0, 0, 114, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a player - no mage mark (1 = 0)'),
(4690252, 0, 0, 134, 2, 9, 3, 0, 0, 0, 0, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - a class still in the pool (2) picked into 3'),
(4690252, 0, 1, 114, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - no one called yet (0 = 0)'),
(4690252, 0, 2, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - phase 0: no mage loop'),
(4690252, 0, 3, 68, 4690251, 5, 0, 0, 0, 0, 0, 20, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every living player: no mage mark'),
(4690252, 0, 4, 68, 4690250, 2, 50041, 1000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every Field Repair Bot 75B of the lair: gone if its owner lives'),
(4690252, 0, 5, 39, 4690233, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 531413, 'Nefarian - the warrior call'),
(4690252, 0, 6, 39, 4690235, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 531312, 'Nefarian - the paladin call'),
(4690252, 0, 7, 39, 4690237, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 531070, 'Nefarian - the hunter call'),
(4690252, 0, 8, 39, 4690239, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 531313, 'Nefarian - the rogue call'),
(4690252, 0, 9, 39, 4690241, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469297, 'Nefarian - the priest call'),
(4690252, 0, 10, 39, 4690243, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469298, 'Nefarian - the shaman call'),
(4690252, 0, 11, 39, 4690245, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469299, 'Nefarian - the mage call'),
(4690252, 0, 12, 39, 4690247, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469300, 'Nefarian - the warlock call'),
(4690252, 0, 13, 39, 4690249, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 469301, 'Nefarian - the druid call'),
(4690253, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a unit of the threat list - no polymorph mark (0 = 0)'),
(4690254, 0, 0, 114, 0, 1, 0, 0, 0, 535, 36, 282, 0, 0, 0, 0, 0, 0, 0, 0, 469460, 'a unit of the threat list - marked for the polymorph'),
(4690254, 0, 1, 114, 2, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the mage - itself (2 = 1)'),
(4690254, 0, 2, 5, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the mage - casts interrupted'),
(4690254, 0, 3, 15, 23603, 0, 0, 0, 0, 535, 36, 272, 0, 0, 0, 0, 0, 0, 0, 0, 533219, 'the mage - Polymorph at the marked unit'),
(4690254, 0, 4, 15, 23603, 2, 0, 0, 0, 535, 36, 278, 0, 0, 0, 0, 0, 0, 0, 0, 10469462, 'the marked unit - Polymorph on itself, if it is not the mage'),
(4690254, 0, 5, 68, 4690253, 4, 0, 300, 0, 0, 0, 17, 533219, 0, 0, 0, 0, 0, 0, 0, 0, 'Nefarian - every unit of the threat list: no mark'),
(4690254, 0, 6, 114, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the mage - no longer itself (2 = 0)'),
(4690255, 0, 0, 15, 10405, 2, 5, 0, 0, 0, 0, 20, -310, 0, 0, 0, 0, 0, 0, 0, 0, 'Stoneskin Totem - Stoneskin on the creature (basepoint 0 = -310)'),
(4690256, 0, 0, 15, 10461, 2, 2, 14000, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Healing Stream Totem - Healing Stream on the creature (14000)'),
(4690257, 0, 0, 74, 10612, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Windfury Totem - the passive aura on the creature'),
(4690258, 0, 0, 14, 10405, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stoneskin Totem - the aura 10405 off the creature'),
(4690259, 0, 0, 14, 10461, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Healing Stream Totem - the aura 10461 off the creature'),
(4690260, 0, 0, 14, 10612, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Windfury Totem - the aura 10612 off the creature'),
(4690261, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - its brood power is the 1th of five (0 = 1)'),
(4690262, 0, 0, 114, 0, 2, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - its brood power is the 2th of five (0 = 2)'),
(4690263, 0, 0, 114, 0, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - its brood power is the 3th of five (0 = 3)'),
(4690264, 0, 0, 114, 0, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - its brood power is the 4th of five (0 = 4)'),
(4690265, 0, 0, 114, 0, 5, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - its brood power is the 5th of five (0 = 5)'),
(4690266, 0, 0, 114, 1, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - its vulnerability is the 1th of five (1 = 1)'),
(4690267, 0, 0, 114, 1, 2, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - its vulnerability is the 2th of five (1 = 2)'),
(4690268, 0, 0, 114, 1, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - its vulnerability is the 3th of five (1 = 3)'),
(4690269, 0, 0, 114, 1, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - its vulnerability is the 4th of five (1 = 4)'),
(4690270, 0, 0, 114, 1, 5, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - its vulnerability is the 5th of five (1 = 5)'),
(4690271, 0, 0, 39, 4690262, 4690263, 4690264, 4690265, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - the brood power, one of the other four'),
(4690272, 0, 0, 39, 4690267, 4690268, 4690269, 4690270, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death Talon - the vulnerability, one of the other four'),
(4690273, 0, 0, 39, 4690274, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 329152, 'Suppression Device - on: its animation and aura'),
(4690273, 0, 1, 39, 4690276, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 409407, 'Suppression Device - off: maybe on again'),
(4690274, 0, 0, 89, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Suppression Device - its animation'),
(4690274, 0, 1, 68, 4690275, 5, 0, 0, 0, 0, 0, 16, 10469511, 0, 0, 0, 0, 0, 0, 0, 0, 'Suppression Device - Suppression Aura on each living player within 15 yd, no GM, no stealth'),
(4690274, 0, 2, 105, 6000, 4690273, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Suppression Device - the next check in 6 s'),
(4690275, 0, 0, 74, 22247, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Suppression Aura (22247) on the player'),
(4690277, 0, 0, 80, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230090, 'Suppression Device - on again (READY)'),
(4690277, 0, 1, 114, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230090, 'Suppression Device - on (0 = 0)'),
(4690277, 0, 2, 113, 4690273, 3000, 4000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Suppression Device - the next check in 3-4 s'),
(4690278, 0, 0, 105, 6000, 4690273, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Suppression Device - the next check in 6 s'),
(4690276, 0, 0, 39, 4690277, 4690278, 0, 0, 0, 0, 0, 16, 20, 80, 0, 0, 0, 0, 0, 0, 0, 'Suppression Device - off: one in five on again, else 6 s on'),
(4690279, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Suppression Device - off (0 = 1)'),
(4690279, 0, 1, 80, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Suppression Device - off (ACTIVE)'),
(4690279, 0, 2, 113, 4690273, 4000, 6000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Suppression Device - the next check in 4-6 s'),
(4690280, 0, 0, 113, 4690273, 6000, 12000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Suppression Device - the next check in 6-12 s'),
(4690281, 0, 0, 152, 50, 1, 469, 0, 0, 0, 0, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The player - raised at half health, the corpse on map 469'),
(4690281, 0, 1, 6, 469, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -7672.32, -1107.05, 396.651, 0.785398, 0, 'The player - at the Orb of Command'),
(4690282, 0, 0, 27, 14022, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Whelp - the colour 14022'),
(4690282, 0, 1, 74, 7942, 8, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Whelp - the immunity 7942 of the colour 14022'),
(4690283, 0, 0, 27, 14023, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Whelp - the colour 14023'),
(4690283, 0, 1, 74, 7941, 8, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Whelp - the immunity 7941 of the colour 14023'),
(4690284, 0, 0, 27, 14024, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Whelp - the colour 14024'),
(4690284, 0, 1, 74, 7940, 8, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Whelp - the immunity 7940 of the colour 14024'),
(4690285, 0, 0, 27, 14025, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Whelp - the colour 14025'),
(4690285, 0, 1, 74, 33020, 8, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Whelp - the immunity 33020 of the colour 14025'),
(4690286, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackwing Taskmaster - gone, for a week');

DELETE FROM `gossip_scripts` WHERE `id` IN (1016200, 1302000);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1302000, 0, 0, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - up'),
(1302000, 0, 1, 4, 147, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - no gossip, no quest'),
(1302000, 0, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 469106, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - "Too late, friends!..."'),
(1302000, 0, 3, 37, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 229240, 'Vaelastrasz - the Scepter run failed: no one took his quest'),
(1302000, 0, 4, 39, 4690009, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - his speech, then the fight'),
(1302000, 36, 5, 22, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - hostile'),
(1302000, 36, 6, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - at the one who spoke to him'),
(1016200, 0, 0, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - up'),
(1016200, 0, 1, 4, 147, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - no gossip'),
(1016200, 0, 2, 4, 46, 33554432, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - not selectable'),
(1016200, 0, 3, 39, 4690198, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Victor Nefarius - the games');

DELETE FROM `quest_start_scripts` WHERE `id` IN (8730);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(8730, 0, 0, 32, 43001, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - over on a module-on map (the C++ QuestAccept takes it)'),
(8730, 0, 1, 70, 8730, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 469195, 'Vaelastrasz - the Scepter run is taken already: the quest fails for the late taker'),
(8730, 0, 2, 32, 469195, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - over if the Scepter run is taken'),
(8730, 0, 3, 37, 9, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - the Scepter run taken (9 = 4)'),
(8730, 0, 4, 130, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vaelastrasz - the instance bound to the one who took it');

DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` = 3626 AND `script_id` = 4690003;
INSERT INTO `areatrigger_generic_script`
(`trigger_id`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(3626, 4690003, 469000, 2, 'Vaelastrasz''s room: its event done as the first player walks in, no game master');

DELETE FROM `gossip_menu` WHERE `entry` = 1302000 AND `text_id` = 7156;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1302000, 7156, 0, 532000);

DELETE FROM `gossip_menu` WHERE `entry` = 1302001 AND `text_id` = 7256;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1302001, 7256, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1302000 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1302000, 0, 0, 'I cannot, Vaelastrasz! Surely something can be done to heal you!', 9847, 1, 1, 1302001, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1302001 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1302001, 0, 0, 'Vaelastrasz, no!!!', 10011, 1, 1, -1, 0, 1302000, 0, 0, NULL, 0, 0);

DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` = 3626 AND `script_id` = 4690012;
INSERT INTO `areatrigger_generic_script`
(`trigger_id`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(3626, 4690012, 532000, 0, 'Vaelastrasz''s room: the six bosses after Razorgore loaded again once he is done (after a restart)');

DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 177807 AND `script_id` = 4690023;
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(177807, 4690023, 43001, 1, 'Razorgore''s egg: the count, the 30th egg''s phase switch, Razorgore''s emote and yell; the egg gone');

DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 177808 AND `script_id` = 4690029;
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(177808, 4690029, 43001, 2, 'the Orb of Domination: Razorgore possessed by its user unless Mind Exhausted, possessed, out of combat or the eggs done');

DELETE FROM `aura_event_script` WHERE `spell_id` = 19832 AND `eff_index` = 0 AND `event` = 1 AND `script_id` = 4690048;
INSERT INTO `aura_event_script`
(`spell_id`, `eff_index`, `event`, `script_id`, `comment`)
VALUES
(19832, 0, 1, 4690048, 'Razorgore''s possession ends: his maximum health, his threat, the chase of his possessor (raz:657-685)');

DELETE FROM `map_player_script` WHERE `map_id` = 469 AND `event` = 2 AND `script_id` = 4690049;
INSERT INTO `map_player_script`
(`map_id`, `event`, `script_id`, `condition_id`, `flags`, `interval`, `comment`)
VALUES
(469, 2, 4690049, 469190, 2, 100, 'Razorgore''s room: a player out of it before he is done is put back');

DELETE FROM `instance_hook_script` WHERE `map` = 469 AND `event` = 3 AND `entry` = 0 AND `script_id` = 4690168;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(469, 3, 0, 4690168, 43001, 'a player dies in Blackwing Lair: the red-marked or mutated one heals Chromaggus (chrom:375-409)');

DELETE FROM `map_player_script` WHERE `map_id` = 469 AND `event` = 1 AND `script_id` = 4690164;
INSERT INTO `map_player_script`
(`map_id`, `event`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(469, 1, 4690164, 10469237, 0, 'a red-marked player leaves Blackwing Lair: Chroma Heal (chrom:394-397)');

DELETE FROM `aura_event_script` WHERE `spell_id` = 23155 AND `eff_index` = 0 AND `event` = 1 AND `script_id` = 4690169;
INSERT INTO `aura_event_script`
(`spell_id`, `eff_index`, `event`, `script_id`, `comment`)
VALUES
(23155, 0, 1, 4690169, 'the red affliction lost by a live player: off the red list (chrom:388-392)');

DELETE FROM `gossip_menu` WHERE `entry` = 1016200 AND `text_id` = 7134;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1016200, 7134, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 1016201 AND `text_id` = 7198;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1016201, 7198, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 1016202 AND `text_id` = 7199;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1016202, 7199, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1016200 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1016200, 0, 0, 'I''ve made no mistakes.', 0, 1, 1, 1016201, 0, 0, 0, 0, NULL, 0, 230040);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1016201 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1016201, 0, 0, 'You have lost your mind. You speak in riddles.', 0, 1, 1, 1016202, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1016202 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1016202, 0, 0, 'Please do.', 0, 1, 1, -1, 0, 1016200, 0, 0, NULL, 0, 0);

DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 179784 AND `script_id` = 4690279;
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(179784, 4690279, 469514, 2, 'a Suppression Device used from within 5 yd: off, its next check in 4-6 s (beyond 5 yd the use is the default)');

DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` = 3847 AND `script_id` = 4690281;
INSERT INTO `areatrigger_generic_script`
(`trigger_id`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(3847, 4690281, 469516, 0, 'the Orb of Command: a dead player with quest 7761 rewarded and a corpse in the lair is raised and put at the orb');

DELETE FROM `instance_hook_script` WHERE `map` = 469 AND `event` = 0 AND `entry` = 12458 AND `script_id` = 4690286;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(469, 0, 12458, 4690286, 10469521, 'a Blackwing Taskmaster created with the three drakes done: gone for a week (inst:400-415; it runs a core script, no EventAI)');

DELETE FROM `map_player_script` WHERE `map_id` = 469 AND `event` = 0 AND `script_id` = 4690012;
INSERT INTO `map_player_script`
(`map_id`, `event`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(469, 0, 4690012, 10070024, 0, 'a player enters Blackwing Lair with Razorgore done: the six bosses after him loaded (inst:836-847)');

UPDATE `quest_template` SET `StartScript` = 8730, `RequiredCondition` = 229240 WHERE `entry` = 8730;
-- A gameobject's state as it spawns (AC3; the table from ac3_gameobject_spawn_state_whole.sql).
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232302 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232300 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232297 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232296 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232299 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232228 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232229 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232230 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232231 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232232 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232233 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232234 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232235 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232236 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232237 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232238 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232239 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232240 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232241 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232242 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232243 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232244 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232245 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232246 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232247 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232248 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232249 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232250 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232251 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232252 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232253 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232254 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232255 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232256 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232257 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 67867 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232793 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232794 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232795 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232796 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232797 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232798 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232799 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232800 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232801 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232802 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232803 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232804 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232805 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232806 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232807 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232808 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232809 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232810 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232811 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232812 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232813 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232814 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232815 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232816 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232817 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232818 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232819 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232820 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232821 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232822 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232823 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232824 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232825 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232826 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232827 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232828 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232829 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232830 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232793 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232794 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232795 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232796 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232797 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232798 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232799 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232800 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232801 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232802 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232803 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232804 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232805 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232806 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232807 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232808 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232809 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232810 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232811 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232812 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232813 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232814 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232815 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232816 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232817 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232818 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232819 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232820 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232821 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232822 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232823 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232824 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232825 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232826 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232827 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232828 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232829 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232830 AND `ord` = 1;
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(232302, 0, 532000, 0, 0, 0, 0, 0, 'Razorgore''s exit door: open once he is done'),
(232300, 0, 532001, 0, 0, 0, 0, 0, 'Vaelastrasz''s door: open once he is done'),
(232297, 0, 3704, -1, 0, 0, 1, 0, 'Broodlord Lashlayer''s door: gone once he is done'),
(232296, 0, 230040, 0, 0, 0, 0, 0, 'Chromaggus''s side door: open once he is done'),
(232299, 0, 230040, 0, 0, 0, 0, 0, 'Chromaggus''s exit door: open once he is done'),
(232228, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232229, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232230, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232231, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232232, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232233, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232234, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232235, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232236, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232237, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232238, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232239, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232240, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232241, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232242, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232243, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232244, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232245, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232246, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232247, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232248, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232249, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232250, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232251, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232252, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232253, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232254, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232255, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232256, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(232257, 0, 532000, -1, 0, 0, 1, 0, 'Razorgore''s egg: gone once he is done'),
(67867, 0, 532000, -1, 0, 0, 1, 0, 'the Orb of Domination: gone once Razorgore is done'),
(232793, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232794, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232795, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232796, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232797, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232798, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232799, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232800, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232801, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232802, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232803, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232804, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232805, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232806, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232807, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232808, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232809, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232810, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232811, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232812, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232813, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232814, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232815, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232816, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232817, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232818, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232819, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232820, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232821, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232822, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232823, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232824, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232825, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232826, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232827, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232828, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232829, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232830, 0, 3704, -1, 0, 0, 1, 0, 'a Suppression Device: gone once Lashlayer is done'),
(232793, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232794, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232795, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232796, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232797, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232798, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232799, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232800, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232801, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232802, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232803, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232804, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232805, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232806, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232807, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232808, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232809, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232810, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232811, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232812, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232813, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232814, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232815, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232816, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232817, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232818, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232819, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232820, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232821, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232822, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232823, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232824, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232825, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232826, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232827, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232828, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232829, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s'),
(232830, 1, 43001, -1, 0, 0, 0, 4690280, 'a Suppression Device spawned: its first check in 6-12 s');

-- The generic store's slots (AC7; the table from ac7_instance_data_slot.sql).
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 0;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 1;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 2;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 3;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 4;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 5;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 6;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 7;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 8;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 9;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 10;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 11;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 18;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 19;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 20;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 21;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 22;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 12;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 13;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 14;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 15;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 16;
DELETE FROM `instance_data_slot` WHERE `map` = 469 AND `slot` = 17;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(469, 0, 19, 'Razorgore the Untamed (1 in progress, 2 failed, 3 done)'),
(469, 1, 19, 'Vaelastrasz the Corrupt (1 in progress, 2 failed, 3 done)'),
(469, 2, 19, 'Broodlord Lashlayer (1 in progress, 2 failed, 3 done)'),
(469, 3, 19, 'Firemaw (1 in progress, 2 failed, 3 done)'),
(469, 4, 19, 'Ebonroc (1 in progress, 2 failed, 3 done)'),
(469, 5, 19, 'Flamegor (1 in progress, 2 failed, 3 done)'),
(469, 6, 19, 'Chromaggus (1 in progress, 2 failed, 3 done)'),
(469, 7, 19, 'Nefarian (1 in progress, 2 failed, 3 done)'),
(469, 8, 17, 'Vaelastrasz''s room: its event (3 done, the technicians run)'),
(469, 9, 0, 'the Scepter run (kept as the instance loads)'),
(469, 10, 4, 'Razorgore''s eggs broken'),
(469, 11, 4, 'Razorgore''s egg event (2 failed, 3 done)'),
(469, 18, 4, 'Razorgore - the wait left on his timer event 1243510 while he is possessed'),
(469, 19, 4, 'Razorgore - the wait left on his timer event 1243511 while he is possessed'),
(469, 20, 4, 'Razorgore - the wait left on his timer event 1243512 while he is possessed'),
(469, 21, 4, 'Razorgore - the wait left on his timer event 1243513 while he is possessed'),
(469, 22, 4, 'Razorgore - the wait left on his timer event 1243515 while he is possessed'),
(469, 12, 16, 'Chromaggus - the first breath (the spell index + 1)'),
(469, 13, 16, 'Chromaggus - the second breath (the spell index + 1)'),
(469, 14, 16, 'Victor Nefarius - the first drake kind (the index + 1)'),
(469, 15, 16, 'Victor Nefarius - the second drake kind (the index + 1)'),
(469, 16, 0, 'the Scepter run - the taunts made (6 = the last, the fail comes next)'),
(469, 17, 0, 'the Scepter run - the clock left (ms)');
DELETE FROM `conditions` WHERE `condition_entry` IN (469103, 469105, 469118, 469136, 469137, 469139, 469141, 469147, 469148, 469149, 469151, 469152, 469153, 469155, 469158, 469159, 469165, 469166, 469170, 469173, 469174, 469175, 469176, 469177, 469178, 469179, 469182, 469184, 469187, 469188, 469189, 469190, 469194, 469195, 469197, 469198, 469199, 469210, 469215, 469216, 469217, 469218, 469219, 469220, 469221, 469223, 469224, 469225, 469226, 469227, 469228, 469229, 469231, 469233, 469234, 469235, 469238, 469239, 469241, 469242, 469243, 469245, 469247, 469251, 469255, 469260, 469261, 469262, 469263, 469264, 469265, 469266, 469267, 469268, 469270, 469272, 469273, 469274, 469276, 469277, 469278, 469279, 469280, 469282, 469283, 469284, 469285, 469287, 469291, 469297, 469298, 469299, 469300, 469301, 469306, 469307, 469308, 469309, 469310, 469312, 469314, 469316, 469318, 469320, 469322, 469324, 469326, 469328, 469329, 469330, 469331, 469332, 469333, 469334, 469335, 469336, 469337, 469338, 469339, 469340, 469341, 469342, 469343, 469344, 469345, 469346, 469347, 469348, 469349, 469350, 469351, 469352, 469353, 469354, 469355, 469356, 469357, 469358, 469359, 469360, 469361, 469362, 469363, 469364, 469365, 469366, 469367, 469368, 469369, 469370, 469371, 469372, 469373, 469374, 469375, 469376, 469377, 469378, 469379, 469380, 469381, 469382, 469383, 469384, 469385, 469386, 469387, 469388, 469389, 469390, 469391, 469392, 469393, 469394, 469395, 469396, 469397, 469398, 469399, 469400, 469401, 469402, 469403, 469404, 469405, 469406, 469407, 469408, 469409, 469410, 469411, 469412, 469413, 469414, 469415, 469416, 469417, 469418, 469419, 469420, 469421, 469422, 469423, 469424, 469425, 469426, 469427, 469428, 469429, 469430, 469431, 469432, 469433, 469434, 469435, 469436, 469437, 469438, 469439, 469440, 469441, 469442, 469443, 469444, 469445, 469446, 469447, 469448, 469449, 469450, 469451, 469452, 469453, 469454, 469455, 469456, 469457, 469458, 469459, 469460, 469461, 469464, 469466, 469467, 469468, 469469, 469470, 469471, 469472, 469473, 469474, 469475, 469478, 469479, 469481, 469482, 469484, 469485, 469487, 469488, 469489, 469492, 469495, 469498, 469501, 469507, 469509, 469514, 469515, 469516, 469517, 469518, 469519, 469520, 469524, 469525, 469526, 469527, 469528, 469529, 469530, 10469100, 10469115, 10469132, 10469161, 10469162, 10469172, 10469185, 10469237, 10469289, 10469290, 10469302, 10469303, 10469304, 10469305, 10469462, 10469465, 10469476, 10469490, 10469493, 10469496, 10469499, 10469502, 10469504, 10469511, 10469521);
-- Whatever an older apply left of the condition ids of this dungeon, once nothing names it (never an id this build or another file writes; an AND before its parts: three passes).
DELETE c0 FROM `conditions` c0 WHERE (c0.`condition_entry` BETWEEN 469000 AND 469999 OR c0.`condition_entry` BETWEEN 10469000 AND 10469999) AND c0.`condition_entry` NOT IN (469000, 469103, 469105, 469110, 469118, 469136, 469137, 469139, 469141, 469147, 469148, 469149, 469151, 469152, 469153, 469155, 469158, 469159, 469165, 469166, 469168, 469170, 469173, 469174, 469175, 469176, 469177, 469178, 469179, 469181, 469182, 469184, 469186, 469187, 469188, 469189, 469190, 469192, 469194, 469195, 469196, 469197, 469198, 469199, 469210, 469215, 469216, 469217, 469218, 469219, 469220, 469221, 469223, 469224, 469225, 469226, 469227, 469228, 469229, 469231, 469233, 469234, 469235, 469238, 469239, 469241, 469242, 469243, 469244, 469245, 469247, 469251, 469255, 469260, 469261, 469262, 469263, 469264, 469265, 469266, 469267, 469268, 469270, 469272, 469273, 469274, 469276, 469277, 469278, 469279, 469280, 469282, 469283, 469284, 469285, 469287, 469291, 469297, 469298, 469299, 469300, 469301, 469306, 469307, 469308, 469309, 469310, 469312, 469314, 469316, 469318, 469320, 469322, 469324, 469326, 469328, 469329, 469330, 469331, 469332, 469333, 469334, 469335, 469336, 469337, 469338, 469339, 469340, 469341, 469342, 469343, 469344, 469345, 469346, 469347, 469348, 469349, 469350, 469351, 469352, 469353, 469354, 469355, 469356, 469357, 469358, 469359, 469360, 469361, 469362, 469363, 469364, 469365, 469366, 469367, 469368, 469369, 469370, 469371, 469372, 469373, 469374, 469375, 469376, 469377, 469378, 469379, 469380, 469381, 469382, 469383, 469384, 469385, 469386, 469387, 469388, 469389, 469390, 469391, 469392, 469393, 469394, 469395, 469396, 469397, 469398, 469399, 469400, 469401, 469402, 469403, 469404, 469405, 469406, 469407, 469408, 469409, 469410, 469411, 469412, 469413, 469414, 469415, 469416, 469417, 469418, 469419, 469420, 469421, 469422, 469423, 469424, 469425, 469426, 469427, 469428, 469429, 469430, 469431, 469432, 469433, 469434, 469435, 469436, 469437, 469438, 469439, 469440, 469441, 469442, 469443, 469444, 469445, 469446, 469447, 469448, 469449, 469450, 469451, 469452, 469453, 469454, 469455, 469456, 469457, 469458, 469459, 469460, 469461, 469464, 469466, 469467, 469468, 469469, 469470, 469471, 469472, 469473, 469474, 469475, 469478, 469479, 469481, 469482, 469484, 469485, 469487, 469488, 469489, 469492, 469495, 469498, 469501, 469507, 469509, 469514, 469515, 469516, 469517, 469518, 469519, 469520, 469524, 469525, 469526, 469527, 469528, 469529, 469530, 10469100, 10469115, 10469132, 10469161, 10469162, 10469172, 10469185, 10469237, 10469289, 10469290, 10469302, 10469303, 10469304, 10469305, 10469462, 10469465, 10469476, 10469490, 10469493, 10469496, 10469499, 10469502, 10469504, 10469511, 10469521) AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND c0.`condition_entry` IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = c0.`condition_entry`) OR (c.`type` = 80 AND c.`value1` = c0.`condition_entry`));
DELETE c0 FROM `conditions` c0 WHERE (c0.`condition_entry` BETWEEN 469000 AND 469999 OR c0.`condition_entry` BETWEEN 10469000 AND 10469999) AND c0.`condition_entry` NOT IN (469000, 469103, 469105, 469110, 469118, 469136, 469137, 469139, 469141, 469147, 469148, 469149, 469151, 469152, 469153, 469155, 469158, 469159, 469165, 469166, 469168, 469170, 469173, 469174, 469175, 469176, 469177, 469178, 469179, 469181, 469182, 469184, 469186, 469187, 469188, 469189, 469190, 469192, 469194, 469195, 469196, 469197, 469198, 469199, 469210, 469215, 469216, 469217, 469218, 469219, 469220, 469221, 469223, 469224, 469225, 469226, 469227, 469228, 469229, 469231, 469233, 469234, 469235, 469238, 469239, 469241, 469242, 469243, 469244, 469245, 469247, 469251, 469255, 469260, 469261, 469262, 469263, 469264, 469265, 469266, 469267, 469268, 469270, 469272, 469273, 469274, 469276, 469277, 469278, 469279, 469280, 469282, 469283, 469284, 469285, 469287, 469291, 469297, 469298, 469299, 469300, 469301, 469306, 469307, 469308, 469309, 469310, 469312, 469314, 469316, 469318, 469320, 469322, 469324, 469326, 469328, 469329, 469330, 469331, 469332, 469333, 469334, 469335, 469336, 469337, 469338, 469339, 469340, 469341, 469342, 469343, 469344, 469345, 469346, 469347, 469348, 469349, 469350, 469351, 469352, 469353, 469354, 469355, 469356, 469357, 469358, 469359, 469360, 469361, 469362, 469363, 469364, 469365, 469366, 469367, 469368, 469369, 469370, 469371, 469372, 469373, 469374, 469375, 469376, 469377, 469378, 469379, 469380, 469381, 469382, 469383, 469384, 469385, 469386, 469387, 469388, 469389, 469390, 469391, 469392, 469393, 469394, 469395, 469396, 469397, 469398, 469399, 469400, 469401, 469402, 469403, 469404, 469405, 469406, 469407, 469408, 469409, 469410, 469411, 469412, 469413, 469414, 469415, 469416, 469417, 469418, 469419, 469420, 469421, 469422, 469423, 469424, 469425, 469426, 469427, 469428, 469429, 469430, 469431, 469432, 469433, 469434, 469435, 469436, 469437, 469438, 469439, 469440, 469441, 469442, 469443, 469444, 469445, 469446, 469447, 469448, 469449, 469450, 469451, 469452, 469453, 469454, 469455, 469456, 469457, 469458, 469459, 469460, 469461, 469464, 469466, 469467, 469468, 469469, 469470, 469471, 469472, 469473, 469474, 469475, 469478, 469479, 469481, 469482, 469484, 469485, 469487, 469488, 469489, 469492, 469495, 469498, 469501, 469507, 469509, 469514, 469515, 469516, 469517, 469518, 469519, 469520, 469524, 469525, 469526, 469527, 469528, 469529, 469530, 10469100, 10469115, 10469132, 10469161, 10469162, 10469172, 10469185, 10469237, 10469289, 10469290, 10469302, 10469303, 10469304, 10469305, 10469462, 10469465, 10469476, 10469490, 10469493, 10469496, 10469499, 10469502, 10469504, 10469511, 10469521) AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND c0.`condition_entry` IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = c0.`condition_entry`) OR (c.`type` = 80 AND c.`value1` = c0.`condition_entry`));
DELETE c0 FROM `conditions` c0 WHERE (c0.`condition_entry` BETWEEN 469000 AND 469999 OR c0.`condition_entry` BETWEEN 10469000 AND 10469999) AND c0.`condition_entry` NOT IN (469000, 469103, 469105, 469110, 469118, 469136, 469137, 469139, 469141, 469147, 469148, 469149, 469151, 469152, 469153, 469155, 469158, 469159, 469165, 469166, 469168, 469170, 469173, 469174, 469175, 469176, 469177, 469178, 469179, 469181, 469182, 469184, 469186, 469187, 469188, 469189, 469190, 469192, 469194, 469195, 469196, 469197, 469198, 469199, 469210, 469215, 469216, 469217, 469218, 469219, 469220, 469221, 469223, 469224, 469225, 469226, 469227, 469228, 469229, 469231, 469233, 469234, 469235, 469238, 469239, 469241, 469242, 469243, 469244, 469245, 469247, 469251, 469255, 469260, 469261, 469262, 469263, 469264, 469265, 469266, 469267, 469268, 469270, 469272, 469273, 469274, 469276, 469277, 469278, 469279, 469280, 469282, 469283, 469284, 469285, 469287, 469291, 469297, 469298, 469299, 469300, 469301, 469306, 469307, 469308, 469309, 469310, 469312, 469314, 469316, 469318, 469320, 469322, 469324, 469326, 469328, 469329, 469330, 469331, 469332, 469333, 469334, 469335, 469336, 469337, 469338, 469339, 469340, 469341, 469342, 469343, 469344, 469345, 469346, 469347, 469348, 469349, 469350, 469351, 469352, 469353, 469354, 469355, 469356, 469357, 469358, 469359, 469360, 469361, 469362, 469363, 469364, 469365, 469366, 469367, 469368, 469369, 469370, 469371, 469372, 469373, 469374, 469375, 469376, 469377, 469378, 469379, 469380, 469381, 469382, 469383, 469384, 469385, 469386, 469387, 469388, 469389, 469390, 469391, 469392, 469393, 469394, 469395, 469396, 469397, 469398, 469399, 469400, 469401, 469402, 469403, 469404, 469405, 469406, 469407, 469408, 469409, 469410, 469411, 469412, 469413, 469414, 469415, 469416, 469417, 469418, 469419, 469420, 469421, 469422, 469423, 469424, 469425, 469426, 469427, 469428, 469429, 469430, 469431, 469432, 469433, 469434, 469435, 469436, 469437, 469438, 469439, 469440, 469441, 469442, 469443, 469444, 469445, 469446, 469447, 469448, 469449, 469450, 469451, 469452, 469453, 469454, 469455, 469456, 469457, 469458, 469459, 469460, 469461, 469464, 469466, 469467, 469468, 469469, 469470, 469471, 469472, 469473, 469474, 469475, 469478, 469479, 469481, 469482, 469484, 469485, 469487, 469488, 469489, 469492, 469495, 469498, 469501, 469507, 469509, 469514, 469515, 469516, 469517, 469518, 469519, 469520, 469524, 469525, 469526, 469527, 469528, 469529, 469530, 10469100, 10469115, 10469132, 10469161, 10469162, 10469172, 10469185, 10469237, 10469289, 10469290, 10469302, 10469303, 10469304, 10469305, 10469462, 10469465, 10469476, 10469490, 10469493, 10469496, 10469499, 10469502, 10469504, 10469511, 10469521) AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = c0.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = c0.`condition_entry`) OR (`command` IN (61, 63, 69) AND c0.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = c0.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = c0.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND c0.`condition_entry` IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = c0.`condition_entry`) OR (c.`type` = 80 AND c.`value1` = c0.`condition_entry`));
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(469103, 1, 22436, 0, 0, 0, 3),
(10469100, -1, 800033, 1000, 469103, 0, 0),
(469105, 1, 22436, 0, 0, 0, 1),
(469118, 1, 23620, 0, 0, 0, 1),
(10469132, -1, 532003, 33003, 33004, 0, 0),
(469136, 68, 420, 1, 0, 0, 2),
(469137, -1, 469110, 469136, 0, 0, 0),
(469139, 68, 420, 1, 0, 0, 3),
(469141, -1, 469136, 349002, 0, 0, 0),
(469147, 34, 10, 30, 1, 0, 0),
(469148, -1, 469147, 109037, 0, 0, 0),
(469149, 16, 12435, 0, 0, 0, 0),
(469151, -1, 469149, 48002, 0, 0, 0),
(469152, 1, 23958, 0, 0, 0, 3),
(469153, 77, 2, 0, 0, 0, 1),
(469155, -1, 469152, 469153, 119, 109037, 0),
(469158, 1, 19832, 0, 0, 0, 0),
(469159, 1, 19832, 0, 0, 0, 2),
(10469161, -1, 822002, 531071, 0, 0, 0),
(10469162, -1, 822002, 109037, 0, 0, 0),
(469165, 54, -7596, -1053, 408, 80, 1),
(469166, -1, 229525, 469159, 0, 0, 0),
(469170, -1, 469165, 469168, 0, 0, 0),
(10469172, -1, 43001, 533219, 109037, 0, 0),
(469173, 76, 12, 250, 12422, 0, 0),
(469174, 71, 2, 40, 1, 0, 0),
(469175, 76, 12, 250, 12422, 0, 1),
(469176, 71, 2, 40, 1, 0, 1),
(469177, -1, 469173, 469176, 0, 0, 0),
(469178, -1, 469175, 469174, 0, 0, 0),
(469179, -1, 469175, 469176, 0, 0, 0),
(469182, -1, 116, 469181, 0, 0, 0),
(469184, 76, 1, 250, 14453, 1, 1),
(10469185, -1, 533140, 469184, 0, 0, 0),
(469187, 54, -7596, -1053, 408, 100, 1),
(469188, 68, 420, 0, 0, 0, 0),
(469189, -2, 469187, 469188, 0, 0, 0),
(469190, -1, 43001, 349002, 469186, 469189, 0),
(10469115, -1, 469110, 531080, 0, 0, 0),
(469194, -1, 469110, 469192, 0, 0, 0),
(469195, 34, 9, 0, 0, 0, 1),
(469197, -1, 116, 469196, 469118, 0, 0),
(469198, 77, 16, 0, 0, 0, 1),
(469199, 71, 0, 44859, 2, 0, 2),
(469210, 34, 13, 5, 0, 0, 0),
(469215, 1, 23153, 0, 0, 0, 2),
(469216, 1, 23154, 0, 0, 0, 2),
(469217, 1, 23155, 0, 0, 0, 2),
(469218, 1, 23170, 0, 0, 0, 2),
(469219, 1, 23169, 0, 0, 0, 2),
(469220, -1, 469215, 469216, 469217, 469218, 0),
(469221, 1, 23174, 0, 0, 0, 2),
(469223, -1, 469220, 469219, 26906, 0, 0),
(469224, 28, 0, 0, 0, 0, 3),
(469225, -1, 469220, 469219, 469224, 0, 0),
(469226, 1, 23174, 0, 0, 0, 3),
(469227, -1, 26906, 469226, 0, 0, 0),
(469228, 1, 23174, 0, 0, 0, 1),
(469229, 38, 54, 2, 1, 0, 0),
(469231, -1, 469229, 409407, 0, 0, 0),
(469233, 55, 0, 0, 0, 0, 1),
(469234, 1, 23174, 0, 0, 0, 0),
(469235, 71, 1, 2000, 1, 0, 0),
(10469237, -1, 43001, 533295, 0, 0, 0),
(469238, -1, 43001, 116, 0, 0, 0),
(469239, 33, 469, 0, 0, 0, 0),
(469241, 71, 3, 40, 1, 0, 2),
(469242, 71, 3, 41, 2, 0, 2),
(469243, 71, 3, 42, 1, 0, 2),
(469245, -1, 469239, 469244, 0, 0, 0),
(469247, -1, 469239, 230050, 0, 0, 0),
(469251, 34, 14, 2, 0, 0, 0),
(469255, 34, 14, 4, 0, 0, 0),
(469260, 1, 22667, 0, 0, 0, 1),
(469261, -1, 85, 469260, 0, 0, 0),
(469262, 1, 22667, 0, 0, 0, 0),
(469263, -1, 85, 469262, 0, 0, 0),
(469264, -1, 469239, 469241, 0, 0, 0),
(469265, -1, 469239, 469243, 0, 0, 0),
(469266, 34, 16, 5, 2, 0, 0),
(469267, 34, 16, 6, 0, 0, 0),
(469268, -1, 469239, 229241, 0, 0, 0),
(469270, -1, 229241, 329132, 0, 0, 0),
(469272, -1, 229241, 229218, 0, 0, 0),
(469273, 34, 16, 2, 0, 0, 0),
(469274, -1, 229241, 469273, 0, 0, 0),
(469276, -1, 229241, 409316, 0, 0, 0),
(469277, 34, 16, 4, 0, 0, 0),
(469278, -1, 229241, 469277, 0, 0, 0),
(469279, -1, 229241, 469266, 0, 0, 0),
(469280, -1, 229241, 469267, 0, 0, 0),
(469282, -1, 469239, 329006, 0, 0, 0),
(469283, 1, 10612, 0, 0, 0, 0),
(469284, 1, 10610, 0, 0, 0, 1),
(469285, -1, 469283, 469284, 0, 0, 0),
(469287, 34, 9, 1, 0, 0, 1),
(10469289, -2, 469287, 531603, 0, 0, 0),
(10469290, -1, 229241, 531082, 0, 0, 0),
(469291, 9, 8730, 1, 0, 0, 0),
(469297, 71, 3, 4, 0, 0, 2),
(469298, 71, 3, 5, 0, 0, 2),
(469299, 71, 3, 6, 0, 0, 2),
(469300, 71, 3, 7, 0, 0, 2),
(469301, 71, 3, 8, 0, 0, 2),
(10469302, -1, 409407, 531413, 0, 0, 0),
(10469303, -1, 409407, 531312, 0, 0, 0),
(10469304, -1, 409407, 531070, 0, 0, 0),
(10469305, -1, 409407, 531313, 0, 0, 0),
(469306, -1, 409407, 469297, 0, 0, 0),
(469307, -1, 409407, 469298, 0, 0, 0),
(469308, -1, 409407, 469299, 0, 0, 0),
(469309, -1, 409407, 469300, 0, 0, 0),
(469310, -1, 409407, 469301, 0, 0, 0),
(469312, -1, 116, 98, 0, 0, 0),
(469314, -1, 116, 106, 0, 0, 0),
(469316, -1, 116, 96, 0, 0, 0),
(469318, -1, 116, 100, 0, 0, 0),
(469320, -1, 116, 94, 0, 0, 0),
(469322, -1, 116, 92, 0, 0, 0),
(469324, -1, 116, 90, 0, 0, 0),
(469326, -1, 116, 67, 0, 0, 0),
(469328, -1, 116, 89, 0, 0, 0),
(469329, 16, 2523, 0, 0, 0, 2),
(469330, 16, 2630, 0, 0, 0, 2),
(469331, 16, 2992, 0, 0, 0, 2),
(469332, 16, 3527, 0, 0, 0, 2),
(469333, 16, 3560, 0, 0, 0, 2),
(469334, 16, 3573, 0, 0, 0, 2),
(469335, 16, 3579, 0, 0, 0, 2),
(469336, 16, 3844, 0, 0, 0, 2),
(469337, 16, 3902, 0, 0, 0, 2),
(469338, 16, 3903, 0, 0, 0, 2),
(469339, 16, 3904, 0, 0, 0, 2),
(469340, 16, 3906, 0, 0, 0, 2),
(469341, 16, 3907, 0, 0, 0, 2),
(469342, 16, 3908, 0, 0, 0, 2),
(469343, 16, 3909, 0, 0, 0, 2),
(469344, 16, 3911, 0, 0, 0, 2),
(469345, 16, 3912, 0, 0, 0, 2),
(469346, 16, 3913, 0, 0, 0, 2),
(469347, 16, 3968, 0, 0, 0, 2),
(469348, 16, 5873, 0, 0, 0, 2),
(469349, 16, 5874, 0, 0, 0, 2),
(469350, 16, 5879, 0, 0, 0, 2),
(469351, 16, 5913, 0, 0, 0, 2),
(469352, 16, 5919, 0, 0, 0, 2),
(469353, 16, 5920, 0, 0, 0, 2),
(469354, 16, 5921, 0, 0, 0, 2),
(469355, 16, 5922, 0, 0, 0, 2),
(469356, 16, 5923, 0, 0, 0, 2),
(469357, 16, 5924, 0, 0, 0, 2),
(469358, 16, 5925, 0, 0, 0, 2),
(469359, 16, 5926, 0, 0, 0, 2),
(469360, 16, 5927, 0, 0, 0, 2),
(469361, 16, 5929, 0, 0, 0, 2),
(469362, 16, 5950, 0, 0, 0, 2),
(469363, 16, 6012, 0, 0, 0, 2),
(469364, 16, 6016, 0, 0, 0, 2),
(469365, 16, 6017, 0, 0, 0, 2),
(469366, 16, 6110, 0, 0, 0, 2),
(469367, 16, 6111, 0, 0, 0, 2),
(469368, 16, 6386, 0, 0, 0, 2),
(469369, 16, 7366, 0, 0, 0, 2),
(469370, 16, 7367, 0, 0, 0, 2),
(469371, 16, 7368, 0, 0, 0, 2),
(469372, 16, 7398, 0, 0, 0, 2),
(469373, 16, 7399, 0, 0, 0, 2),
(469374, 16, 7400, 0, 0, 0, 2),
(469375, 16, 7402, 0, 0, 0, 2),
(469376, 16, 7403, 0, 0, 0, 2),
(469377, 16, 7412, 0, 0, 0, 2),
(469378, 16, 7413, 0, 0, 0, 2),
(469379, 16, 7414, 0, 0, 0, 2),
(469380, 16, 7415, 0, 0, 0, 2),
(469381, 16, 7416, 0, 0, 0, 2),
(469382, 16, 7423, 0, 0, 0, 2),
(469383, 16, 7424, 0, 0, 0, 2),
(469384, 16, 7425, 0, 0, 0, 2),
(469385, 16, 7464, 0, 0, 0, 2),
(469386, 16, 7465, 0, 0, 0, 2),
(469387, 16, 7466, 0, 0, 0, 2),
(469388, 16, 7467, 0, 0, 0, 2),
(469389, 16, 7468, 0, 0, 0, 2),
(469390, 16, 7469, 0, 0, 0, 2),
(469391, 16, 7483, 0, 0, 0, 2),
(469392, 16, 7484, 0, 0, 0, 2),
(469393, 16, 7486, 0, 0, 0, 2),
(469394, 16, 7487, 0, 0, 0, 2),
(469395, 16, 7785, 0, 0, 0, 2),
(469396, 16, 7844, 0, 0, 0, 2),
(469397, 16, 7845, 0, 0, 0, 2),
(469398, 16, 8179, 0, 0, 0, 2),
(469399, 16, 8510, 0, 0, 0, 2),
(469400, 16, 9637, 0, 0, 0, 2),
(469401, 16, 9687, 0, 0, 0, 2),
(469402, 16, 9688, 0, 0, 0, 2),
(469403, 16, 9689, 0, 0, 0, 2),
(469404, 16, 10183, 0, 0, 0, 2),
(469405, 16, 10217, 0, 0, 0, 2),
(469406, 16, 10218, 0, 0, 0, 2),
(469407, 16, 10467, 0, 0, 0, 2),
(469408, 16, 10557, 0, 0, 0, 2),
(469409, 16, 11100, 0, 0, 0, 2),
(469410, 16, 11101, 0, 0, 0, 2),
(469411, 16, 12141, 0, 0, 0, 2),
(469412, 16, 14465, 0, 0, 0, 2),
(469413, 16, 14466, 0, 0, 0, 2),
(469414, 16, 14667, 0, 0, 0, 2),
(469415, 16, 14751, 0, 0, 0, 2),
(469416, 16, 14752, 0, 0, 0, 2),
(469417, 16, 14987, 0, 0, 0, 2),
(469418, 16, 15304, 0, 0, 0, 2),
(469419, 16, 15363, 0, 0, 0, 2),
(469420, 16, 15463, 0, 0, 0, 2),
(469421, 16, 15464, 0, 0, 0, 2),
(469422, 16, 15803, 0, 0, 0, 2),
(469423, 16, 29483, 0, 0, 0, 2),
(469424, 16, 52144, 0, 0, 0, 2),
(469425, -2, 469329, 469330, 469331, 469332, 0),
(469426, -2, 469333, 469334, 469335, 469336, 0),
(469427, -2, 469337, 469338, 469339, 469340, 0),
(469428, -2, 469341, 469342, 469343, 469344, 0),
(469429, -2, 469345, 469346, 469347, 469348, 0),
(469430, -2, 469349, 469350, 469351, 469352, 0),
(469431, -2, 469353, 469354, 469355, 469356, 0),
(469432, -2, 469357, 469358, 469359, 469360, 0),
(469433, -2, 469361, 469362, 469363, 469364, 0),
(469434, -2, 469365, 469366, 469367, 469368, 0),
(469435, -2, 469369, 469370, 469371, 469372, 0),
(469436, -2, 469373, 469374, 469375, 469376, 0),
(469437, -2, 469377, 469378, 469379, 469380, 0),
(469438, -2, 469381, 469382, 469383, 469384, 0),
(469439, -2, 469385, 469386, 469387, 469388, 0),
(469440, -2, 469389, 469390, 469391, 469392, 0),
(469441, -2, 469393, 469394, 469395, 469396, 0),
(469442, -2, 469397, 469398, 469399, 469400, 0),
(469443, -2, 469401, 469402, 469403, 469404, 0),
(469444, -2, 469405, 469406, 469407, 469408, 0),
(469445, -2, 469409, 469410, 469411, 469412, 0),
(469446, -2, 469413, 469414, 469415, 469416, 0),
(469447, -2, 469417, 469418, 469419, 469420, 0),
(469448, -2, 469421, 469422, 469423, 469424, 0),
(469449, -2, 469425, 469426, 469427, 469428, 0),
(469450, -2, 469429, 469430, 469431, 469432, 0),
(469451, -2, 469433, 469434, 469435, 469436, 0),
(469452, -2, 469437, 469438, 469439, 469440, 0),
(469453, -2, 469441, 469442, 469443, 469444, 0),
(469454, -2, 469445, 469446, 469447, 469448, 0),
(469455, -2, 469449, 469450, 469451, 469452, 0),
(469456, -2, 469453, 469454, 0, 0, 0),
(469457, -2, 469455, 469456, 0, 0, 1),
(469458, 38, 59, 2, 0, 0, 0),
(469459, 1, 23603, 0, 0, 0, 1),
(469460, -1, 469457, 469458, 469459, 0, 0),
(469461, 71, 2, 1, 0, 0, 1),
(10469462, -1, 533219, 469461, 0, 0, 0),
(469464, 1, 23410, 0, 0, 0, 0),
(10469465, -1, 531072, 469464, 0, 0, 0),
(469466, 38, 39, 2, 0, 0, 0),
(469467, 1, 10405, 0, 0, 0, 1),
(469468, -1, 116, 469466, 469467, 0, 0),
(469469, 38, 40, 1, 0, 0, 0),
(469470, -1, 116, 469469, 0, 0, 0),
(469471, 1, 10461, 0, 0, 0, 1),
(469472, -1, 116, 469466, 469471, 0, 0),
(469473, 1, 10612, 0, 0, 0, 1),
(469474, -1, 116, 469466, 469473, 0, 0),
(469475, 1, 22285, 0, 0, 0, 1),
(10469476, -1, 533219, 469475, 0, 0, 0),
(469478, 1, 22287, 0, 0, 0, 1),
(469479, -1, 229537, 469478, 0, 0, 0),
(469481, 1, 22286, 0, 0, 0, 1),
(469482, -1, 229538, 469481, 0, 0, 0),
(469484, 1, 22283, 0, 0, 0, 1),
(469485, -1, 229539, 469484, 0, 0, 0),
(469487, 1, 22288, 0, 0, 0, 1),
(469488, -1, 229540, 469487, 0, 0, 0),
(469489, 1, 22277, 0, 0, 0, 1),
(10469490, -1, 531072, 469489, 0, 0, 0),
(469492, 1, 22278, 0, 0, 0, 1),
(10469493, -1, 531073, 469492, 0, 0, 0),
(469495, 1, 22279, 0, 0, 0, 1),
(10469496, -1, 533386, 469495, 0, 0, 0),
(469498, 1, 22280, 0, 0, 0, 1),
(10469499, -1, 533387, 469498, 0, 0, 0),
(469501, 1, 22281, 0, 0, 0, 1),
(10469502, -1, 533388, 469501, 0, 0, 0),
(10469504, -1, 409413, 531601, 0, 0, 0),
(469507, 71, 0, 43000, 1, 0, 2),
(469509, -1, 43001, 189002, 0, 0, 0),
(10469511, -1, 116, 469181, 469198, 800033, 0),
(469514, -1, 43001, 35017, 0, 0, 0),
(469515, 8, 7761, 0, 0, 0, 0),
(469516, -1, 43001, 121, 469515, 0, 0),
(469517, 16, 14022, 0, 0, 0, 0),
(469518, 16, 14023, 0, 0, 0, 0),
(469519, 16, 14024, 0, 0, 0, 0),
(469520, 16, 14025, 0, 0, 0, 0),
(10469521, -1, 43001, 10469132, 0, 0, 0),
(469524, 1, 22277, 0, 0, 0, 2),
(469525, 1, 22278, 0, 0, 0, 2),
(469526, 1, 22279, 0, 0, 0, 2),
(469527, 1, 22280, 0, 0, 0, 2),
(469528, 1, 22281, 0, 0, 0, 2),
(469529, -2, 469527, 469528, 0, 0, 0),
(469530, -2, 469524, 469525, 469526, 469529, 0);
