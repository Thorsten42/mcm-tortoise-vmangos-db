-- Stratholme (map 329), its bosses, the citizens, crystals, postboxes and crates: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/stratholme.py from d6_world; stratholme_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names (AM1). The world picks the mode, not a switch on a running world:
-- with mod-stratholme loaded the C++ runs -- a script found by name comes first -- and these rows stay idle (the
-- map's rows, and the rules and steps of units with no script name, wait for the rows' store: condition 63
-- reversed); without it the names find no script and the creatures run these rows (their ai_name).
--
-- B287 box 2 (Claude outputs/b287-stratholme-rows-spec.md): the rest of mod-stratholme as rows, so the module can go.
-- The C++ keeps its script names; the world picks the mode (the paragraph above). Deviations from the C++ and from
-- the spec, numbered, for whoever tests it:
--  1. Map 329's instance store is the generic instance_data_slot (17 slots, the C++ indices); the Baron run's 45 min clock is
--     lost on a restart; the abominations are counted in slot 13; the long chains run on Ysida's trigger 16100 (Q2), which
--     sits in a grid that may not be loaded.
--  2. The Black Guard summon is centred on y -3379.567 (the C++), not the spec's -3381.567; the slaughter-undead box is
--     centred on (3931.1, -3382.8), half-width 1.5. The spec's cond 329100 is the shared 43001 of black_morass_as_rows.sql.
--  3. The rat traps fire within 6 yd of the spot (C++ 5.5; whole yards) and a pet does not set them off (Q4); their timers run
--     on the trigger, not as GO_TIMER on a gate. The Unforgiven fires within 10 yd, integer coordinates.
--  4. The Mindless Undead's home is a fixed point (MoveRandom is not ported). The walk loop picks Bile 31 % / Venom 69 %; a
--     creature walks at most once (20).
--  5. The chest of To Wake the Ashbringer has no owner and keeps no rotation (Q5); one chest within 500 yd of the asking
--     player is a best-effort check on the player step. The test is the C++'s: the quest 20002 incomplete and 20001
--     complete (the spec said rewarded). The Baron's Aurius is summoned by the Baron, not the quest player.
--  6. A22's CORPSE_DESPAWN (5) is not CORPSE_TIMED (6). Conditions 329046 and 329047 are replaced by new ids (Maleki's drain
--     also tests his own mana). The Ysida and Ultimatum casts are cast by the player on himself, triggered.
--  7. Haunting Phantoms (aura_event_script 16336): four fixed periods of 30, 50, 70 or 90 s instead of one drawn per aura (Q3);
--     two citizens applying the aura on one player run two loops. A loop ends with the aura or when the holder leaves the map.
--  8. Aurius (10917 and 10931): a killing blow stops at 1 hp and he feigns (EVENT_T_DAMAGE_TAKEN, clamp), each one again
--     (the C++ feigns once a life); the spec's INVINCIBILITY is not built. The feign does not break the aura interrupt the C++
--     FakeDeath removes. 10931 also feigns with the Baron under 20 % (19 in whole percent). Second pass (A22-5): the C++'s
--     AttackStart(Baron) on every tick is one ATTACK_START at the summon plus ADD_THREAT 75 of 1000000 on the Baron (an add that
--     out-damages him takes no victim from Aurius, the C++ never called SelectHostileTarget), and rule 1093143 (TIMER_OOC 1 s)
--     re-runs that script after an evade while the Baron is above 19 %, his event is on (7 = 1) and he is not lying dead; the
--     feign leaves object data 0 = 1 on him as the C++'s stand-state test, which the rule reads (condition 71 with SWAP: a step
--     condition reads the final target, the Baron). Not in rows: the re-attack on every tick while he is in combat (it does
--     nothing, the victim is held). A22-6: the fight's faction 250 is hostile both ways, where the C++'s 1080 is neutral to
--     the Baron, so the fight also sets UNIT_FLAG_IMMUNE_TO_NPC on him and the feign clears it: no creature takes him as a
--     victim (the Baron took him to 1 hp in 8 s on i3-20261029-145821), his own attack on the Baron still passes.
--  9. Baroness Anastari (10436, EventAI) by phases: 0 she fights, 1 she possesses (invisible, held), 2 the 13, 15, 16 or 18 s
--     wait. A blocked phase freezes a timer. The release check first fires 1 s after the possession (C++ 2 s) on later
--     possessions; the player is put back with his threat. Second pass: he also gets his health percent back (A22-2: kept in
--     her object data 3 at every possession; the C++ memo was taken once a fight, so a second victim got the first one's
--     number: proven wrong, the rows keep a memo per possession); she returns to where the fight was (A22-3: her x, y, z in
--     her object data 0-2 at the first possession of a fight, position type 14 at the release, o 0; the evade clears data 0, as
--     Reset did); and her Silence timer goes back to 13 s only when the release's Silence cast took (A22-4: the cast last, with
--     ABORT_ON_FAILURE, then SET_EVENT_TIMER 1043642). The threat snapshot is THREAT_STORE 98 for the possessed player alone:
--     the C++'s five-slot loop gave the first player on her list the threat twice and the others nothing (A22-1: no change). If
--     the possessed player leaves the world she stays out of view until she evades (the C++ too). The EVADE rule also frees
--     every charmed player. Her rules carry no event-level gate. A dead victim fails the health step silently (the C++ IsAlive).
--     A refused possession is tried again at the next update, as the C++ does (rule 1043643 precise).
--     A refused Possess (SH2 item 6) brings her back to the spot she cast from: a World Trigger (15384) summoned there before
--     the teleport runs 3290113, which moves her onto it unless she is hidden (the cast took) and then despawns it.
-- 10. Balnazzar's Mind Control puts the second's threat aside before the cast and gets it back from aura_event_script
--     (17405, event 1): the AC10 pattern. Mind Blast is cast in both forms (the spec's 'phase 0 only' is wrong against the C++).
--     Phases: 0 Dathrohan, 2 the 4 s change (every spell held), 1 Balnazzar (the spec's masks, redone for three phases).
-- 11. The Scarlet Citadel's Dathrohan is asked of every player in the zone (START_ON_ZONE; the C++: the whole map), the unique
--     distance stays 500 (the spec's 200: the check is around the asking player). Item 82000 is missing: unreachable (Q7).
--     329066 is CONDITION_NONE with CONDITION_FLAG_REVERSE_RESULT (never met), the C++'s HasItemCount(82000) on an item that
--     does not exist: an item condition naming 82000 is skipped at load ("non-existent item") and leaves 10329064's AND dangling. value1 = its own entry only to keep the tuple unique (unique_conditions: 70044, Uldaman's
--     rows, already holds 0/0/0/0/0 flags 1); CONDITION_NONE reads no value.
-- 12. Willey and Maleki stand off on 3D distance (the C++ is 2D). Maleki's range is 20 yd under 60 % of health or 50 % of
--     mana (the drain test, the C++'s NeedMoveCloser), else 40 yd (sh-rows D8: conditions 329154-10329159).
-- 13. Barthilas: Furious Anger is blocked from 107 s (the 26th cast is at 105 s, the 27th would be 109 s; the spec's 105 s
--     would drop the 26th); his other timers run on through it, as the C++ does since SH2 item 21.
-- 14. Atiesh drops his staff to Disarm (676) and Riposte (14251) only; the C++ takes any spell with a MOD_DISARM aura.
--     Red Lightning (24240) comes 1 s after his spawn (the C++: his first update), when the client has him.
-- 15. Citizens: phase 2 means 'has evaded once' (the spec's phase 1 is the tagged phase); a dance in a fight evades once,
--     then dances; the rude emote slaps within 5 yd, else the rude emote (14: the spec's 23 is flex). The dance answer is
--     the emote state 10 (EMOTE sets a state id as UNIT_NPC_EMOTESTATE; no command sends it once as SMSG_EMOTE as the C++
--     HandleEmoteCommand does), so the citizen dances on and no 'emote 10' is on the wire.
-- 16. The courtyard guardsman (guid 54070) brings Timmy once per life as the C++: its Reset takes the spawner flag from the
--     spawn guid again (SH2 item 8: an evade no longer costs Timmy) and the guardsman is gone at once (DeleteLater). The spec's
--     SET_RESPAWN_DELAY is not built: the C++ sets 9999999 on Timmy, a temporary summon, which never respawns.
-- 17. The attunement Dathrohan (2000092), the one that needs item 82000: only its phase ONE runs in the C++ (the outer if is
--     on IsPhase() == ONE; after the 75 % summon only melee is left), so the spec's phases 2-5 (events 245-246) are not built.
--     Holy Light (25292) and Holy Shock (25902) cast with a custom base value (sh-rows D2, CAST_SPELL mode 2): Holy Light at
--     495000, his template's maximum health (the C++ reads it at the cast); Holy Shock at 3250, where the C++ draws 3000-3500
--     per cast. The Fallen Spirits get no MoveChase. His ids
--     are 14009240-14009246 (creature_ai_scripts.id is a mediumint: the spec's 200009240 overflows); the horsemen's spirits
--     14009340-14009641. A GM within 3 yd of a spirit is knocked back as in the C++.
-- 18. The Silver Hand and the scarlet spirit have no template, so no rows. The Haunting Phantoms, Aurius and Anastari rows
--     need the four tables the prelude creates when the world lacks them.
-- 19. The crystals count their acolytes within 75 yd (the C++ 50): the rows' COND_NEARBY_CREATURE measures 3D from the edges,
--     the C++ AllCreaturesOfEntryInRange 2D; the acolytes stand on the stairs 47-51.5 yd off in 3D (sh-rows-r5, r269 CR1).
-- 20. The walk-down timer is event 1610041 of Ysida's trigger, a precise timer while alive, as the C++ has one: every
--     aggro of an abomination, a Black Guard Sentry or a Mindless Undead sets it to 20 s (the C++ SPECIAL), each pick to
--     45 s (a Bile Spewer) or 35-40 s (a Venom Belcher), an evade (4 = 2) disarms it, as the C++ FAIL zeroes it
--     (3291057). The pick runs while slot 4 is 4 or 1. It is one draw among every abomination never picked, of both
--     kinds, dead or alive, fighting or not, within 533 yd (the grid search's reach, the C++ list is map-wide), as the
--     C++ draws from its list; the pick is marked (object data 0 = 1) and never picked again, as the C++ takes it off
--     its list. Only a live pick out of combat walks; a dead or fighting one still costs the tick and sets the next by
--     its kind. With none left the timer is not set again (the C++ zeroes it). Ramstein's evade (1043902) does not stop
--     it: no abomination lives then.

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

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10384;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10385;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10415;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10418;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10435;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10436;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10437;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10438;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10439;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10808;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10812;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10917;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10931;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10997;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11122;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11136;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11143;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 16100;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 16387;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 2000092;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 2000093;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 2000094;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 2000095;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 2000096;

-- Conditions an earlier version of this migration wrote: gone first, so their unique keys are free.
DELETE FROM `conditions` WHERE `condition_entry` IN (10329001);
DELETE FROM `conditions` WHERE `condition_entry` IN (329007, 329010, 329011, 329020, 329043, 329044, 329045, 329050, 329060, 329062, 329063, 329065, 329066, 329102, 329103, 329104, 329105, 329106, 329107, 329108, 329111, 329112, 329113, 329114, 329115, 329116, 329117, 329118, 329119, 329120, 329121, 329122, 329124, 329125, 329126, 329127, 329128, 329129, 329131, 329133, 329134, 329136, 329139, 329140, 329141, 329142, 329143, 329144, 329146, 329147, 329148, 329149, 329150, 329151, 329154, 329160, 329161, 329162, 329163, 329164, 10329003, 10329005, 10329061, 10329064, 10329101, 10329130, 10329135, 10329137, 10329138, 10329153, 10329155, 10329156, 10329158, 10329159, 329165, 329166, 1610042);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(10329101, -1, 43001, 469110, 230064, 0, 0),
(10329003, -1, 230000, 329004, 0, 0, 0),
(10329005, -1, 43001, 329006, 0, 0, 0),
(329007, -1, 230000, 229241, 0, 0, 0),
(329011, -1, 230000, 229240, 0, 0, 0),
(329010, 9, 5282, 1, 0, 0, 0),
(329102, 38, 5, 2, 0, 0, 1),
(329020, 20, 10399, 75, 0, 0, 3),
(329103, 38, 27, 2, 0, 0, 0),
(329104, -1, 329030, 329103, 189002, 0, 0),
(329105, -1, 329030, 329103, 189002, 0, 1),
(329043, 14, 0, 1494, 0, 0, 0),
(329106, 42, 49, 2, 0, 0, 2),
(329107, -2, 329042, 329106, 0, 0, 0),
(329108, 42, 10, 1, 0, 0, 2),
(329154, -2, 329042, 329106, 0, 0, 1),
(329165, 38, 19, 2, 1, 0, 0),
(329166, 38, 39, 2, 1, 0, 0),
(10329155, -1, 329166, 329154, 0, 0, 0),
(10329156, -2, 329165, 10329155, 0, 0, 0),
(10329158, -1, 329108, 10329156, 0, 0, 0),
(10329159, -1, 329108, 10329156, 0, 0, 1),
(329044, -1, 329043, 329040, 0, 0, 0),
(329045, -1, 329043, 329040, 0, 0, 1),
(329111, -1, 329107, 329044, 0, 0, 0),
(329112, -1, 329107, 329045, 0, 0, 0),
(329050, 52, 54070, 0, 0, 0, 0),
(329060, 1, 12098, 0, 0, 0, 1),
(329062, 9, 20001, 2, 0, 0, 0),
(329063, 8, 20001, 0, 0, 0, 0),
(10329061, -2, 329062, 329063, 0, 0, 0),
(329065, 9, 20002, 1, 0, 0, 0),
(329066, 0, 329066, 0, 0, 0, 1),
(10329064, -1, 329065, 10329061, 329066, 0, 2),
(329113, -1, 43001, 230064, 0, 0, 0),
(329114, -1, 43001, 298, 0, 0, 0),
(329115, -2, 3678, 298, 0, 0, 0),
(329116, -1, 43001, 329115, 0, 0, 0),
(329117, -2, 3678, 298, 0, 0, 1),
(329160, -1, 43001, 230063, 0, 0, 0),
(329121, 34, 13, 13, 0, 0, 0),
(329122, -1, 43001, 329121, 0, 0, 0),
(329124, -1, 43001, 329123, 0, 0, 0),
(329125, 34, 7, 4, 0, 0, 0),
(329126, -1, 43001, 329125, 0, 0, 0),
(329127, 34, 0, 2, 0, 0, 1),
(329128, -1, 43001, 329127, 0, 0, 0),
(329129, 66, 361229, -333539, 6, 0, 0),
(10329130, -1, 43001, 329129, 429066, 0, 0),
(329131, 66, 391988, -354734, 6, 0, 0),
(329133, -1, 43001, 329131, 329132, 0, 0),
(329134, 54, 3713, -3429, 131, 10, 0),
(10329135, -1, 43001, 329134, 807020, 0, 0),
(329136, 1, 16336, 0, 0, 0, 0),
(10329137, -1, 43001, 818013, 0, 0, 0),
(10329138, -1, 43001, 818013, 309401, 0, 0),
(329139, 34, 7, 0, 0, 0, 1),
(329140, -1, 43001, 209070, 329139, 0, 0),
(329141, 16, 10917, 0, 0, 0, 0),
(329142, -1, 43001, 329141, 0, 0, 0),
(329143, 41, 30, 1, 0, 0, 0),
(329144, -1, 85, 329143, 0, 0, 0),
(329146, 1, 17244, 0, 0, 0, 1),
(329147, -2, 329145, 329146, 0, 0, 0),
(329148, 21, 5000050, 500, 0, 0, 1),
(329149, -1, 329065, 329062, 329148, 0, 0),
(329150, 56, 0, 3, 0, 0, 2),
(329151, 41, 19, 2, 0, 0, 1),
(10329153, -1, 43001, 818013, 329151, 329152, 0),
(329161, 16, 10416, 0, 0, 0, 2),
(329163, 16, 10417, 0, 0, 0, 2),
(329164, -2, 329161, 329163, 0, 0, 0),
(1610042, -1, 329164, 229525, 0, 0, 0);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230000, 62, 0, 0, 0, 0, 1),
(532003, 34, 3, 3, 0, 0, 0),
(10230209, -1, 43001, 532003, 0, 0, 0),
(33003, 34, 4, 3, 0, 0, 0),
(230210, -1, 43001, 33003, 0, 0, 0),
(469110, 34, 8, 3, 0, 0, 0),
(230064, 34, 4, 3, 0, 0, 1),
(230040, 34, 6, 3, 0, 0, 0),
(429057, -1, 43001, 230040, 0, 0, 0),
(329002, 34, 0, 0, 0, 0, 0),
(10230228, -1, 43001, 329002, 0, 0, 0),
(329004, 34, 9, 3, 0, 0, 1),
(329006, 34, 9, 4, 0, 0, 0),
(229241, 34, 9, 1, 0, 0, 0),
(229240, 34, 9, 0, 0, 0, 0),
(509001, 43, 0, 0, 0, 0, 2),
(409020, 38, 5, 2, 0, 0, 0),
(329030, 38, 8, 1, 0, 0, 0),
(189002, 37, 0, 0, 0, 0, 0),
(329040, 42, 1, 1, 0, 0, 0),
(329042, 41, 59, 2, 0, 0, 2),
(450028, 38, 40, 2, 0, 0, 0),
(814037, 38, 20, 2, 0, 0, 0),
(230063, 34, 4, 1, 0, 0, 1),
(329123, 34, 14, 5, 0, 0, 0),
(822002, 34, 0, 1, 0, 0, 0),
(10035004, -1, 43001, 822002, 0, 0, 0),
(429066, 34, 15, 0, 0, 0, 0),
(329132, 34, 16, 0, 0, 0, 0),
(807020, 34, 10, 0, 0, 0, 0),
(818013, 34, 7, 1, 0, 0, 0),
(309401, 41, 19, 2, 0, 0, 0),
(209070, 34, 5, 0, 0, 0, 1),
(229525, 71, 0, 0, 0, 0, 0),
(329145, 41, 24, 2, 0, 0, 0),
(309413, 31, 46, 33554432, 0, 0, 1),
(329152, 71, 0, 0, 0, 0, 2);

DELETE FROM `broadcast_text` WHERE `entry` IN (329101, 329102, 329103, 329104, 329110, 329201, 329202, 329203, 329204, 329205, 329206, 329207, 329208, 329209, 329210, 329220, 329230);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(329101, 'Thanks to Egan', 'Thanks to Egan', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(329102, 'Rivendare must die', 'Rivendare must die', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(329103, 'Who you gonna call?', 'Who you gonna call?', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(329104, 'Don''t cross those beams!', 'Don''t cross those beams!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(329110, 'An Ash''ari Crystal has been toppled! Restore the ziggurat before the Slaughterhouse is vulnerable!', 'An Ash''ari Crystal has been toppled! Restore the ziggurat before the Slaughterhouse is vulnerable!', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(329201, 'So you see fit to toy with the Lich King''s creations? Ramstein, be sure to give the intruders a proper greeting.', 'So you see fit to toy with the Lich King''s creations? Ramstein, be sure to give the intruders a proper greeting.', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(329202, 'Ramstein hunger for flesh!', 'Ramstein hunger for flesh!', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(329203, 'Who dares disturb our master?', 'Who dares disturb our master?', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(329204, 'Time to take matters into my own hands. Come. Enter my domain and challenge the might of the Scourge!', 'Time to take matters into my own hands. Come. Enter my domain and challenge the might of the Scourge!', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(329230, 'You did it... you''ve slain Baron Rivendare! The Argent Dawn shall hear of your valiant deeds!', 'You did it... you''ve slain Baron Rivendare! The Argent Dawn shall hear of your valiant deeds!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(329205, 'Intruders! More pawns of the Argent Dawn, no doubt. I already count one of their number among my prisoners. Withdraw from my domain before she is executed!', 'Intruders! More pawns of the Argent Dawn, no doubt. I already count one of their number among my prisoners. Withdraw from my domain before she is executed!', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(329206, 'You''re still here? Your foolishness is amusing! The Argent Dawn wench needn''t suffer in vain. Leave at once and she shall be spared!', 'You''re still here? Your foolishness is amusing! The Argent Dawn wench needn''t suffer in vain. Leave at once and she shall be spared!', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(329207, 'I shall take great pleasure in taking this poor wretch''s life! It''s not too late, she needn''t suffer in vain. Turn back and her death shall be merciful!', 'I shall take great pleasure in taking this poor wretch''s life! It''s not too late, she needn''t suffer in vain. Turn back and her death shall be merciful!', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(329208, 'Don''t worry about me! Slay this dreadful beast and cleanse this world of his foul taint!', 'Don''t worry about me! Slay this dreadful beast and cleanse this world of his foul taint!', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(329209, 'May this prisoner''s death serve as a warning. None shall defy the Scourge and live!', 'May this prisoner''s death serve as a warning. None shall defy the Scourge and live!', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(329210, 'My death means nothing.... light... will... prevail!', 'My death means nothing.... light... will... prevail!', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(329220, 'The Scarlet Crusade stands tall. Come minions of the Scourge and face the Light''s might!', 'The Scarlet Crusade stands tall. Come minions of the Scourge and face the Light''s might!', 1, 0, 0, 0, 0, 0, 0, 0, 0);

-- Existing rows taken away: the restore puts them back.
DELETE FROM `creature_ai_events` WHERE `id` = 1638701;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1638701;
DELETE FROM `creature_ai_events` WHERE `id` = 1638702;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1638702;
DELETE FROM `creature_ai_events` WHERE `id` = 1638703;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1638703;
DELETE FROM `creature_ai_events` WHERE `id` = 1041801;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1041801;
DELETE FROM `creature_ai_events` WHERE `id` = 1041802;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1041802;
DELETE FROM `creature_ai_events` WHERE `id` = 1041803;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1041803;
DELETE FROM `creature_ai_events` WHERE `id` = 1041804;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1041804;
DELETE FROM `generic_scripts` WHERE `id` = 3291012;
-- Ids an earlier version of this migration wrote: gone now.
DELETE FROM `creature_ai_events` WHERE `id` IN (1041840, 1093140);
-- Ids an earlier version of this migration wrote: gone now.
DELETE FROM `creature_ai_scripts` WHERE `id` IN (1041840, 1093140);
DELETE FROM `creature_ai_events` WHERE `id` IN (1038401, 1038402, 1038403, 1038411, 1038412, 1038413, 1038414, 1038415, 1038440, 1038441, 1038442, 1038501, 1038502, 1038503, 1038511, 1038512, 1038513, 1038514, 1038515, 1038540, 1038541, 1038542, 1039440, 1041501, 1041502, 1041811, 1041812, 1041813, 1041814, 1043501, 1043502, 1043503, 1043511, 1043512, 1043513, 1043514, 1043540, 1043541, 1043640, 1043641, 1043642, 1043643, 1043644, 1043645, 1043646, 1043711, 1043712, 1043713, 1043714, 1043811, 1043812, 1043813, 1043814, 1043815, 1043840, 1043841, 1043901, 1043902, 1043903, 1043911, 1043912, 1044040, 1080811, 1080812, 1081201, 1081202, 1081211, 1081212, 1081213, 1081214, 1081215, 1081221, 1081222, 1081223, 1081224, 1081231, 1091740, 1091741, 1091742, 1091743, 1093141, 1093142, 1093143, 1099701, 1099702, 1099703, 1099704, 1099711, 1099712, 1099713, 1099714, 1099715, 1099740, 1099741, 1099742, 1112201, 1113601, 1113602, 1114301, 1114302, 1114311, 1114312, 1114313, 1114314, 1114315, 1610040, 1610041, 1638711, 1638712, 1638713, 1638714, 1638715, 1638716, 1638740, 14009240, 14009241, 14009242, 14009243, 14009244, 14009245, 14009246, 14009340, 14009341, 14009440, 14009441, 14009540, 14009541, 14009640, 14009641);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(1610040, 16100, 43001, 11, 0, 100, 1, 0, 0, 0, 0, 1610040, 0, 0, 'Ysida''s trigger - an active object: the chains that run on it outlive a grid unload'),
(1610041, 16100, 0, 38, 0, 100, 128, 0, 0, 0, 0, 1610041, 0, 0, 'Ysida''s trigger - the abominations'' walk timer: the next one walks down'),
(1113601, 11136, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1113601, 0, 0, 'Freed Soul - one of his four lines'),
(1113602, 11136, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1113602, 0, 0, 'Freed Soul - one of his four lines'),
(1112201, 11122, 329010, 8, 2, 100, 0, 17368, -1, 0, 0, 1112201, 0, 0, 'Restless Soul - Egan''s Blaster from a player on The Restless Souls: freed in 5 s'),
(1038401, 10384, 0, 0, 0, 100, 1, 20000, 20000, 20000, 20000, 1038401, 0, 0, 'Spectral Citizen - Haunting Phantoms'),
(1038402, 10384, 0, 8, 2, 100, 0, 17368, -1, 0, 0, 1038402, 0, 0, 'Spectral Citizen - Egan''s Blaster: dead in 5 s, restless souls rising'),
(1038403, 10384, 0, 6, 5, 100, 0, 0, 0, 0, 0, 1038403, 0, 0, 'Spectral Citizen - dead, tagged: restless souls (100, 50, 33, 25 %)'),
(1038411, 10384, 0, 22, 0, 100, 1, 101, 0, 0, 0, 1038411, 0, 0, 'Spectral Citizen - waves back'),
(1038412, 10384, 0, 22, 0, 100, 1, 17, 0, 0, 0, 1038412, 0, 0, 'Spectral Citizen - bows back'),
(1038413, 10384, 0, 22, 0, 100, 1, 58, 0, 0, 0, 1038413, 0, 0, 'Spectral Citizen - flexes'),
(1038414, 10384, 999, 22, 0, 100, 1, 34, 0, 0, 0, 1038414, 0, 0, 'Spectral Citizen - dances'),
(1038440, 10384, 509001, 22, 6, 100, 1, 34, 0, 0, 0, 1038440, 0, 0, 'Spectral Citizen - dances in a fight, the first time: he evades'),
(1038442, 10384, 509001, 22, 3, 100, 1, 34, 0, 0, 0, 1038442, 0, 0, 'Spectral Citizen - dances in a fight, after the evade: he dances'),
(1038415, 10384, 409020, 22, 0, 100, 1, 77, 0, 0, 0, 1038415, 0, 0, 'Spectral Citizen - slaps the rude within reach'),
(1038441, 10384, 329102, 22, 0, 100, 1, 77, 0, 0, 0, 1038441, 0, 0, 'Spectral Citizen - the rude, out of reach: the rude emote'),
(1038501, 10385, 0, 0, 0, 100, 1, 20000, 20000, 20000, 20000, 1038501, 0, 0, 'Ghostly Citizen - Haunting Phantoms'),
(1038502, 10385, 0, 8, 2, 100, 0, 17368, -1, 0, 0, 1038502, 0, 0, 'Ghostly Citizen - Egan''s Blaster: dead in 5 s, restless souls rising'),
(1038503, 10385, 0, 6, 5, 100, 0, 0, 0, 0, 0, 1038503, 0, 0, 'Ghostly Citizen - dead, tagged: restless souls (100, 50, 33, 25 %)'),
(1038511, 10385, 0, 22, 0, 100, 1, 101, 0, 0, 0, 1038511, 0, 0, 'Ghostly Citizen - waves back'),
(1038512, 10385, 0, 22, 0, 100, 1, 17, 0, 0, 0, 1038512, 0, 0, 'Ghostly Citizen - bows back'),
(1038513, 10385, 0, 22, 0, 100, 1, 58, 0, 0, 0, 1038513, 0, 0, 'Ghostly Citizen - flexes'),
(1038514, 10385, 999, 22, 0, 100, 1, 34, 0, 0, 0, 1038514, 0, 0, 'Ghostly Citizen - dances'),
(1038540, 10385, 509001, 22, 6, 100, 1, 34, 0, 0, 0, 1038540, 0, 0, 'Ghostly Citizen - dances in a fight, the first time: he evades'),
(1038542, 10385, 509001, 22, 3, 100, 1, 34, 0, 0, 0, 1038542, 0, 0, 'Ghostly Citizen - dances in a fight, after the evade: he dances'),
(1038515, 10385, 409020, 22, 0, 100, 1, 77, 0, 0, 0, 1038515, 0, 0, 'Ghostly Citizen - slaps the rude within reach'),
(1038541, 10385, 329102, 22, 0, 100, 1, 77, 0, 0, 0, 1038541, 0, 0, 'Ghostly Citizen - the rude, out of reach: the rude emote'),
(1041501, 10415, 329020, 1, 0, 100, 1, 2000, 2000, 2000, 2000, 1041501, 0, 0, 'Ash''ari Crystal - its acolytes near all dead: it falls'),
(1041502, 10415, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1041502, 0, 0, 'Ash''ari Crystal - fallen: the zone hears it (12 = 1)'),
(1099701, 10997, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1099701, 0, 0, 'Cannon Master Willey - spawned: the gate open'),
(1099702, 10997, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1099702, 0, 0, 'Cannon Master Willey - evading: the gate open'),
(1099703, 10997, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1099703, 0, 0, 'Cannon Master Willey - aggro: the gate shut'),
(1099704, 10997, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1099704, 0, 0, 'Cannon Master Willey - dead: the gate open'),
(1099711, 10997, 0, 0, 0, 100, 9, 5000, 10000, 12000, 12000, 1099711, 0, 0, 'Cannon Master Willey - Pummel'),
(1099712, 10997, 0, 0, 0, 100, 9, 15000, 20000, 15000, 20000, 1099712, 0, 0, 'Cannon Master Willey - Knock Away'),
(1099713, 10997, 329030, 0, 0, 100, 9, 1000, 1000, 2500, 3500, 1099713, 0, 0, 'Cannon Master Willey - Shoot, his victim 8 yd off or more'),
(1099740, 10997, 329104, 0, 2, 100, 1, 500, 500, 500, 500, 1099740, 0, 0, 'Cannon Master Willey - stands: 8-27 yd in line of sight'),
(1099741, 10997, 329105, 0, 1, 100, 1, 500, 500, 500, 500, 1099741, 0, 0, 'Cannon Master Willey - chases: otherwise'),
(1099742, 10997, 329104, 4, 0, 100, 0, 0, 0, 0, 0, 1099742, 0, 0, 'Cannon Master Willey - aggro: stands at 8-27 yd in line of sight'),
(1099714, 10997, 0, 0, 0, 100, 1, 5000, 5000, 10000, 10000, 1099714, 0, 0, 'Cannon Master Willey - his riflemen, every 10 s'),
(1099715, 10997, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1099715, 0, 0, 'Cannon Master Willey - evading: his riflemen gone'),
(1638711, 16387, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1638711, 0, 0, 'Atiesh - spawned: Red Lightning, his staff'),
(1638712, 16387, 0, 0, 0, 100, 1, 1000, 1000, 1000, 1000, 1638712, 0, 0, 'Atiesh - 28340 kept up'),
(1638713, 16387, 0, 0, 0, 100, 1, 1000, 1000, 1000, 1000, 1638713, 0, 0, 'Atiesh - 12787 kept up'),
(1638714, 16387, 0, 0, 0, 100, 9, 15000, 15000, 15000, 25000, 1638714, 0, 0, 'Atiesh - Breath of Sargeras'),
(1638715, 16387, 0, 0, 0, 100, 9, 1000, 1000, 13000, 18000, 1638715, 0, 0, 'Atiesh - Shadow Bolt at a random attacker'),
(1638716, 16387, 0, 8, 0, 100, 0, 676, -1, 0, 0, 1638716, 0, 0, 'Atiesh - disarmed: the staff drops'),
(1638740, 16387, 0, 8, 0, 100, 0, 14251, -1, 0, 0, 1638740, 0, 0, 'Atiesh - disarmed by Riposte: the staff drops'),
(1043501, 10435, 0, 10, 0, 100, 1, 1, 10, 1000, 1000, 1043501, 0, 0, 'Magistrate Barthilas - a player near: he wakes'),
(1043502, 10435, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1043502, 0, 0, 'Magistrate Barthilas - his living form'),
(1043503, 10435, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1043503, 0, 0, 'Magistrate Barthilas - his dead form'),
(1043511, 10435, 0, 0, 2, 100, 1, 5000, 5000, 4000, 4000, 1043511, 0, 0, 'Magistrate Barthilas - Furious Anger'),
(1043540, 10435, 0, 0, 0, 100, 0, 107000, 107000, 0, 0, 1043540, 0, 0, 'Magistrate Barthilas - 107 s into the fight: Furious Anger is over (phase 1)'),
(1043541, 10435, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1043541, 0, 0, 'Magistrate Barthilas - evading: phase 0'),
(1043512, 10435, 0, 0, 0, 100, 1, 16000, 16000, 15000, 15000, 1043512, 0, 0, 'Magistrate Barthilas - Draining Blow'),
(1043513, 10435, 0, 0, 0, 100, 1, 12000, 12000, 15000, 15000, 1043513, 0, 0, 'Magistrate Barthilas - Crowd Pummel'),
(1043514, 10435, 0, 0, 0, 100, 1, 8000, 8000, 20000, 20000, 1043514, 0, 0, 'Magistrate Barthilas - Mighty Blow'),
(1043811, 10438, 0, 0, 0, 100, 9, 1000, 1000, 3500, 4500, 1043811, 0, 0, 'Maleki the Pallid - Frostbolt'),
(1043812, 10438, 0, 0, 0, 100, 9, 12000, 12000, 20000, 25000, 1043812, 0, 0, 'Maleki the Pallid - Ice Tomb, his victim''s threat dropped'),
(1043840, 10438, 10329158, 0, 0, 100, 129, 0, 0, 1, 1, 1043840, 0, 0, 'Maleki the Pallid - stands (every update): the victim within 40 yd (20 yd under 60 % of health or 50 % of mana, on the ground plane) and his mana 10 % or more'),
(1043841, 10438, 10329159, 0, 0, 100, 129, 0, 0, 1, 1, 1043841, 0, 0, 'Maleki the Pallid - chases (every update): the victim within 40 yd (20 yd under 60 % of health or 50 % of mana, on the ground plane) and his mana 10 % or more'),
(1043813, 10438, 329111, 0, 0, 100, 9, 4000, 4000, 12000, 18000, 1043813, 0, 0, 'Maleki the Pallid - under 60 % of health or 50 % of mana: Drain Mana'),
(1043815, 10438, 329112, 0, 0, 100, 9, 4000, 4000, 12000, 18000, 1043815, 0, 0, 'Maleki the Pallid - under 60 % of health or 50 % of mana: Drain Life'),
(1043814, 10438, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1043814, 0, 0, 'Maleki the Pallid - dead: done (3), his ziggurat open'),
(1043711, 10437, 0, 0, 0, 100, 9, 7000, 7000, 10000, 15000, 1043711, 0, 0, 'Nerub''enkan - Encasing Webs, his victim''s threat dropped'),
(1043712, 10437, 0, 0, 0, 100, 9, 15000, 15000, 15000, 20000, 1043712, 0, 0, 'Nerub''enkan - Pierce Armor'),
(1043713, 10437, 0, 0, 0, 100, 1, 3000, 3000, 6000, 10000, 1043713, 0, 0, 'Nerub''enkan - Raise Undead Scarab'),
(1043714, 10437, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1043714, 0, 0, 'Nerub''enkan - dead: done (2), his ziggurat open'),
(1114301, 11143, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1114301, 0, 0, 'Postmaster Malown - aggro: his line'),
(1114302, 11143, 0, 5, 0, 100, 1, 0, 0, 0, 0, 1114302, 0, 0, 'Postmaster Malown - a kill: his line'),
(1114311, 11143, 0, 0, 0, 65, 1, 19000, 19000, 19000, 19000, 1114311, 0, 0, 'Postmaster Malown - Wailing Dead'),
(1114312, 11143, 0, 0, 0, 45, 1, 8000, 8000, 8000, 8000, 1114312, 0, 0, 'Postmaster Malown - Backhand'),
(1114313, 11143, 0, 0, 0, 3, 1, 20000, 20000, 20000, 20000, 1114313, 0, 0, 'Postmaster Malown - Curse of Weakness'),
(1114314, 11143, 0, 0, 0, 3, 1, 22000, 22000, 22000, 22000, 1114314, 0, 0, 'Postmaster Malown - Curse of Tongues'),
(1114315, 11143, 0, 0, 0, 5, 1, 25000, 25000, 25000, 25000, 1114315, 0, 0, 'Postmaster Malown - Call of the Grave'),
(1043901, 10439, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1043901, 0, 0, 'Ramstein the Gorger - aggro: in progress (4), the gauntlet port shut'),
(1043902, 10439, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1043902, 0, 0, 'Ramstein the Gorger - evading: failed (4), the gauntlet port open'),
(1043903, 10439, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1043903, 0, 0, 'Ramstein the Gorger - dead: done (4), the slaughter'),
(1043911, 10439, 0, 0, 0, 100, 1, 3000, 3000, 7000, 7000, 1043911, 0, 0, 'Ramstein the Gorger - Trample'),
(1043912, 10439, 0, 0, 0, 100, 9, 12000, 12000, 10000, 10000, 1043912, 0, 0, 'Ramstein the Gorger - Knockout, his victim''s threat dropped'),
(1080811, 10808, 0, 0, 0, 100, 9, 7000, 7000, 12000, 12000, 1080811, 0, 0, 'Timmy the Cruel - Ravenous Claw'),
(1080812, 10808, 0, 2, 0, 100, 0, 9, 0, 0, 0, 1080812, 0, 0, 'Timmy the Cruel - Enrage under 10 %'),
(1041811, 10418, 0, 0, 0, 100, 9, 1000, 1000, 12000, 12000, 1041811, 0, 0, 'Crimson Guardsman - Shield Charge'),
(1041812, 10418, 0, 0, 0, 100, 9, 6000, 6000, 15000, 15000, 1041812, 0, 0, 'Crimson Guardsman - Disarm'),
(1041813, 10418, 0, 0, 0, 100, 9, 4000, 4000, 8000, 8000, 1041813, 0, 0, 'Crimson Guardsman - Shield Bash'),
(1041814, 10418, 329050, 6, 0, 100, 0, 0, 0, 0, 0, 1041814, 0, 0, 'Crimson Guardsman - the one at the courtyard dead: Timmy the Cruel'),
(1081201, 10812, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1081201, 0, 0, 'Grand Crusader Dathrohan - aggro: his yell'),
(1081202, 10812, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1081202, 0, 0, 'Grand Crusader Dathrohan - evading: Dathrohan again, phase 0'),
(1081211, 10812, 0, 0, 4, 100, 9, 6000, 6000, 15000, 20000, 1081211, 0, 0, 'Grand Crusader Dathrohan - Mind Blast'),
(1081212, 10812, 0, 0, 6, 100, 9, 8000, 8000, 12000, 12000, 1081212, 0, 0, 'Grand Crusader Dathrohan - Crusader''s Hammer'),
(1081213, 10812, 0, 0, 6, 100, 9, 12000, 12000, 15000, 15000, 1081213, 0, 0, 'Grand Crusader Dathrohan - Crusader Strike'),
(1081214, 10812, 0, 0, 6, 100, 9, 18000, 18000, 15000, 15000, 1081214, 0, 0, 'Grand Crusader Dathrohan - Holy Strike'),
(1081215, 10812, 0, 2, 6, 100, 0, 39, 0, 0, 0, 1081215, 0, 0, 'Grand Crusader Dathrohan - under 40 %: Balnazzar'),
(1081221, 10812, 0, 0, 5, 100, 1, 3000, 3000, 11000, 11000, 1081221, 0, 0, 'Balnazzar - Shadow Shock'),
(1081222, 10812, 0, 0, 5, 100, 9, 12000, 12000, 20000, 20000, 1081222, 0, 0, 'Balnazzar - Psychic Scream'),
(1081223, 10812, 0, 0, 5, 100, 9, 9000, 9000, 15000, 15000, 1081223, 0, 0, 'Balnazzar - Sleep on a random attacker but the first'),
(1081224, 10812, 0, 0, 5, 100, 9, 18000, 18000, 25000, 30000, 1081224, 0, 0, 'Balnazzar - Mind Control on the second in threat, not asleep'),
(1081231, 10812, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1081231, 0, 0, 'Balnazzar - dead: his line, the skeletons, the Scarlet Citadel''s Dathrohan for the quest'),
(1044040, 10440, 329113, 11, 0, 100, 1, 0, 0, 0, 0, 1044040, 0, 0, 'Baron Rivendare - spawned: not selectable and spawning until Ramstein is dead (4 = 3)'),
(1039440, 10394, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1039440, 0, 0, 'Black Guard Sentry - dead: one more (14 + 1); the fifth, the Baron calls'),
(1093141, 10931, 0, 37, 0, 100, 1, 0, 1, 0, 0, 1093141, 0, 0, 'Aurius - a killing blow: it stops at 1 hp and he feigns death'),
(1093142, 10931, 0, 0, 0, 100, 1, 1000, 1000, 1000, 1000, 1093142, 0, 0, 'Aurius - the Baron under 20 %: he feigns death'),
(1091740, 10917, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1091740, 0, 0, 'Aurius - spawned: his event not started (7 = 0)'),
(1091743, 10917, 0, 37, 0, 100, 1, 0, 1, 0, 0, 1091743, 0, 0, 'Aurius - a killing blow: it stops at 1 hp and he feigns death'),
(1091741, 10917, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1091741, 0, 0, 'Aurius - evading: his event not started (7 = 0)'),
(1091742, 10917, 329140, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 1091742, 0, 0, 'Aurius - the Baron fought (5 is not 0) and his event started (7 is not 0): gone from view'),
(1043640, 10436, 0, 0, 2, 100, 9, 1000, 1000, 4000, 4000, 1043640, 0, 0, 'Baroness Anastari - Banshee Wail'),
(1043641, 10436, 0, 0, 2, 100, 9, 11000, 11000, 18000, 18000, 1043641, 0, 0, 'Baroness Anastari - Banshee Curse'),
(1043642, 10436, 0, 0, 2, 100, 9, 13000, 13000, 13000, 18000, 1043642, 0, 0, 'Baroness Anastari - Silence on herself'),
(1043643, 10436, 0, 0, 6, 100, 137, 20001, 20001, 0, 0, 1043643, 0, 0, 'Baroness Anastari - phase 0: possesses a random player above 30 %'),
(1043644, 10436, 0, 0, 5, 100, 1, 2000, 2000, 1000, 1000, 1043644, 0, 0, 'Baroness Anastari - phase 1: the player under 25 % or without Possess: released'),
(1043645, 10436, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1043645, 0, 0, 'Baroness Anastari - dead: done (1 = 3), no one possessed, her ziggurat open'),
(1043646, 10436, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1043646, 0, 0, 'Baroness Anastari - evading: in view, hurt by anything, phase 0, no one possessed'),
(14009240, 2000092, 0, 4, 0, 100, 0, 0, 0, 0, 0, 14009240, 0, 0, 'Dathrohan (attunement) - aggro: "The Scarlet Crusade stands tall..."'),
(14009241, 2000092, 0, 0, 2, 100, 9, 10000, 10000, 10000, 10000, 14009241, 0, 0, 'Dathrohan (attunement) - Holy Strike'),
(14009245, 2000092, 0, 0, 2, 100, 1, 20000, 35000, 15000, 30000, 14009245, 0, 0, 'Dathrohan (attunement) - Holy Light on himself (495000, his maximum health)'),
(14009246, 2000092, 0, 0, 2, 100, 1, 20000, 20000, 20000, 20000, 14009246, 0, 0, 'Dathrohan (attunement) - Holy Shock on the last in threat (3250, the C++ draws 3000-3500)'),
(14009242, 2000092, 0, 2, 2, 100, 0, 75, 0, 0, 0, 14009242, 0, 0, 'Dathrohan (attunement) - under 75 %: his line, eight Fallen Spirits, then nothing but melee'),
(14009243, 2000092, 0, 6, 0, 100, 0, 0, 0, 0, 0, 14009243, 0, 0, 'Dathrohan (attunement) - dead: the Fallen Spirits gone'),
(14009244, 2000092, 0, 7, 0, 100, 0, 0, 0, 0, 0, 14009244, 0, 0, 'Dathrohan (attunement) - evading: the Fallen Spirits gone'),
(14009340, 2000093, 329150, 1, 0, 100, 1, 500, 500, 500, 500, 14009340, 0, 0, 'Highlord Mograine (spirit) - a player within 3 yd: Knockback'),
(14009341, 2000093, 329150, 0, 0, 100, 1, 500, 500, 500, 500, 14009341, 0, 0, 'Highlord Mograine (spirit) - a player within 3 yd: Knockback'),
(14009440, 2000094, 329150, 1, 0, 100, 1, 500, 500, 500, 500, 14009440, 0, 0, 'Sir Zeliek (spirit) - a player within 3 yd: Knockback'),
(14009441, 2000094, 329150, 0, 0, 100, 1, 500, 500, 500, 500, 14009441, 0, 0, 'Sir Zeliek (spirit) - a player within 3 yd: Knockback'),
(14009540, 2000095, 329150, 1, 0, 100, 1, 500, 500, 500, 500, 14009540, 0, 0, 'Thane Korth''azz (spirit) - a player within 3 yd: Knockback'),
(14009541, 2000095, 329150, 0, 0, 100, 1, 500, 500, 500, 500, 14009541, 0, 0, 'Thane Korth''azz (spirit) - a player within 3 yd: Knockback'),
(14009640, 2000096, 329150, 1, 0, 100, 1, 500, 500, 500, 500, 14009640, 0, 0, 'Lady Blaumeux (spirit) - a player within 3 yd: Knockback'),
(14009641, 2000096, 329150, 0, 0, 100, 1, 500, 500, 500, 500, 14009641, 0, 0, 'Lady Blaumeux (spirit) - a player within 3 yd: Knockback'),
(1093143, 10931, 0, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 1093143, 0, 0, 'Aurius - the Baron still above 19 % and his event on: back at the Baron');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (1038401, 1038402, 1038403, 1038411, 1038412, 1038413, 1038414, 1038415, 1038440, 1038441, 1038442, 1038501, 1038502, 1038503, 1038511, 1038512, 1038513, 1038514, 1038515, 1038540, 1038541, 1038542, 1039440, 1041501, 1041502, 1041811, 1041812, 1041813, 1041814, 1043501, 1043502, 1043503, 1043511, 1043512, 1043513, 1043514, 1043540, 1043541, 1043640, 1043641, 1043642, 1043643, 1043644, 1043645, 1043646, 1043711, 1043712, 1043713, 1043714, 1043811, 1043812, 1043813, 1043814, 1043815, 1043840, 1043841, 1043901, 1043902, 1043903, 1043911, 1043912, 1044040, 1080811, 1080812, 1081201, 1081202, 1081211, 1081212, 1081213, 1081214, 1081215, 1081221, 1081222, 1081223, 1081224, 1081231, 1091740, 1091741, 1091742, 1091743, 1093141, 1093142, 1093143, 1099701, 1099702, 1099703, 1099704, 1099711, 1099712, 1099713, 1099714, 1099715, 1099740, 1099741, 1099742, 1112201, 1113601, 1113602, 1114301, 1114302, 1114311, 1114312, 1114313, 1114314, 1114315, 1610040, 1610041, 1638711, 1638712, 1638713, 1638714, 1638715, 1638716, 1638740, 14009240, 14009241, 14009242, 14009243, 14009244, 14009245, 14009246, 14009340, 14009341, 14009440, 14009441, 14009540, 14009541, 14009640, 14009641);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1610040, 0, 0, 21, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ysida''s trigger - active'),
(1610041, 0, 0, 39, 3291006, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Ysida''s trigger - a Bile Spewer or a Venom Belcher walks down (instance_stratholme.cpp:930-935)'),
(1113601, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 329101, 329102, 329103, 329104, 0, 0, 0, 0, 0, 'Freed Soul - one of four lines'),
(1113602, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 329101, 329102, 329103, 329104, 0, 0, 0, 0, 0, 'Freed Soul - one of four lines'),
(1112201, 0, 0, 39, 3290003, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Restless Soul - freed'),
(1112201, 0, 1, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Restless Soul - tagged (phase 1)'),
(1038401, 0, 0, 15, 16336, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - Haunting Phantoms'),
(1038402, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - tagged (phase 1)'),
(1038402, 0, 1, 39, 3290008, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - dies in 5 s'),
(1038403, 0, 0, 39, 3290004, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - a restless soul, 100 %'),
(1038403, 0, 1, 39, 3290005, 0, 0, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - a restless soul, 50 %'),
(1038403, 0, 2, 39, 3290006, 0, 0, 0, 0, 0, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - a restless soul, 33 %'),
(1038403, 0, 3, 39, 3290007, 0, 0, 0, 0, 0, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - a restless soul, 25 %'),
(1038411, 0, 0, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - waves back'),
(1038412, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - bows back'),
(1038413, 0, 0, 1, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - flexes'),
(1038414, 0, 0, 1, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - dances'),
(1038440, 0, 0, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - phase 2: has evaded once'),
(1038440, 0, 1, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - evades'),
(1038442, 0, 0, 1, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - dances'),
(1038415, 0, 0, 15, 6754, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - Slap'),
(1038441, 0, 0, 1, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - rude'),
(1038501, 0, 0, 15, 16336, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - Haunting Phantoms'),
(1038502, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - tagged (phase 1)'),
(1038502, 0, 1, 39, 3290009, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - dies in 5 s'),
(1038503, 0, 0, 39, 3290004, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - a restless soul, 100 %'),
(1038503, 0, 1, 39, 3290005, 0, 0, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - a restless soul, 50 %'),
(1038503, 0, 2, 39, 3290006, 0, 0, 0, 0, 0, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - a restless soul, 33 %'),
(1038503, 0, 3, 39, 3290007, 0, 0, 0, 0, 0, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - a restless soul, 25 %'),
(1038511, 0, 0, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - waves back'),
(1038512, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - bows back'),
(1038513, 0, 0, 1, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - flexes'),
(1038514, 0, 0, 1, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - dances'),
(1038540, 0, 0, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - phase 2: has evaded once'),
(1038540, 0, 1, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - evades'),
(1038542, 0, 0, 1, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - dances'),
(1038515, 0, 0, 15, 6754, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - Slap'),
(1038541, 0, 0, 1, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - rude'),
(1041501, 0, 0, 48, 100, 1, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ash''ari Crystal - falls'),
(1041502, 0, 0, 37, 6, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ash''ari Crystal - one more down (6 + 1, the instance counted)'),
(1041502, 0, 1, 0, 6, 10399, 0, 0, 0, 0, 0, 0, 329110, 0, 0, 0, 0, 0, 0, 0, 0, 'Ash''ari Crystal - toppled (said as Thuzadin Acolyte)'),
(1041502, 0, 2, 37, 12, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ash''ari Crystal - one down (12 = 1)'),
(1041502, 0, 3, 80, 0, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 429057, 'Ash''ari Crystal - all three down: the gauntlet port open'),
(1041502, 0, 4, 80, 0, 0, 0, 0, 6908, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 429057, 'Ash''ari Crystal - all three down: the slaughter port open'),
(1041502, 0, 5, 0, 6, 10399, 0, 0, 0, 0, 0, 0, 6289, 0, 0, 0, 0, 0, 0, 0, 230040, 'Ash''ari Crystal - the slaughterhouse open (said as Thuzadin Acolyte)'),
(1099701, 0, 0, 80, 0, 0, 0, 0, 24059, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - the gate open'),
(1099702, 0, 0, 80, 0, 0, 0, 0, 24059, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - the gate open'),
(1099703, 0, 0, 80, 1, 0, 0, 0, 24059, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - the gate shut'),
(1099704, 0, 0, 80, 0, 0, 0, 0, 24059, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - the gate open'),
(1099711, 0, 0, 15, 15615, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - Pummel'),
(1099712, 0, 0, 15, 10101, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - Knock Away'),
(1099713, 0, 0, 15, 20463, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - Shoot, his victim 8 yd off or more'),
(1099740, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - stands: 8-27 yd in line of sight'),
(1099740, 0, 1, 44, 1, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - at range (phase 1)'),
(1099740, 0, 2, 20, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - stops where he stands'),
(1099741, 0, 0, 43, 1, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - chases: otherwise'),
(1099741, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - in melee (phase 0)'),
(1099742, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - aggro: stands at 8-27 yd in line of sight'),
(1099742, 0, 1, 44, 1, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - at range (phase 1)'),
(1099714, 0, 0, 39, 3290037, 3290038, 3290039, 0, 0, 0, 0, 0, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - one of the nine rifle sets'),
(1099715, 0, 0, 68, 3290040, 2, 11054, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - the riflemen gone'),
(1099715, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - evading: in melee again (phase 0)'),
(1638711, 0, 0, 39, 3291056, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Atiesh - Red Lightning in 1 s'),
(1638711, 0, 1, 19, 0, 0, 0, 0, 0, 0, 0, 0, 22738, -1, -1, 0, 0, 0, 0, 0, 0, 'Atiesh - his staff'),
(1638712, 0, 0, 15, 28340, 32, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Atiesh - 28340 kept up'),
(1638713, 0, 0, 15, 12787, 32, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Atiesh - 12787 kept up'),
(1638714, 0, 0, 15, 28352, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Atiesh - Breath of Sargeras'),
(1638715, 0, 0, 15, 19729, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Atiesh - Shadow Bolt at a random attacker'),
(1638716, 0, 0, 15, 28355, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Atiesh - the staff on the ground'),
(1638716, 0, 1, 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, 0, 0, 0, 0, 'Atiesh - unarmed'),
(1638740, 0, 0, 15, 28355, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Atiesh - the staff on the ground'),
(1638740, 0, 1, 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, 0, 0, 0, 0, 'Atiesh - unarmed'),
(1043501, 0, 0, 4, 46, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magistrate Barthilas - awake'),
(1043502, 0, 0, 23, 10433, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magistrate Barthilas - alive'),
(1043502, 0, 1, 4, 46, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magistrate Barthilas - spawning (B287: as the instance made him)'),
(1043503, 0, 0, 2, 131, 3637, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magistrate Barthilas - dead (the display field: a morph is refused on a dead unit)'),
(1043511, 0, 0, 15, 16791, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magistrate Barthilas - Furious Anger'),
(1043540, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magistrate Barthilas - phase 1'),
(1043541, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magistrate Barthilas - phase 0'),
(1043512, 0, 0, 15, 16793, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magistrate Barthilas - Draining Blow'),
(1043513, 0, 0, 15, 10887, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magistrate Barthilas - Crowd Pummel'),
(1043514, 0, 0, 15, 14099, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magistrate Barthilas - Mighty Blow'),
(1043811, 0, 0, 15, 17503, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maleki the Pallid - Frostbolt'),
(1043812, 0, 0, 15, 16869, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maleki the Pallid - Ice Tomb, his victim''s threat dropped'),
(1043840, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maleki the Pallid - stands'),
(1043841, 0, 0, 43, 1, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maleki the Pallid - chases'),
(1043813, 0, 0, 15, 17243, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maleki the Pallid - Drain Mana'),
(1043815, 0, 0, 15, 17238, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maleki the Pallid - Drain Life'),
(1043814, 0, 0, 37, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maleki the Pallid - done'),
(1043814, 0, 1, 80, 0, 0, 0, 0, 11416, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Maleki the Pallid - ziggurat 3 open'),
(1043711, 0, 0, 15, 4962, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nerub''enkan - Encasing Webs, his victim''s threat dropped'),
(1043712, 0, 0, 15, 6016, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nerub''enkan - Pierce Armor'),
(1043713, 0, 0, 39, 3290045, 3290044, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Nerub''enkan - crypt scarabs or an undead one'),
(1043714, 0, 0, 37, 2, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nerub''enkan - done'),
(1043714, 0, 1, 80, 0, 0, 0, 0, 11414, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Nerub''enkan - ziggurat 2 open'),
(1114301, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6504, 0, 0, 0, 0, 0, 0, 0, 0, 'Postmaster Malown - his aggro line'),
(1114302, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6530, 0, 0, 0, 0, 0, 0, 0, 0, 'Postmaster Malown - his kill line'),
(1114311, 0, 0, 15, 7713, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Postmaster Malown - Wailing Dead'),
(1114312, 0, 0, 15, 6253, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Postmaster Malown - Backhand'),
(1114313, 0, 0, 15, 8552, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Postmaster Malown - Curse of Weakness'),
(1114314, 0, 0, 15, 12889, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Postmaster Malown - Curse of Tongues'),
(1114315, 0, 0, 15, 17831, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Postmaster Malown - Call of the Grave'),
(1043901, 0, 0, 37, 4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ramstein - in progress'),
(1043901, 0, 1, 80, 1, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ramstein the Gorger - the gauntlet port shut'),
(1043902, 0, 0, 37, 4, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ramstein - failed'),
(1043902, 0, 1, 80, 0, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ramstein the Gorger - the gauntlet port open'),
(1043903, 0, 0, 37, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ramstein - done'),
(1043903, 0, 1, 39, 3291003, 0, 0, 0, 54416, 0, 9, 2, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ramstein the Gorger - the slaughter chain'),
(1043911, 0, 0, 15, 5568, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ramstein the Gorger - Trample'),
(1043912, 0, 0, 15, 17307, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ramstein the Gorger - Knockout, his victim''s threat dropped'),
(1043912, 0, 1, 29, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Ramstein the Gorger - his victim''s threat dropped'),
(1080811, 0, 0, 15, 17470, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Timmy the Cruel - Ravenous Claw'),
(1080812, 0, 0, 15, 8269, 34, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Timmy the Cruel - Enrage'),
(1041811, 0, 0, 15, 15749, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Crimson Guardsman - Shield Charge'),
(1041812, 0, 0, 15, 6713, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Crimson Guardsman - Disarm'),
(1041813, 0, 0, 15, 11972, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Crimson Guardsman - Shield Bash'),
(1041814, 0, 0, 10, 10808, 0, 0, 0, 0, 0, 0, 0, 0, 3290046, -1, 7, 3614.7, -3187.64, 131.406, 0, 0, 'Crimson Guardsman - Timmy the Cruel'),
(1041814, 0, 1, 18, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Crimson Guardsman - gone (the C++ DeleteLater)'),
(1081201, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6441, 0, 0, 0, 0, 0, 0, 0, 0, 'Grand Crusader Dathrohan - "Today you have unmade..."'),
(1081202, 0, 0, 27, 10812, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grand Crusader Dathrohan - his own entry'),
(1081202, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grand Crusader Dathrohan - phase 0'),
(1081211, 0, 0, 15, 17287, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grand Crusader Dathrohan - Mind Blast'),
(1081212, 0, 0, 15, 17286, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grand Crusader Dathrohan - Crusader''s Hammer'),
(1081213, 0, 0, 15, 17281, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grand Crusader Dathrohan - Crusader Strike'),
(1081214, 0, 0, 15, 17284, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grand Crusader Dathrohan - Holy Strike'),
(1081215, 0, 0, 15, 17288, 1, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grand Crusader Dathrohan - Balnazzar Transform, his casts broken'),
(1081215, 0, 1, 27, 10813, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grand Crusader Dathrohan - Balnazzar'),
(1081215, 0, 2, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - phase 2: the change, every spell held for 4 s'),
(1081215, 0, 3, 39, 3290047, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - his yell in 4 s, then phase 1'),
(1081221, 0, 0, 15, 17399, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - Shadow Shock'),
(1081222, 0, 0, 15, 13704, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - Psychic Scream'),
(1081223, 0, 0, 15, 12098, 32, 0, 0, 0, 0, 5, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - Sleep on a random attacker but the first'),
(1081224, 0, 0, 98, 0, 2, 0, 0, 0, 0, 2, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329060, 'Balnazzar - Mind Control: the second''s threat put aside (slot 2)'),
(1081224, 0, 1, 15, 17405, 0, 0, 0, 0, 0, 2, 24, 0, 0, 0, 0, 0, 0, 0, 0, 329060, 'Balnazzar - Mind Control on the second in threat, not asleep'),
(1081231, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6442, 0, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - "Damn you mortals!..."'),
(1081231, 0, 1, 39, 3290048, 3290049, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 1'),
(1081231, 0, 2, 39, 3290050, 3290051, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 2'),
(1081231, 0, 3, 39, 3290052, 3290053, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 3'),
(1081231, 0, 4, 39, 3290054, 3290055, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 4'),
(1081231, 0, 5, 39, 3290056, 3290057, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 5'),
(1081231, 0, 6, 39, 3290058, 3290059, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 6'),
(1081231, 0, 7, 39, 3290060, 3290061, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 7'),
(1081231, 0, 8, 39, 3290062, 3290063, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 8'),
(1081231, 0, 9, 39, 3290064, 3290065, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 9'),
(1081231, 0, 10, 39, 3290066, 3290067, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 10'),
(1081231, 0, 11, 39, 3290068, 3290069, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 11'),
(1081231, 0, 12, 39, 3290070, 3290071, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 12'),
(1081231, 0, 13, 39, 3290072, 3290073, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 13'),
(1081231, 0, 14, 39, 3290074, 3290075, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 14'),
(1081231, 0, 15, 39, 3290076, 3290077, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 15'),
(1081231, 0, 16, 39, 3290078, 3290079, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 16'),
(1081231, 0, 17, 39, 3290080, 3290081, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 17'),
(1081231, 0, 18, 39, 3290082, 3290083, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 18'),
(1081231, 0, 19, 39, 3290084, 3290085, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 19'),
(1081231, 0, 20, 39, 3290086, 3290087, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 20'),
(1081231, 0, 21, 39, 3290088, 3290089, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 21'),
(1081231, 0, 22, 39, 3290090, 3290091, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 22'),
(1081231, 0, 23, 39, 3290092, 3290093, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 23'),
(1081231, 0, 24, 39, 3290094, 3290095, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 24'),
(1081231, 0, 25, 39, 3290096, 3290097, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 25'),
(1081231, 0, 26, 39, 3290098, 3290099, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 26'),
(1081231, 0, 27, 39, 3290100, 3290101, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 27'),
(1081231, 0, 28, 39, 3290102, 3290103, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 28'),
(1081231, 0, 29, 39, 3290104, 3290105, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 29'),
(1081231, 0, 30, 39, 3290106, 3290107, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 30'),
(1081231, 0, 31, 39, 3290108, 3290109, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 31'),
(1081231, 0, 32, 39, 3290110, 3290111, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - a berserker or a guardian at point 32'),
(1081231, 0, 33, 92, 3290112, 2017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - every player in the zone asked (the C++: the whole map)'),
(1044040, 0, 0, 4, 46, 33554434, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Rivendare - not selectable, spawning'),
(1039440, 0, 0, 37, 14, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Black Guard Sentry - one more dead (14 + 1)'),
(1039440, 0, 1, 0, 0, 0, 10440, 0, 0, 0, 0, 0, 329204, 0, 0, 0, 0, 0, 0, 0, 329124, 'Baron Rivendare - "Time to take matters into my own hands..."'),
(1093141, 0, 0, 39, 3291046, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - feigns'),
(1093142, 0, 0, 39, 3291046, 0, 0, 0, 10440, 100, 8, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10329138, 'Aurius - feigns, the Baron nearly dead'),
(1091740, 0, 0, 37, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - 7 = 0'),
(1091743, 0, 0, 39, 3291046, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - feigns'),
(1091741, 0, 0, 37, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - 7 = 0'),
(1091742, 0, 0, 103, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - out of view'),
(1043640, 0, 0, 15, 16565, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - Banshee Wail'),
(1043641, 0, 0, 15, 16867, 32, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - Banshee Curse'),
(1043642, 0, 0, 15, 18327, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - Silence on herself'),
(1043643, 0, 0, 44, 0, 0, 0, 0, 0, 0, 2, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - needs a second on her threat list'),
(1043643, 0, 1, 107, 0, 0, 0, 0, 0, 0, 4, 8, 0, 0, 0, 0, 0, 0, 0, 0, 329144, 'Baroness Anastari - a random player above 30 %'),
(1043643, 0, 2, 98, 0, 3, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - the player''s threat put aside (slot 3)'),
(1043643, 0, 3, 114, 3, 0, 3, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - the player''s health percent kept (her object data 3)'),
(1043643, 0, 4, 114, 2, 3, 2, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 229525, 'Baroness Anastari - her place kept (z, object data 2), once a fight'),
(1043643, 0, 5, 114, 1, 2, 2, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 229525, 'Baroness Anastari - her place kept (y, object data 1), once a fight'),
(1043643, 0, 6, 114, 0, 1, 2, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 229525, 'Baroness Anastari - her place kept (x, object data 0), once a fight'),
(1043643, 0, 7, 10, 15384, 1000, 0, 0, 0, 0, 0, 4, 262160, 3290113, -1, 3, 0, 0, 0, 0, 0, 'Baroness Anastari - a carrier at her spot, for a refused Possess'),
(1043643, 0, 8, 6, 329, 4, 1, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - to the player'),
(1043643, 0, 9, 15, 17244, 0, 0, 0, 0, 0, 31, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - Possess'),
(1043643, 0, 10, 101, 3, 127, 1, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - nothing hurts her'),
(1043643, 0, 11, 4, 46, 33554432, 1, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - not selectable'),
(1043643, 0, 12, 103, 0, 1, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - out of view, no melee'),
(1043643, 0, 13, 44, 1, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - phase 1'),
(1043644, 0, 0, 44, 1, 0, 0, 0, 0, 0, 31, 24, 0, 0, 0, 0, 0, 0, 0, 0, 329147, 'Baroness Anastari - the check: the player is released'),
(1043644, 0, 1, 14, 17244, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - Possess off the player'),
(1043644, 0, 2, 94, 3, 9, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - the player''s health percent back (her object data 3)'),
(1043644, 0, 3, 103, 1, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - in view'),
(1043644, 0, 4, 4, 46, 33554432, 2, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - selectable'),
(1043644, 0, 5, 101, 3, 127, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - hurt by anything again'),
(1043644, 0, 6, 6, 329, 4, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - back to her place'),
(1043644, 0, 7, 98, 3, 3, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - the player''s threat back'),
(1043644, 0, 8, 26, 0, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - on the player again'),
(1043644, 0, 9, 44, 2, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - phase 2'),
(1043644, 0, 10, 39, 3291051, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - the wait before the next possession'),
(1043644, 0, 11, 15, 18327, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - Silence on herself'),
(1043644, 0, 12, 115, 1043642, 13000, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - the Silence timer back to 13 s'),
(1043645, 0, 0, 92, 3291052, 2017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - Possess off every player'),
(1043645, 0, 1, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - done'),
(1043645, 0, 2, 103, 1, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - in view'),
(1043645, 0, 3, 4, 46, 33554432, 2, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - selectable'),
(1043645, 0, 4, 80, 0, 0, 0, 0, 11415, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baroness Anastari - ziggurat 1 open'),
(1043646, 0, 0, 92, 3291052, 2017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - Possess off every player'),
(1043646, 0, 1, 103, 1, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - in view'),
(1043646, 0, 2, 4, 46, 33554432, 2, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - selectable'),
(1043646, 0, 3, 101, 3, 127, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - hurt by anything again'),
(1043646, 0, 4, 114, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - her place forgotten (object data 0 = 0)'),
(1043646, 0, 5, 44, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - phase 0'),
(14009240, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 329220, 0, 0, 0, 0, 0, 0, 0, 0, 'Dathrohan (attunement) - "The Scarlet Crusade stands tall..."'),
(14009241, 0, 0, 15, 17284, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dathrohan (attunement) - Holy Strike'),
(14009245, 0, 0, 15, 25292, 2, 2, 495000, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dathrohan (attunement) - Holy Light'),
(14009246, 0, 0, 15, 25902, 2, 2, 3250, 0, 0, 3, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dathrohan (attunement) - Holy Shock'),
(14009242, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66109, 0, 0, 0, 0, 0, 0, 0, 0, 'Dathrohan (attunement) - "The souls of the fallen cry out for vengeance."'),
(14009242, 0, 1, 10, 2000013, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 8, 3413.55, -3041.98, 136.53, 5.33, 0, 'Dathrohan (attunement) - a Fallen Spirit at point 1'),
(14009242, 0, 2, 10, 2000013, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 8, 3427.16, -3036.51, 136.54, 4.54, 0, 'Dathrohan (attunement) - a Fallen Spirit at point 2'),
(14009242, 0, 3, 10, 2000013, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 8, 3440.08, -3044.79, 136.54, 3.77, 0, 'Dathrohan (attunement) - a Fallen Spirit at point 3'),
(14009242, 0, 4, 10, 2000013, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 8, 3443.54, -3059.7, 136.54, 2.98, 0, 'Dathrohan (attunement) - a Fallen Spirit at point 4'),
(14009242, 0, 5, 10, 2000013, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 8, 3435.39, -3072.69, 136.54, 2.18, 0, 'Dathrohan (attunement) - a Fallen Spirit at point 5'),
(14009242, 0, 6, 10, 2000013, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 8, 3420.36, -3076.07, 136.54, 1.41, 0, 'Dathrohan (attunement) - a Fallen Spirit at point 6'),
(14009242, 0, 7, 10, 2000013, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 8, 3407.22, -3067.97, 136.54, 0.61, 0, 'Dathrohan (attunement) - a Fallen Spirit at point 7'),
(14009242, 0, 8, 10, 2000013, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 8, 3403.84, -3052.83, 136.54, 6.11, 0, 'Dathrohan (attunement) - a Fallen Spirit at point 8'),
(14009242, 0, 9, 44, 1, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dathrohan (attunement) - phase 1'),
(14009243, 0, 0, 68, 3291055, 2, 2000013, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dathrohan (attunement) - dead: the Fallen Spirits gone'),
(14009244, 0, 0, 68, 3291055, 2, 2000013, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dathrohan (attunement) - evading: the Fallen Spirits gone'),
(14009244, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dathrohan (attunement) - phase 0'),
(14009340, 0, 0, 15, 28438, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Highlord Mograine (spirit) - Knockback'),
(14009341, 0, 0, 15, 28438, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Highlord Mograine (spirit) - Knockback'),
(14009440, 0, 0, 15, 28438, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sir Zeliek (spirit) - Knockback'),
(14009441, 0, 0, 15, 28438, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sir Zeliek (spirit) - Knockback'),
(14009540, 0, 0, 15, 28438, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thane Korth''azz (spirit) - Knockback'),
(14009541, 0, 0, 15, 28438, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thane Korth''azz (spirit) - Knockback'),
(14009640, 0, 0, 15, 28438, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Blaumeux (spirit) - Knockback'),
(14009641, 0, 0, 15, 28438, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Blaumeux (spirit) - Knockback'),
(1093143, 0, 0, 39, 3291012, 0, 0, 0, 10440, 100, 8, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10329153, 'Aurius - the Baron again');

DELETE FROM `generic_scripts` WHERE `id` IN (3290001, 3290002, 3290003, 3290004, 3290005, 3290006, 3290007, 3290008, 3290009, 3290010, 3290011, 3290012, 3290013, 3290014, 3290015, 3290016, 3290017, 3290018, 3290019, 3290020, 3290021, 3290022, 3290023, 3290024, 3290025, 3290026, 3290027, 3290028, 3290029, 3290030, 3290031, 3290032, 3290033, 3290034, 3290035, 3290036, 3290037, 3290038, 3290039, 3290040, 3290041, 3290042, 3290043, 3290044, 3290045, 3290046, 3290047, 3290048, 3290049, 3290050, 3290051, 3290052, 3290053, 3290054, 3290055, 3290056, 3290057, 3290058, 3290059, 3290060, 3290061, 3290062, 3290063, 3290064, 3290065, 3290066, 3290067, 3290068, 3290069, 3290070, 3290071, 3290072, 3290073, 3290074, 3290075, 3290076, 3290077, 3290078, 3290079, 3290080, 3290081, 3290082, 3290083, 3290084, 3290085, 3290086, 3290087, 3290088, 3290089, 3290090, 3290091, 3290092, 3290093, 3290094, 3290095, 3290096, 3290097, 3290098, 3290099, 3290100, 3290101, 3290102, 3290103, 3290104, 3290105, 3290106, 3290107, 3290108, 3290109, 3290110, 3290111, 3290112, 3290113, 3291001, 3291002, 3291003, 3291004, 3291005, 3291006, 3291007, 3291008, 3291009, 3291010, 3291011, 3291012, 3291013, 3291014, 3291015, 3291016, 3291017, 3291018, 3291019, 3291020, 3291021, 3291022, 3291023, 3291024, 3291025, 3291026, 3291027, 3291028, 3291029, 3291030, 3291031, 3291032, 3291033, 3291034, 3291035, 3291036, 3291037, 3291038, 3291039, 3291040, 3291041, 3291042, 3291043, 3291044, 3291045, 3291046, 3291047, 3291048, 3291049, 3291050, 3291051, 3291052, 3291053, 3291054, 3291055, 3291056, 3291057);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3290001, 0, 0, 10, 11142, 0, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 6, 0, 0, 0, 0, 'Postbox - an Undead Postman near the player (1 of 3)'),
(3290001, 0, 1, 10, 11142, 0, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 6, 0, 0, 0, 0, 'Postbox - an Undead Postman near the player (2 of 3)'),
(3290001, 0, 2, 10, 11142, 0, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 6, 0, 0, 0, 0, 'Postbox - an Undead Postman near the player (3 of 3)'),
(3290002, 0, 0, 15, 17370, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Freed Soul - Soul Freed'),
(3290002, 0, 1, 20, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 1, 0, 0, 1.57, 0, 'Freed Soul - follows the player'),
(3290003, 5, 0, 8, 11122, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Restless Soul - the player''s credit'),
(3290003, 5, 1, 10, 11136, 300000, 0, 0, 0, 0, 0, 16, 262144, 3290002, -1, 3, 0, 0, 0, 0, 0, 'Restless Soul - a Freed Soul'),
(3290003, 5, 2, 48, 100, 1, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Restless Soul - gone'),
(3290004, 0, 0, 10, 11122, 600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 5, 20, 0, 0, 0, 0, 'Spectral Citizen - a Restless Soul (1)'),
(3290005, 0, 0, 10, 11122, 600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 5, 20, 0, 0, 0, 0, 'Spectral Citizen - a Restless Soul (2)'),
(3290006, 0, 0, 10, 11122, 600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 5, 20, 0, 0, 0, 0, 'Spectral Citizen - a Restless Soul (3)'),
(3290007, 0, 0, 10, 11122, 600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 5, 20, 0, 0, 0, 0, 'Spectral Citizen - a Restless Soul (4)'),
(3290008, 5, 0, 48, 100, 1, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spectral Citizen - dies'),
(3290009, 5, 0, 48, 100, 1, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ghostly Citizen - dies'),
(3290010, 0, 0, 10, 10441, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Rat (1 of 1)'),
(3290011, 0, 0, 10, 10441, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Rat (1 of 2)'),
(3290011, 0, 1, 10, 10441, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Rat (2 of 2)'),
(3290012, 0, 0, 10, 10441, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Rat (1 of 3)'),
(3290012, 0, 1, 10, 10441, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Rat (2 of 3)'),
(3290012, 0, 2, 10, 10441, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Rat (3 of 3)'),
(3290013, 0, 0, 10, 10441, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Rat (1 of 4)'),
(3290013, 0, 1, 10, 10441, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Rat (2 of 4)'),
(3290013, 0, 2, 10, 10441, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Rat (3 of 4)'),
(3290013, 0, 3, 10, 10441, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Rat (4 of 4)'),
(3290014, 0, 0, 39, 3290010, 3290011, 3290012, 3290013, 0, 0, 0, 16, 25, 25, 25, 25, 0, 0, 0, 0, 0, 'Supply Crate - one to four of Plagued Rats'),
(3290015, 0, 0, 10, 10461, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Insect (1 of 1)'),
(3290016, 0, 0, 10, 10461, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Insect (1 of 2)'),
(3290016, 0, 1, 10, 10461, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Insect (2 of 2)'),
(3290017, 0, 0, 10, 10461, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Insect (1 of 3)'),
(3290017, 0, 1, 10, 10461, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Insect (2 of 3)'),
(3290017, 0, 2, 10, 10461, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Insect (3 of 3)'),
(3290018, 0, 0, 10, 10461, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Insect (1 of 4)'),
(3290018, 0, 1, 10, 10461, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Insect (2 of 4)'),
(3290018, 0, 2, 10, 10461, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Insect (3 of 4)'),
(3290018, 0, 3, 10, 10461, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Insect (4 of 4)'),
(3290019, 0, 0, 39, 3290015, 3290016, 3290017, 3290018, 0, 0, 0, 16, 25, 25, 25, 25, 0, 0, 0, 0, 0, 'Supply Crate - one to four of Plagued Insects'),
(3290020, 0, 0, 10, 10536, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Maggot (1 of 1)'),
(3290021, 0, 0, 10, 10536, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Maggot (1 of 2)'),
(3290021, 0, 1, 10, 10536, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Maggot (2 of 2)'),
(3290022, 0, 0, 10, 10536, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Maggot (1 of 3)'),
(3290022, 0, 1, 10, 10536, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Maggot (2 of 3)'),
(3290022, 0, 2, 10, 10536, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Maggot (3 of 3)'),
(3290023, 0, 0, 10, 10536, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Maggot (1 of 4)'),
(3290023, 0, 1, 10, 10536, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Maggot (2 of 4)'),
(3290023, 0, 2, 10, 10536, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Maggot (3 of 4)'),
(3290023, 0, 3, 10, 10536, 3600000, 0, 0, 0, 0, 0, 16, 589824, 0, -1, 7, 2, 0, 0, 0, 0, 'Supply Crate - a Plagued Maggot (4 of 4)'),
(3290024, 0, 0, 39, 3290020, 3290021, 3290022, 3290023, 0, 0, 0, 16, 25, 25, 25, 25, 0, 0, 0, 0, 0, 'Supply Crate - one to four of Plagued Maggots'),
(3290025, 0, 0, 39, 3290014, 3290019, 3290024, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'Supply Crate - rats, insects or maggots'),
(3290025, 0, 1, 81, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Supply Crate - spent'),
(3290026, 0, 0, 15, 17278, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannonball - Cannon Fire'),
(3290026, 0, 1, 18, 200, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cannonball - gone'),
(3290027, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Crimson Rifleman - into the fight'),
(3290028, 0, 0, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3537.2725, -2958.18, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 1, point 1)'),
(3290028, 0, 1, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3542.206299, -2965.929932, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 1, point 2)'),
(3290028, 0, 2, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3540.651855, -2964.519043, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 1, point 4)'),
(3290029, 0, 0, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3542.206299, -2965.929932, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 2, point 2)'),
(3290029, 0, 1, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3539.41748, -2959.667236, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 2, point 3)'),
(3290029, 0, 2, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3531.927246, -2962.977295, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 2, point 5)'),
(3290030, 0, 0, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3539.41748, -2959.667236, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 3, point 3)'),
(3290030, 0, 1, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3540.651855, -2964.519043, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 3, point 4)'),
(3290030, 0, 2, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3538.094697, -2963.123291, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 3, point 6)'),
(3290031, 0, 0, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3540.651855, -2964.519043, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 4, point 4)'),
(3290031, 0, 1, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3531.927246, -2962.977295, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 4, point 5)'),
(3290031, 0, 2, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3535.727539, -2969.776123, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 4, point 7)'),
(3290032, 0, 0, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3531.927246, -2962.977295, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 5, point 5)'),
(3290032, 0, 1, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3538.094697, -2963.123291, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 5, point 6)'),
(3290032, 0, 2, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3532.15625, -2966.162354, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 5, point 8)'),
(3290033, 0, 0, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3538.094697, -2963.123291, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 6, point 6)'),
(3290033, 0, 1, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3535.727539, -2969.776123, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 6, point 7)'),
(3290033, 0, 2, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3533.202148, -2969.437744, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 6, point 9)'),
(3290034, 0, 0, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3535.727539, -2969.776123, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 7, point 7)'),
(3290034, 0, 1, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3532.15625, -2966.162354, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 7, point 8)'),
(3290034, 0, 2, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3537.2725, -2958.18, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 7, point 1)'),
(3290035, 0, 0, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3532.15625, -2966.162354, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 8, point 8)'),
(3290035, 0, 1, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3533.202148, -2969.437744, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 8, point 9)'),
(3290035, 0, 2, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3542.206299, -2965.929932, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 8, point 2)'),
(3290036, 0, 0, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3533.202148, -2969.437744, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 9, point 9)'),
(3290036, 0, 1, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3537.2725, -2958.18, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 9, point 1)'),
(3290036, 0, 2, 10, 11054, 240000, 0, 0, 0, 0, 0, 16, 0, 3290027, -1, 3, 3539.41748, -2959.667236, 125.001015, 0.592007, 0, 'Cannon Master Willey - a Crimson Rifleman (set 9, point 3)'),
(3290037, 0, 0, 39, 3290028, 3290029, 3290030, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - one of three rifle sets (1 of 3)'),
(3290038, 0, 0, 39, 3290031, 3290032, 3290033, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - one of three rifle sets (2 of 3)'),
(3290039, 0, 0, 39, 3290034, 3290035, 3290036, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'Cannon Master Willey - one of three rifle sets (3 of 3)'),
(3290040, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Crimson Rifleman - gone'),
(3290041, 0, 0, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (1 of 4)'),
(3290041, 0, 1, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (2 of 4)'),
(3290041, 0, 2, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (3 of 4)'),
(3290041, 0, 3, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (4 of 4)'),
(3290042, 0, 0, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (1 of 6)'),
(3290042, 0, 1, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (2 of 6)'),
(3290042, 0, 2, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (3 of 6)'),
(3290042, 0, 3, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (4 of 6)'),
(3290042, 0, 4, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (5 of 6)'),
(3290042, 0, 5, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (6 of 6)'),
(3290043, 0, 0, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (1 of 8)'),
(3290043, 0, 1, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (2 of 8)'),
(3290043, 0, 2, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (3 of 8)'),
(3290043, 0, 3, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (4 of 8)'),
(3290043, 0, 4, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (5 of 8)'),
(3290043, 0, 5, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (6 of 8)'),
(3290043, 0, 6, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (7 of 8)'),
(3290043, 0, 7, 10, 10577, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - a Crypt Scarab (8 of 8)'),
(3290044, 0, 0, 10, 10876, 10000, 0, 0, 0, 0, 0, 16, 589824, 0, 4, 4, 10, 0, 0, 0, 0, 'Nerub''enkan - an Undead Scarab'),
(3290045, 0, 0, 39, 3290041, 3290042, 3290043, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'Nerub''enkan - four, six or eight crypt scarabs'),
(3290046, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 6150, 0, 0, 0, 0, 0, 0, 0, 0, 'Timmy the Cruel - "TIMMY!"'),
(3290047, 4, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 6447, 0, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - "You fools think you can defeat me so easily?..."'),
(3290047, 4, 1, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balnazzar - phase 1: the change is over, his spells run'),
(3290048, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3444.156, -3090.626, 135.002, 2.24, 0, 'Balnazzar - a Skeletal Berserker at point 1'),
(3290049, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3444.156, -3090.626, 135.002, 2.24, 0, 'Balnazzar - a Skeletal Guardian at point 1'),
(3290050, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3449.123, -3087.009, 135.002, 2.24, 0, 'Balnazzar - a Skeletal Berserker at point 2'),
(3290051, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3449.123, -3087.009, 135.002, 2.24, 0, 'Balnazzar - a Skeletal Guardian at point 2'),
(3290052, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3446.246, -3093.466, 135.002, 2.24, 0, 'Balnazzar - a Skeletal Berserker at point 3'),
(3290053, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3446.246, -3093.466, 135.002, 2.24, 0, 'Balnazzar - a Skeletal Guardian at point 3'),
(3290054, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3451.16, -3089.904, 135.002, 2.24, 0, 'Balnazzar - a Skeletal Berserker at point 4'),
(3290055, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3451.16, -3089.904, 135.002, 2.24, 0, 'Balnazzar - a Skeletal Guardian at point 4'),
(3290056, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3457.995, -3080.916, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 5'),
(3290057, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3457.995, -3080.916, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 5'),
(3290058, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3454.302, -3076.33, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 6'),
(3290059, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3454.302, -3076.33, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 6'),
(3290060, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3460.975, -3078.901, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 7'),
(3290061, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3460.975, -3078.901, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 7'),
(3290062, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3457.338, -3073.979, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 8'),
(3290063, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3457.338, -3073.979, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 8'),
(3290064, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3479.995, -3062.916, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 9'),
(3290065, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3479.995, -3062.916, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 9'),
(3290066, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3476.302, -3058.33, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 10'),
(3290067, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3476.302, -3058.33, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 10'),
(3290068, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3482.975, -3060.901, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 11'),
(3290069, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3482.975, -3060.901, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 11'),
(3290070, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3479.338, -3055.979, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 12'),
(3290071, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3479.338, -3055.979, 135.002, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 12'),
(3290072, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3501.995, -3074.916, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 13'),
(3290073, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3501.995, -3074.916, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 13'),
(3290074, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3498.302, -3070.33, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 14'),
(3290075, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3498.302, -3070.33, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 14'),
(3290076, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3504.975, -3072.901, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 15'),
(3290077, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3504.975, -3072.901, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 15'),
(3290078, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3501.338, -3067.979, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 16'),
(3290079, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3501.338, -3067.979, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 16'),
(3290080, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3530.995, -3053.916, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 17'),
(3290081, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3530.995, -3053.916, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 17'),
(3290082, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3527.302, -3049.33, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 18'),
(3290083, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3527.302, -3049.33, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 18'),
(3290084, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3533.975, -3051.901, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 19'),
(3290085, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3533.975, -3051.901, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 19'),
(3290086, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3530.338, -3046.979, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 20'),
(3290087, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3530.338, -3046.979, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 20'),
(3290088, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3559.995, -3065.916, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 21'),
(3290089, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3559.995, -3065.916, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 21'),
(3290090, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3556.302, -3061.33, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 22'),
(3290091, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3556.302, -3061.33, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 22'),
(3290092, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3562.975, -3063.901, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 23'),
(3290093, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3562.975, -3063.901, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 23'),
(3290094, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3559.338, -3058.979, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 24'),
(3290095, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3559.338, -3058.979, 134.997, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 24'),
(3290096, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3591.995, -3085.916, 135.664, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 25'),
(3290097, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3591.995, -3085.916, 135.664, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 25'),
(3290098, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3588.302, -3081.33, 135.664, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 26'),
(3290099, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3588.302, -3081.33, 135.664, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 26'),
(3290100, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3594.975, -3083.901, 135.664, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 27'),
(3290101, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3594.975, -3083.901, 135.664, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 27'),
(3290102, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3591.338, -3078.979, 137.113, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 28'),
(3290103, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3591.338, -3078.979, 137.113, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 28'),
(3290104, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3624.995, -3091.916, 134.122, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 29'),
(3290105, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3624.995, -3091.916, 134.122, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 29'),
(3290106, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3621.302, -3087.33, 134.122, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 30'),
(3290107, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3621.302, -3087.33, 134.122, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 30'),
(3290108, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3627.975, -3089.901, 134.122, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 31'),
(3290109, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3627.975, -3089.901, 134.122, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 31'),
(3290110, 0, 0, 10, 10391, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3624.338, -3084.979, 134.122, 3.784, 0, 'Balnazzar - a Skeletal Berserker at point 32'),
(3290111, 0, 0, 10, 10390, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3624.338, -3084.979, 134.122, 3.784, 0, 'Balnazzar - a Skeletal Guardian at point 32'),
(3290112, 0, 0, 10, 2000092, 25000, 1, 500, 0, 0, 0, 20, 4, 0, -1, 7, 3433.235107, -3049.212402, 136.506256, 4.664114, 10329064, 'Balnazzar - a player on To Wake the Ashbringer: the Scarlet Citadel''s Dathrohan'),
(3291004, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, 4033.009, -3404.3293, 115.3554, 0, 0, 'Ramstein the Gorger - walks to his post'),
(3291004, 0, 1, 34, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4033.009, -3404.3293, 115.3554, 4.78897, 0, 'Ramstein the Gorger - his post is his home'),
(3291001, 0, 0, 10, 10439, 1800000, 1, 100, 0, 0, 0, 16, 4, 3291004, -1, 7, 4032.35, -3380.567, 119.739571, 4.7614, 0, 'Ramstein the Gorger - summoned, one within 100 yd'),
(3291001, 0, 1, 37, 8, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ramstein the Gorger - summoned (8 = 3)'),
(3291005, 0, 0, 0, 0, 0, 10440, 0, 0, 0, 0, 16, 329201, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baron Rivendare - "So you see fit to toy with the Lich King''s creations?..."'),
(3291005, 0, 1, 80, 0, 0, 0, 0, 11808, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ziggurat 4 - open for Ramstein'),
(3291005, 0, 2, 39, 3291001, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Ramstein the Gorger - summoned'),
(3291005, 5, 3, 80, 1, 0, 0, 0, 11808, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329114, 'Ziggurat 4 - shut behind Ramstein'),
(3291005, 5, 4, 0, 0, 0, 10439, 0, 0, 0, 0, 16, 329202, 0, 0, 0, 0, 0, 0, 0, 329114, 'Ramstein the Gorger - "Ramstein hunger for flesh!"'),
(3291007, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329117, 'Abominations - the walk is stopped (4 neither 4 nor 1): this pick ends'),
(3291007, 0, 1, 107, 0, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Abominations - the last pick forgotten (remembered slot 0 cleared)'),
(3291007, 0, 2, 107, 0, 0, 0, 0, 533, 18, 36, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1610042, 'Abominations - one never picked, of either kind, dead or alive, at random (instance_stratholme.cpp:735)'),
(3291007, 0, 3, 114, 0, 1, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Abominations - the pick marked (its object data 0 = 1): never picked again (instance_stratholme.cpp:749)'),
(3291007, 0, 4, 3, 0, 0, 0, 2, 0, 0, 31, 18, 0, 0, 0, 0, 4037.194, -3473.742, 121.739, 0, 999, 'Abominations - the pick walks down to the gauntlet if alive and out of combat (instance_stratholme.cpp:742-744)'),
(3291007, 0, 5, 115, 1610041, 45000, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329161, 'Bile Spewer picked - the next pick in 45 s (instance_stratholme.cpp:748)'),
(3291007, 0, 6, 115, 1610041, 35000, 0, 40000, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329163, 'Venom Belcher picked - the next pick in 35-40 s (instance_stratholme.cpp:748)'),
(3291006, 0, 0, 39, 3291007, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 329116, 'Abominations - one of them is picked to walk down (instance_stratholme.cpp:930-935)'),
(3291010, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4012.0, -3418.92, 117.294, 0, 0, 'Mindless Undead - home at the gate'),
(3291010, 0, 1, 25, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mindless Undead - runs'),
(3291010, 0, 2, 3, 0, 0, 320, 2, 0, 0, 0, 16, 1, 0, 0, 0, 3941.29, -3394.84, 119.69, 0, 0, 'Mindless Undead - to point 1'),
(3291011, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, 4033.34, -3419.75, 116.35, 0, 0, 'Black Guard Sentry - to his post'),
(3291011, 0, 1, 34, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 4033.34, -3419.75, 116.35, 4.8, 0, 'Black Guard Sentry - his post is his home'),
(3291003, 0, 0, 11, 49594, 91, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Slaughter Square Gate - open for 91 s'),
(3291003, 0, 1, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (1 of 34)'),
(3291003, 0, 2, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (2 of 34)'),
(3291003, 0, 3, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (3 of 34)'),
(3291003, 0, 4, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (4 of 34)'),
(3291003, 0, 5, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (5 of 34)'),
(3291003, 0, 6, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (6 of 34)'),
(3291003, 0, 7, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (7 of 34)'),
(3291003, 0, 8, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (8 of 34)'),
(3291003, 0, 9, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (9 of 34)'),
(3291003, 0, 10, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (10 of 34)'),
(3291003, 0, 11, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (11 of 34)'),
(3291003, 0, 12, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (12 of 34)'),
(3291003, 0, 13, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (13 of 34)'),
(3291003, 0, 14, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (14 of 34)'),
(3291003, 0, 15, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (15 of 34)'),
(3291003, 0, 16, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (16 of 34)'),
(3291003, 0, 17, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (17 of 34)'),
(3291003, 0, 18, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (18 of 34)'),
(3291003, 0, 19, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (19 of 34)'),
(3291003, 0, 20, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (20 of 34)'),
(3291003, 0, 21, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (21 of 34)'),
(3291003, 0, 22, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (22 of 34)'),
(3291003, 0, 23, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (23 of 34)'),
(3291003, 0, 24, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (24 of 34)'),
(3291003, 0, 25, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (25 of 34)'),
(3291003, 0, 26, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (26 of 34)'),
(3291003, 0, 27, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (27 of 34)'),
(3291003, 0, 28, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (28 of 34)'),
(3291003, 0, 29, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (29 of 34)'),
(3291003, 0, 30, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (30 of 34)'),
(3291003, 0, 31, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (31 of 34)'),
(3291003, 0, 32, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (32 of 34)'),
(3291003, 0, 33, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (33 of 34)'),
(3291003, 0, 34, 10, 11030, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291010, -1, 38401, 3931.1, -3382.8, 120.0, 4.88, 0, 'Mindless Undead - summoned at the gate (34 of 34)'),
(3291003, 60, 35, 10, 10394, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291011, -1, 25607, 4033.84, -3379.567, 119.739571, 4.7614, 329160, 'Black Guard Sentry - summoned for the Baron (1 of 5)'),
(3291003, 60, 36, 10, 10394, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291011, -1, 25607, 4033.84, -3379.567, 119.739571, 4.7614, 329160, 'Black Guard Sentry - summoned for the Baron (2 of 5)'),
(3291003, 60, 37, 10, 10394, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291011, -1, 25607, 4033.84, -3379.567, 119.739571, 4.7614, 329160, 'Black Guard Sentry - summoned for the Baron (3 of 5)'),
(3291003, 60, 38, 10, 10394, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291011, -1, 25607, 4033.84, -3379.567, 119.739571, 4.7614, 329160, 'Black Guard Sentry - summoned for the Baron (4 of 5)'),
(3291003, 60, 39, 10, 10394, 1800000, 0, 0, 0, 0, 0, 16, 0, 3291011, -1, 25607, 4033.84, -3379.567, 119.739571, 4.7614, 329160, 'Black Guard Sentry - summoned for the Baron (5 of 5)'),
(3291003, 60, 40, 0, 0, 0, 10394, 0, 0, 0, 0, 16, 329203, 0, 0, 0, 0, 0, 0, 0, 329160, 'Black Guard Sentry - "Who dares disturb our master?"'),
(3291003, 60, 41, 80, 0, 0, 0, 0, 11808, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329160, 'Ziggurat 4 - open to the Baron'),
(3291003, 60, 42, 80, 0, 0, 0, 0, 35848, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329160, 'Ziggurat 5 - open to the Baron'),
(3291003, 60, 43, 4, 46, 33554434, 2, 0, 54241, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 329160, 'Baron Rivendare - selectable'),
(3291017, 0, 0, 14, 27861, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - 27861 off the player'),
(3291017, 0, 1, 14, 27863, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - 27863 off the player'),
(3291017, 0, 2, 14, 27864, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - 27864 off the player'),
(3291017, 0, 3, 14, 27865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - 27865 off the player'),
(3291017, 0, 4, 7, 8945, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - Dead Man''s Plea explored'),
(3291015, 0, 0, 92, 3291017, 2017, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - won: the Ultimatum off every player, Dead Man''s Plea explored'),
(3291015, 0, 1, 37, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - done (0 = 3)'),
(3291015, 0, 2, 80, 0, 0, 0, 0, 82643, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ysida''s Cage - open'),
(3291015, 0, 3, 25, 0, 0, 0, 0, 16031, 300, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ysida Harmon - walks'),
(3291015, 0, 4, 3, 0, 0, 1, 2, 16031, 300, 8, 18, 1, 0, 0, 0, 4041.2, -3339.0, 115.1, 0, 0, 'Ysida Harmon - to the Baron''s gate'),
(3291015, 5, 5, 0, 0, 0, 0, 0, 16031, 300, 8, 18, 329230, 0, 0, 0, 0, 0, 0, 0, 0, 'Ysida Harmon - "You did it..."'),
(3291018, 0, 0, 15, 27861, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - 27861 on the player'),
(3291019, 0, 0, 15, 27863, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - 27863 on the player'),
(3291020, 0, 0, 15, 27864, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - 27864 on the player'),
(3291021, 0, 0, 15, 27865, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - 27865 on the player'),
(3291002, 0, 0, 37, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - begun (0 = 1)'),
(3291002, 0, 1, 10, 16031, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 1, 4044.163, -3334.2, 115.0596, 4.2, 0, 'Ysida Harmon - in her cage'),
(3291002, 0, 2, 0, 0, 0, 10440, 0, 0, 0, 0, 16, 329205, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Rivendare - "Intruders! More pawns of the Argent Dawn..."'),
(3291002, 0, 3, 92, 3291018, 2017, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Baron run - 45 minutes'),
(3291002, 900, 4, 39, 3291022, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10035004, 'The Baron run - 900 s'),
(3291022, 900, 0, 39, 3291023, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10035004, 'The Baron run - 1800 s'),
(3291023, 300, 0, 0, 0, 0, 10440, 0, 0, 0, 0, 16, 329206, 0, 0, 0, 0, 0, 0, 0, 10035004, 'Baron Rivendare - "You''re still here?..."'),
(3291023, 300, 1, 92, 3291019, 2017, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10035004, 'The Baron run - 10 minutes'),
(3291023, 600, 2, 0, 0, 0, 10440, 0, 0, 0, 0, 16, 329207, 0, 0, 0, 0, 0, 0, 0, 10035004, 'Baron Rivendare - "I shall take great pleasure..."'),
(3291023, 600, 3, 92, 3291020, 2017, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10035004, 'The Baron run - 5 minutes'),
(3291023, 603, 4, 0, 0, 0, 16031, 0, 0, 0, 0, 16, 329208, 0, 0, 0, 0, 0, 0, 0, 10035004, 'Ysida Harmon - "Don''t worry about me!..."'),
(3291023, 840, 5, 92, 3291021, 2017, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10035004, 'The Baron run - 1 minute'),
(3291023, 900, 6, 0, 0, 0, 10440, 0, 0, 0, 0, 16, 329209, 0, 0, 0, 0, 0, 0, 0, 10035004, 'Baron Rivendare - "May this prisoner''s death serve as a warning..."'),
(3291023, 900, 7, 80, 0, 0, 0, 0, 82643, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10035004, 'Ysida''s Cage - open: the time is up'),
(3291023, 900, 8, 0, 0, 0, 16031, 0, 0, 0, 0, 16, 329210, 0, 0, 0, 0, 0, 0, 0, 10035004, 'Ysida Harmon - "My death means nothing..."'),
(3291023, 900, 9, 15, 5, 2, 0, 0, 16031, 300, 8, 22, 0, 0, 0, 0, 0, 0, 0, 0, 10035004, 'Ysida Harmon - Death Touch on herself'),
(3291023, 900, 10, 37, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10035004, 'The Baron run - failed (0 = 2)'),
(3291024, 0, 0, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 1 of 30'),
(3291024, 0, 1, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 2 of 30'),
(3291024, 0, 2, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 3 of 30'),
(3291024, 0, 3, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 4 of 30'),
(3291024, 0, 4, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 5 of 30'),
(3291024, 0, 5, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 6 of 30'),
(3291024, 0, 6, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 7 of 30'),
(3291024, 0, 7, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 8 of 30'),
(3291024, 0, 8, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 9 of 30'),
(3291024, 0, 9, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 10 of 30'),
(3291024, 0, 10, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 11 of 30'),
(3291024, 0, 11, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 12 of 30'),
(3291024, 0, 12, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 13 of 30'),
(3291024, 0, 13, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 14 of 30'),
(3291024, 0, 14, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 15 of 30'),
(3291024, 0, 15, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 16 of 30'),
(3291024, 0, 16, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 17 of 30'),
(3291024, 0, 17, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 18 of 30'),
(3291024, 0, 18, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 19 of 30'),
(3291024, 0, 19, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 20 of 30'),
(3291024, 0, 20, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 21 of 30'),
(3291024, 0, 21, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 22 of 30'),
(3291024, 0, 22, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 23 of 30'),
(3291024, 0, 23, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 24 of 30'),
(3291024, 0, 24, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 25 of 30'),
(3291024, 0, 25, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 26 of 30'),
(3291024, 0, 26, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 27 of 30'),
(3291024, 0, 27, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 28 of 30'),
(3291024, 0, 28, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 29 of 30'),
(3291024, 0, 29, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Rat - out of the rat trap A (Scarlet side), 30 of 30'),
(3291025, 0, 0, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 1 of 30'),
(3291025, 0, 1, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 2 of 30'),
(3291025, 0, 2, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 3 of 30'),
(3291025, 0, 3, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 4 of 30'),
(3291025, 0, 4, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 5 of 30'),
(3291025, 0, 5, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 6 of 30'),
(3291025, 0, 6, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 7 of 30'),
(3291025, 0, 7, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 8 of 30'),
(3291025, 0, 8, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 9 of 30'),
(3291025, 0, 9, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 10 of 30'),
(3291025, 0, 10, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 11 of 30'),
(3291025, 0, 11, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 12 of 30'),
(3291025, 0, 12, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 13 of 30'),
(3291025, 0, 13, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 14 of 30'),
(3291025, 0, 14, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 15 of 30'),
(3291025, 0, 15, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 16 of 30'),
(3291025, 0, 16, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 17 of 30'),
(3291025, 0, 17, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 18 of 30'),
(3291025, 0, 18, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 19 of 30'),
(3291025, 0, 19, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 20 of 30'),
(3291025, 0, 20, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 21 of 30'),
(3291025, 0, 21, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 22 of 30'),
(3291025, 0, 22, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 23 of 30'),
(3291025, 0, 23, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 24 of 30'),
(3291025, 0, 24, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 25 of 30'),
(3291025, 0, 25, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 26 of 30'),
(3291025, 0, 26, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 27 of 30'),
(3291025, 0, 27, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 28 of 30'),
(3291025, 0, 28, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 29 of 30'),
(3291025, 0, 29, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Insect - out of the rat trap A (Scarlet side), 30 of 30'),
(3291026, 0, 0, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 1 of 30'),
(3291026, 0, 1, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 2 of 30'),
(3291026, 0, 2, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 3 of 30'),
(3291026, 0, 3, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 4 of 30'),
(3291026, 0, 4, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 5 of 30'),
(3291026, 0, 5, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 6 of 30'),
(3291026, 0, 6, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 7 of 30'),
(3291026, 0, 7, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 8 of 30'),
(3291026, 0, 8, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 9 of 30'),
(3291026, 0, 9, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 10 of 30'),
(3291026, 0, 10, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 11 of 30'),
(3291026, 0, 11, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 12 of 30'),
(3291026, 0, 12, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 13 of 30'),
(3291026, 0, 13, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 14 of 30'),
(3291026, 0, 14, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 15 of 30'),
(3291026, 0, 15, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 16 of 30'),
(3291026, 0, 16, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 17 of 30'),
(3291026, 0, 17, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 18 of 30'),
(3291026, 0, 18, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 19 of 30'),
(3291026, 0, 19, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 20 of 30'),
(3291026, 0, 20, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 21 of 30'),
(3291026, 0, 21, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 22 of 30'),
(3291026, 0, 22, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 23 of 30'),
(3291026, 0, 23, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 24 of 30'),
(3291026, 0, 24, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 25 of 30'),
(3291026, 0, 25, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 26 of 30'),
(3291026, 0, 26, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 27 of 30'),
(3291026, 0, 27, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 28 of 30'),
(3291026, 0, 28, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 29 of 30'),
(3291026, 0, 29, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3612.29, -3335.39, 124.077, 8.0, 0, 'Plagued Maggot - out of the rat trap A (Scarlet side), 30 of 30'),
(3291027, 900, 0, 37, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap A - cool again (15 = 0)'),
(3291028, 2, 0, 39, 3291024, 3291025, 3291026, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'Rat trap A - plagued rats, insects or maggots, 2 s after'),
(3291028, 20, 1, 80, 0, 0, 0, 0, 47282, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap A - gate 1 open again, 20 s after'),
(3291028, 20, 2, 80, 0, 0, 0, 0, 47281, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap A - gate 2 open again, 20 s after'),
(3291028, 900, 3, 39, 3291027, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap A - cool again in 30 min'),
(3291029, 0, 0, 37, 15, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap A (Scarlet side) - sprung (15 = 1)'),
(3291029, 0, 1, 80, 1, 0, 0, 0, 47282, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap A - gate 1 shut'),
(3291029, 0, 2, 80, 1, 0, 0, 0, 47281, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap A - gate 2 shut'),
(3291029, 0, 3, 39, 3291028, 0, 0, 0, 54416, 0, 9, 22, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap A - its timers run on the trigger'),
(3291030, 0, 0, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 1 of 30'),
(3291030, 0, 1, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 2 of 30'),
(3291030, 0, 2, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 3 of 30'),
(3291030, 0, 3, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 4 of 30'),
(3291030, 0, 4, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 5 of 30'),
(3291030, 0, 5, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 6 of 30'),
(3291030, 0, 6, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 7 of 30'),
(3291030, 0, 7, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 8 of 30'),
(3291030, 0, 8, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 9 of 30'),
(3291030, 0, 9, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 10 of 30'),
(3291030, 0, 10, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 11 of 30'),
(3291030, 0, 11, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 12 of 30'),
(3291030, 0, 12, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 13 of 30'),
(3291030, 0, 13, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 14 of 30'),
(3291030, 0, 14, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 15 of 30'),
(3291030, 0, 15, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 16 of 30'),
(3291030, 0, 16, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 17 of 30'),
(3291030, 0, 17, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 18 of 30'),
(3291030, 0, 18, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 19 of 30'),
(3291030, 0, 19, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 20 of 30'),
(3291030, 0, 20, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 21 of 30'),
(3291030, 0, 21, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 22 of 30'),
(3291030, 0, 22, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 23 of 30'),
(3291030, 0, 23, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 24 of 30'),
(3291030, 0, 24, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 25 of 30'),
(3291030, 0, 25, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 26 of 30'),
(3291030, 0, 26, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 27 of 30'),
(3291030, 0, 27, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 28 of 30'),
(3291030, 0, 28, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 29 of 30'),
(3291030, 0, 29, 10, 10441, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Rat - out of the rat trap B (Undead side), 30 of 30'),
(3291031, 0, 0, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 1 of 30'),
(3291031, 0, 1, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 2 of 30'),
(3291031, 0, 2, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 3 of 30'),
(3291031, 0, 3, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 4 of 30'),
(3291031, 0, 4, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 5 of 30'),
(3291031, 0, 5, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 6 of 30'),
(3291031, 0, 6, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 7 of 30'),
(3291031, 0, 7, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 8 of 30'),
(3291031, 0, 8, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 9 of 30'),
(3291031, 0, 9, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 10 of 30'),
(3291031, 0, 10, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 11 of 30'),
(3291031, 0, 11, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 12 of 30'),
(3291031, 0, 12, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 13 of 30'),
(3291031, 0, 13, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 14 of 30'),
(3291031, 0, 14, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 15 of 30'),
(3291031, 0, 15, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 16 of 30'),
(3291031, 0, 16, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 17 of 30'),
(3291031, 0, 17, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 18 of 30'),
(3291031, 0, 18, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 19 of 30'),
(3291031, 0, 19, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 20 of 30'),
(3291031, 0, 20, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 21 of 30'),
(3291031, 0, 21, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 22 of 30'),
(3291031, 0, 22, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 23 of 30'),
(3291031, 0, 23, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 24 of 30'),
(3291031, 0, 24, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 25 of 30'),
(3291031, 0, 25, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 26 of 30'),
(3291031, 0, 26, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 27 of 30'),
(3291031, 0, 27, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 28 of 30'),
(3291031, 0, 28, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 29 of 30'),
(3291031, 0, 29, 10, 10461, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Insect - out of the rat trap B (Undead side), 30 of 30'),
(3291032, 0, 0, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 1 of 30'),
(3291032, 0, 1, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 2 of 30'),
(3291032, 0, 2, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 3 of 30'),
(3291032, 0, 3, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 4 of 30'),
(3291032, 0, 4, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 5 of 30'),
(3291032, 0, 5, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 6 of 30'),
(3291032, 0, 6, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 7 of 30'),
(3291032, 0, 7, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 8 of 30'),
(3291032, 0, 8, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 9 of 30'),
(3291032, 0, 9, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 10 of 30'),
(3291032, 0, 10, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 11 of 30'),
(3291032, 0, 11, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 12 of 30'),
(3291032, 0, 12, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 13 of 30'),
(3291032, 0, 13, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 14 of 30'),
(3291032, 0, 14, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 15 of 30'),
(3291032, 0, 15, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 16 of 30'),
(3291032, 0, 16, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 17 of 30'),
(3291032, 0, 17, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 18 of 30'),
(3291032, 0, 18, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 19 of 30'),
(3291032, 0, 19, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 20 of 30'),
(3291032, 0, 20, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 21 of 30'),
(3291032, 0, 21, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 22 of 30'),
(3291032, 0, 22, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 23 of 30'),
(3291032, 0, 23, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 24 of 30'),
(3291032, 0, 24, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 25 of 30'),
(3291032, 0, 25, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 26 of 30'),
(3291032, 0, 26, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 27 of 30'),
(3291032, 0, 27, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 28 of 30'),
(3291032, 0, 28, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 29 of 30'),
(3291032, 0, 29, 10, 10536, 0, 0, 0, 0, 0, 0, 16, 196608, 0, -1, 7, 3919.88, -3547.34, 134.269, 8.0, 0, 'Plagued Maggot - out of the rat trap B (Undead side), 30 of 30'),
(3291033, 900, 0, 37, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap B - cool again (16 = 0)'),
(3291034, 2, 0, 39, 3291030, 3291031, 3291032, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'Rat trap B - plagued rats, insects or maggots, 2 s after'),
(3291034, 20, 1, 80, 0, 0, 0, 0, 49006, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap B - gate 1 open again, 20 s after'),
(3291034, 20, 2, 80, 0, 0, 0, 0, 48786, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap B - gate 2 open again, 20 s after'),
(3291034, 900, 3, 39, 3291033, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap B - cool again in 30 min'),
(3291035, 0, 0, 37, 16, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap B (Undead side) - sprung (16 = 1)'),
(3291035, 0, 1, 80, 1, 0, 0, 0, 49006, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap B - gate 1 shut'),
(3291035, 0, 2, 80, 1, 0, 0, 0, 48786, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap B - gate 2 shut'),
(3291035, 0, 3, 39, 3291034, 0, 0, 0, 54416, 0, 9, 22, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Rat trap B - its timers run on the trigger'),
(3291036, 0, 0, 10, 10516, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3719.82, -3426.25, 131.844, 3.3412, 0, 'The Unforgiven - summoned'),
(3291036, 0, 1, 10, 10387, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3715.85, -3428.25, 131.442, 3.578, 0, 'Vengeful Phantom - summoned with him (1 of 4)'),
(3291036, 0, 2, 10, 10387, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3714.14, -3423.75, 131.673, 3.613, 0, 'Vengeful Phantom - summoned with him (2 of 4)'),
(3291036, 0, 3, 10, 10387, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3721.93, -3429.88, 131.844, 3.334, 0, 'Vengeful Phantom - summoned with him (3 of 4)'),
(3291036, 0, 4, 10, 10387, 3600000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 7, 3718.09, -3432.27, 131.306, 4.338, 0, 'Vengeful Phantom - summoned with him (4 of 4)'),
(3291037, 0, 0, 37, 10, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Unforgiven - summoned (10 = 3)'),
(3291037, 0, 1, 39, 3291036, 0, 0, 0, 54416, 0, 9, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'The Unforgiven - and four Vengeful Phantoms'),
(3291038, 0, 0, 15, 16334, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Haunting Phantoms - the holder casts 16334 on himself'),
(3291039, 0, 0, 15, 16335, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Haunting Phantoms - the holder casts 16335 on himself'),
(3291040, 0, 0, 39, 3291038, 3291039, 0, 0, 0, 0, 0, 20, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Haunting Phantoms - 16334 or 16335'),
(3291041, 30, 0, 39, 3291040, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 329136, 'Haunting Phantoms - after 30 s, aura still on: a cast'),
(3291041, 30, 1, 39, 3291041, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 329136, 'Haunting Phantoms - after 30 s, aura still on: the loop again'),
(3291042, 50, 0, 39, 3291040, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 329136, 'Haunting Phantoms - after 50 s, aura still on: a cast'),
(3291042, 50, 1, 39, 3291042, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 329136, 'Haunting Phantoms - after 50 s, aura still on: the loop again'),
(3291043, 70, 0, 39, 3291040, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 329136, 'Haunting Phantoms - after 70 s, aura still on: a cast'),
(3291043, 70, 1, 39, 3291043, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 329136, 'Haunting Phantoms - after 70 s, aura still on: the loop again'),
(3291044, 90, 0, 39, 3291040, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 329136, 'Haunting Phantoms - after 90 s, aura still on: a cast'),
(3291044, 90, 1, 39, 3291044, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 329136, 'Haunting Phantoms - after 90 s, aura still on: the loop again'),
(3291045, 0, 0, 39, 3291041, 3291042, 3291043, 3291044, 0, 0, 0, 20, 25, 25, 25, 25, 0, 0, 0, 0, 0, 'Haunting Phantoms - applied: a loop of 30, 50, 70 or 90 s'),
(3291046, 0, 0, 73, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - fights no more'),
(3291046, 0, 1, 95, 1, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - feigning death (the unit state of G29)'),
(3291046, 0, 2, 4, 46, 536870912, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - UNIT_FLAG_UNK_29'),
(3291046, 0, 3, 4, 46, 512, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - creatures may target him again (the fight set IMMUNE_TO_NPC, A22-6)'),
(3291046, 0, 4, 2, 143, 32, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - dynamic flags: dead'),
(3291046, 0, 5, 28, 7, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - lies down dead'),
(3291046, 0, 6, 5, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - casts broken'),
(3291046, 0, 7, 114, 0, 1, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - lying dead (object data 0 = 1)'),
(3291012, 0, 0, 22, 250, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - against the Baron (250 till the fight stops)'),
(3291012, 0, 1, 4, 46, 512, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - no creature may target him, as with the neutral 1080 of the C++ (A22-6)'),
(3291012, 0, 2, 26, 0, 0, 0, 0, 10440, 100, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - the Baron, his enemy'),
(3291012, 0, 3, 75, 1000000, 0, 0, 0, 10440, 100, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Aurius - the Baron held as his victim'),
(3291013, 0, 0, 39, 3291046, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10329137, 'Aurius - the Baron evaded: he feigns'),
(3291013, 0, 1, 4, 147, 2, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10329137, 'Aurius - no questgiver'),
(3291013, 0, 2, 37, 7, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10329137, 'Aurius - failed (7 = 2)'),
(3291014, 0, 0, 39, 3291046, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10329137, 'Aurius - the Baron is dead: he feigns'),
(3291014, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10329137, 'Aurius - questgiver'),
(3291014, 0, 2, 37, 7, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10329137, 'Aurius - done (7 = 3)'),
(3290113, 0, 0, 6, 329, 4, 1, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 309413, 'Baroness Anastari - back to her spot, the Possess refused'),
(3290113, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - the carrier gone'),
(3291047, 13, 0, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - she possesses again (13 s after the release)'),
(3291048, 15, 0, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - she possesses again (15 s after the release)'),
(3291049, 16, 0, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - she possesses again (16 s after the release)'),
(3291050, 18, 0, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - she possesses again (18 s after the release)'),
(3291051, 0, 0, 39, 3291047, 3291048, 3291049, 3291050, 0, 0, 0, 20, 25, 25, 25, 25, 0, 0, 0, 0, 0, 'Baroness Anastari - 13, 15, 16 or 18 s without a possession'),
(3291052, 0, 0, 14, 17244, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baroness Anastari - Possess off the player'),
(3291053, 0, 0, 98, 3, 2, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 9100003, 'Balnazzar - Mind Control over: the player''s threat back (slot 2)'),
(3291054, 0, 0, 76, 5000050, 900, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 4032.98, -3350.54, 115.061, 4.72157, 329149, 'Baron Rivendare''s chest - for a player on To Wake the Ashbringer'),
(3291016, 0, 0, 92, 3291054, 2017, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Rivendare - dead: the chest, for each player who needs it'),
(3291055, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Fallen Spirit - gone'),
(3291056, 1, 0, 15, 24240, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Atiesh - Red Lightning'),
(3291057, 0, 0, 115, 1610041, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, 0, 0, 0, 0, 0, 329117, 'Abominations - the walk stops: its timer disarmed, as the C++ FAIL zeroes it (instance_stratholme.cpp:568)');

DELETE FROM `gameobject_scripts` WHERE `id` IN (20761, 20768, 45220, 47273, 47274, 47275, 47276, 47277, 49592, 399000, 399001, 399002, 399003, 399004, 399005, 399006, 399007, 399008, 399009, 399010, 399011, 399012, 399013, 399014, 399015, 399016, 399017, 399018, 399019, 399020, 399021, 399022, 399023, 399024, 399025, 399026, 399027, 399028, 399029, 399030, 399031, 399032, 399033, 399034, 399035, 399039, 399040, 399041, 399042, 399043, 399044, 399045, 399046, 399047, 399048, 399049, 399050, 399051, 399052, 399053, 399054, 399055, 399056, 399057, 399058, 399059, 399060, 399061, 399062);
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(49592, 0, 0, 39, 3291002, 0, 0, 0, 54416, 0, 9, 6, 100, 0, 0, 0, 0, 0, 0, 0, 10230228, 'Gauntlet Gate - opened first: the Baron run (B287: its first step sets 0 = 1)'),
(45220, 0, 0, 39, 3290001, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10329003, 'Postbox - opened: three postmen'),
(45220, 0, 1, 15, 24627, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10329005, 'Postbox - the third: the player summons Postmaster Malown'),
(45220, 0, 2, 37, 9, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10329005, 'Postbox - the postmaster come (9 = 3)'),
(45220, 0, 3, 37, 9, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329007, 'Postbox - the second box (9 = 4, the instance counts)'),
(45220, 0, 4, 37, 9, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329011, 'Postbox - the first box (9 = 1, the instance counts)'),
(47273, 0, 0, 39, 3290001, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10329003, 'Postbox - opened: three postmen'),
(47273, 0, 1, 15, 24627, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10329005, 'Postbox - the third: the player summons Postmaster Malown'),
(47273, 0, 2, 37, 9, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10329005, 'Postbox - the postmaster come (9 = 3)'),
(47273, 0, 3, 37, 9, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329007, 'Postbox - the second box (9 = 4, the instance counts)'),
(47273, 0, 4, 37, 9, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329011, 'Postbox - the first box (9 = 1, the instance counts)'),
(47274, 0, 0, 39, 3290001, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10329003, 'Postbox - opened: three postmen'),
(47274, 0, 1, 15, 24627, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10329005, 'Postbox - the third: the player summons Postmaster Malown'),
(47274, 0, 2, 37, 9, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10329005, 'Postbox - the postmaster come (9 = 3)'),
(47274, 0, 3, 37, 9, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329007, 'Postbox - the second box (9 = 4, the instance counts)'),
(47274, 0, 4, 37, 9, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329011, 'Postbox - the first box (9 = 1, the instance counts)'),
(47275, 0, 0, 39, 3290001, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10329003, 'Postbox - opened: three postmen'),
(47275, 0, 1, 15, 24627, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10329005, 'Postbox - the third: the player summons Postmaster Malown'),
(47275, 0, 2, 37, 9, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10329005, 'Postbox - the postmaster come (9 = 3)'),
(47275, 0, 3, 37, 9, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329007, 'Postbox - the second box (9 = 4, the instance counts)'),
(47275, 0, 4, 37, 9, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329011, 'Postbox - the first box (9 = 1, the instance counts)'),
(47276, 0, 0, 39, 3290001, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10329003, 'Postbox - opened: three postmen'),
(47276, 0, 1, 15, 24627, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10329005, 'Postbox - the third: the player summons Postmaster Malown'),
(47276, 0, 2, 37, 9, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10329005, 'Postbox - the postmaster come (9 = 3)'),
(47276, 0, 3, 37, 9, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329007, 'Postbox - the second box (9 = 4, the instance counts)'),
(47276, 0, 4, 37, 9, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329011, 'Postbox - the first box (9 = 1, the instance counts)'),
(47277, 0, 0, 39, 3290001, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10329003, 'Postbox - opened: three postmen'),
(47277, 0, 1, 15, 24627, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 10329005, 'Postbox - the third: the player summons Postmaster Malown'),
(47277, 0, 2, 37, 9, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10329005, 'Postbox - the postmaster come (9 = 3)'),
(47277, 0, 3, 37, 9, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329007, 'Postbox - the second box (9 = 4, the instance counts)'),
(47277, 0, 4, 37, 9, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329011, 'Postbox - the first box (9 = 1, the instance counts)'),
(399000, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399001, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399002, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399003, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399004, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399005, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399006, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399007, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399008, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399009, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399010, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399011, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399012, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399013, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399014, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399015, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399016, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399017, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399018, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399019, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399020, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399021, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399022, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399023, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399024, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399025, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399026, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399027, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399028, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399029, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399030, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399031, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399032, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399033, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399034, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399035, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399039, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399040, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399041, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399042, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399043, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399044, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399045, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399046, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399047, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399048, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399049, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399050, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399051, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399052, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399053, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399054, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399055, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399056, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399057, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399058, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399059, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399060, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399061, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(399062, 0, 0, 39, 3290025, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 230000, 'Supply Crate - opened'),
(20761, 0, 0, 10, 160018, 5000, 0, 0, 0, 0, 0, 16, 0, 3290026, -1, 3, 3534.661, -2966.512, 125.001, 0.592, 230000, 'Scarlet Cannon - fired: a cannonball'),
(20768, 0, 0, 10, 160018, 5000, 0, 0, 0, 0, 0, 16, 0, 3290026, -1, 3, 3534.661, -2966.512, 125.001, 0.592, 230000, 'Scarlet Cannon - fired: a cannonball');

DELETE FROM `quest_end_scripts` WHERE `id` IN (5122);
INSERT INTO `quest_end_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5122, 0, 0, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 329142, 'The Medallion of Faith - Aurius is no questgiver any more'),
(5122, 0, 1, 37, 7, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 329142, 'The Medallion of Faith - his event special (7 = 4)');

DELETE FROM `map_player_script` WHERE `map_id` = 329 AND `event` = 2 AND `script_id` = 3291029;
INSERT INTO `map_player_script`
(`map_id`, `event`, `script_id`, `condition_id`, `flags`, `interval`, `comment`)
VALUES
(329, 2, 3291029, 10329130, 7, 1000, 'Stratholme rat trap A (Scarlet side): a player within 6 yd, the trap cool');

DELETE FROM `map_player_script` WHERE `map_id` = 329 AND `event` = 2 AND `script_id` = 3291035;
INSERT INTO `map_player_script`
(`map_id`, `event`, `script_id`, `condition_id`, `flags`, `interval`, `comment`)
VALUES
(329, 2, 3291035, 329133, 7, 1000, 'Stratholme rat trap B (Undead side): a player within 6 yd, the trap cool');

DELETE FROM `map_player_script` WHERE `map_id` = 329 AND `event` = 2 AND `script_id` = 3291037;
INSERT INTO `map_player_script`
(`map_id`, `event`, `script_id`, `condition_id`, `flags`, `interval`, `comment`)
VALUES
(329, 2, 3291037, 10329135, 7, 1000, 'Stratholme: a player within 10 yd of the Unforgiven spot, he not yet summoned');

DELETE FROM `aura_event_script` WHERE `spell_id` = 16336 AND `eff_index` = 0 AND `event` = 0 AND `script_id` = 3291045;
INSERT INTO `aura_event_script`
(`spell_id`, `eff_index`, `event`, `script_id`, `comment`)
VALUES
(16336, 0, 0, 3291045, 'Haunting Phantoms: applied, the holder casts 16334 or 16335 on himself every 30-90 s (B287, mod-stratholme)');

DELETE FROM `aura_event_script` WHERE `spell_id` = 17405 AND `eff_index` = 0 AND `event` = 1 AND `script_id` = 3291053;
INSERT INTO `aura_event_script`
(`spell_id`, `eff_index`, `event`, `script_id`, `comment`)
VALUES
(17405, 0, 1, 3291053, 'Mind Control (Balnazzar) removed: the player''s threat comes back (B287, mod-stratholme)');

-- Steps added to scripts the migration does not own: each found by id, command, comments.
DELETE FROM `creature_ai_scripts` WHERE `id` = 1041604 AND `command` = 80 AND `comments` = 'Bile Spewer - aggro: the gauntlet port shut (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1041604, 0, 10, 80, 1, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Bile Spewer - aggro: the gauntlet port shut (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1041604 AND `command` = 39 AND `comments` = 'Bile Spewer - aggro: the abominations walk down (trt B287)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 1041604 AND `command` = 39 AND `comments` = 'Bile Spewer - aggro: the abominations walk down';
DELETE FROM `creature_ai_scripts` WHERE `id` = 1041604 AND `command` = 115 AND `comments` = 'Bile Spewer - aggro: the abominations walk down in 20 s (instance_stratholme.cpp:501)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1041604, 0, 11, 115, 1610041, 20000, 0, 0, 54416, 0, 9, 6, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Bile Spewer - aggro: the abominations walk down in 20 s (instance_stratholme.cpp:501)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1041605 AND `command` = 80 AND `comments` = 'Bile Spewer - evade: the gauntlet port open (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1041605, 0, 10, 80, 0, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Bile Spewer - evade: the gauntlet port open (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1041704 AND `command` = 80 AND `comments` = 'Venom Belcher - aggro: the gauntlet port shut (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1041704, 0, 10, 80, 1, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Venom Belcher - aggro: the gauntlet port shut (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1041704 AND `command` = 39 AND `comments` = 'Venom Belcher - aggro: the abominations walk down (trt B287)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 1041704 AND `command` = 39 AND `comments` = 'Venom Belcher - aggro: the abominations walk down';
DELETE FROM `creature_ai_scripts` WHERE `id` = 1041704 AND `command` = 115 AND `comments` = 'Venom Belcher - aggro: the abominations walk down in 20 s (instance_stratholme.cpp:501)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1041704, 0, 11, 115, 1610041, 20000, 0, 0, 54416, 0, 9, 6, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Venom Belcher - aggro: the abominations walk down in 20 s (instance_stratholme.cpp:501)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1041705 AND `command` = 80 AND `comments` = 'Venom Belcher - evade: the gauntlet port open (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1041705, 0, 10, 80, 0, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Venom Belcher - evade: the gauntlet port open (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1039404 AND `command` = 80 AND `comments` = 'Black Guard Sentry - aggro: the gauntlet port shut (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1039404, 0, 10, 80, 1, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Black Guard Sentry - aggro: the gauntlet port shut (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1039404 AND `command` = 39 AND `comments` = 'Black Guard Sentry - aggro: the abominations walk down (trt B287)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 1039404 AND `command` = 39 AND `comments` = 'Black Guard Sentry - aggro: the abominations walk down';
DELETE FROM `creature_ai_scripts` WHERE `id` = 1039404 AND `command` = 115 AND `comments` = 'Black Guard Sentry - aggro: the abominations walk down in 20 s (instance_stratholme.cpp:501)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1039404, 0, 11, 115, 1610041, 20000, 0, 0, 54416, 0, 9, 6, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Black Guard Sentry - aggro: the abominations walk down in 20 s (instance_stratholme.cpp:501)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1039405 AND `command` = 80 AND `comments` = 'Black Guard Sentry - evade: the gauntlet port open (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1039405, 0, 10, 80, 0, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Black Guard Sentry - evade: the gauntlet port open (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1103002 AND `command` = 80 AND `comments` = 'Mindless Undead - aggro: the gauntlet port shut (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1103002, 0, 10, 80, 1, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Mindless Undead - aggro: the gauntlet port shut (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1103002 AND `command` = 39 AND `comments` = 'Mindless Undead - aggro: the abominations walk down (trt B287)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 1103002 AND `command` = 39 AND `comments` = 'Mindless Undead - aggro: the abominations walk down';
DELETE FROM `creature_ai_scripts` WHERE `id` = 1103002 AND `command` = 115 AND `comments` = 'Mindless Undead - aggro: the abominations walk down in 20 s (instance_stratholme.cpp:501)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1103002, 0, 11, 115, 1610041, 20000, 0, 0, 54416, 0, 9, 6, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Mindless Undead - aggro: the abominations walk down in 20 s (instance_stratholme.cpp:501)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1103001 AND `command` = 80 AND `comments` = 'Mindless Undead - evade: the gauntlet port open (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1103001, 0, 10, 80, 0, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Mindless Undead - evade: the gauntlet port open (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1041603 AND `command` = 37 AND `comments` = 'Bile Spewer - dead: one more abomination down (13 + 1, trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1041603, 0, 10, 37, 13, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Bile Spewer - dead: one more abomination down (13 + 1, trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1041603 AND `command` = 39 AND `comments` = 'Bile Spewer - dead: the thirteenth, Ramstein comes (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1041603, 0, 11, 39, 3291005, 0, 0, 0, 54416, 0, 9, 2, 100, 0, 0, 0, 0, 0, 0, 0, 329122, 'Bile Spewer - dead: the thirteenth, Ramstein comes (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1041703 AND `command` = 37 AND `comments` = 'Venom Belcher - dead: one more abomination down (13 + 1, trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1041703, 0, 10, 37, 13, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Venom Belcher - dead: one more abomination down (13 + 1, trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1041703 AND `command` = 39 AND `comments` = 'Venom Belcher - dead: the thirteenth, Ramstein comes (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1041703, 0, 11, 39, 3291005, 0, 0, 0, 54416, 0, 9, 2, 100, 0, 0, 0, 0, 0, 0, 0, 329122, 'Venom Belcher - dead: the thirteenth, Ramstein comes (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044002 AND `command` = 80 AND `comments` = 'Baron Rivendare - evade: Ziggurat 4 open (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044002, 0, 10, 80, 0, 0, 0, 0, 11808, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baron Rivendare - evade: Ziggurat 4 open (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044002 AND `command` = 80 AND `comments` = 'Baron Rivendare - evade: Ziggurat 5 open (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044002, 0, 11, 80, 0, 0, 0, 0, 35848, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baron Rivendare - evade: Ziggurat 5 open (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044002 AND `command` = 80 AND `comments` = 'Baron Rivendare - evade: the gauntlet port open (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044002, 0, 12, 80, 0, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baron Rivendare - evade: the gauntlet port open (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044003 AND `command` = 80 AND `comments` = 'Baron Rivendare - dead: Ziggurat 4 open (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044003, 0, 10, 80, 0, 0, 0, 0, 11808, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baron Rivendare - dead: Ziggurat 4 open (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044003 AND `command` = 80 AND `comments` = 'Baron Rivendare - dead: Ziggurat 5 open (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044003, 0, 11, 80, 0, 0, 0, 0, 35848, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baron Rivendare - dead: Ziggurat 5 open (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044003 AND `command` = 80 AND `comments` = 'Baron Rivendare - dead: the gauntlet port open (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044003, 0, 12, 80, 0, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baron Rivendare - dead: the gauntlet port open (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044001 AND `command` = 10 AND `comments` = 'Baron Rivendare - aggro: Aurius, for the one who took Dead Man''s Plea (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044001, 0, 10, 10, 10931, 1800000, 0, 0, 0, 0, 0, 0, 0, 3291012, -1, 6, 4045.71, -3357.38, 115.1, 2.08, 329126, 'Baron Rivendare - aggro: Aurius, for the one who took Dead Man''s Plea (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044001 AND `command` = 37 AND `comments` = 'Baron Rivendare - aggro: Aurius fights (7 = 1, trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044001, 0, 11, 37, 7, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 329126, 'Baron Rivendare - aggro: Aurius fights (7 = 1, trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044001 AND `command` = 80 AND `comments` = 'Baron Rivendare - aggro: Ziggurat 4 shut (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044001, 0, 12, 80, 1, 0, 0, 0, 11808, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baron Rivendare - aggro: Ziggurat 4 shut (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044001 AND `command` = 80 AND `comments` = 'Baron Rivendare - aggro: Ziggurat 5 shut (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044001, 0, 13, 80, 1, 0, 0, 0, 35848, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baron Rivendare - aggro: Ziggurat 5 shut (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044001 AND `command` = 80 AND `comments` = 'Baron Rivendare - aggro: the gauntlet port shut (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044001, 0, 14, 80, 1, 0, 0, 0, 6911, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baron Rivendare - aggro: the gauntlet port shut (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044002 AND `command` = 39 AND `comments` = 'Baron Rivendare - evade: Aurius fails (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044002, 0, 13, 39, 3291013, 0, 0, 0, 10931, 100, 8, 18, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baron Rivendare - evade: Aurius fails (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044003 AND `command` = 39 AND `comments` = 'Baron Rivendare - dead: Aurius is done (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044003, 0, 13, 39, 3291014, 0, 0, 0, 10931, 100, 8, 18, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Baron Rivendare - dead: Aurius is done (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044003 AND `command` = 39 AND `comments` = 'Baron Rivendare - dead: the run is won (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044003, 0, 14, 39, 3291015, 0, 0, 0, 54416, 0, 9, 2, 100, 0, 0, 0, 0, 0, 0, 0, 10035004, 'Baron Rivendare - dead: the run is won (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1044003 AND `command` = 39 AND `comments` = 'Baron Rivendare - dead: the chest of To Wake the Ashbringer (trt B287)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1044003, 0, 15, 39, 3291016, 0, 0, 0, 54416, 0, 9, 2, 100, 0, 0, 0, 0, 0, 0, 0, 329128, 'Baron Rivendare - dead: the chest of To Wake the Ashbringer (trt B287)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1041605 AND `command` = 39 AND `comments` = 'Bile Spewer - evade: the abominations stop walking down (trt sh-rows-r6)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1041605, 0, 11, 39, 3291057, 0, 0, 0, 54416, 0, 9, 6, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Bile Spewer - evade: the abominations stop walking down (trt sh-rows-r6)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1041705 AND `command` = 39 AND `comments` = 'Venom Belcher - evade: the abominations stop walking down (trt sh-rows-r6)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1041705, 0, 11, 39, 3291057, 0, 0, 0, 54416, 0, 9, 6, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Venom Belcher - evade: the abominations stop walking down (trt sh-rows-r6)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1039405 AND `command` = 39 AND `comments` = 'Black Guard Sentry - evade: the abominations stop walking down (trt sh-rows-r6)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1039405, 0, 11, 39, 3291057, 0, 0, 0, 54416, 0, 9, 6, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Black Guard Sentry - evade: the abominations stop walking down (trt sh-rows-r6)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 1103001 AND `command` = 39 AND `comments` = 'Mindless Undead - evade: the abominations stop walking down (trt sh-rows-r6)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1103001, 0, 11, 39, 3291057, 0, 0, 0, 54416, 0, 9, 6, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Mindless Undead - evade: the abominations stop walking down (trt sh-rows-r6)');

UPDATE `quest_template` SET `CompleteScript` = 5122 WHERE `entry` = 5122;
-- A gameobject's state as it spawns (AC3; the table from ac3_gameobject_spawn_state_whole.sql).
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 49592 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 11415 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 11414 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 11416 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 11808 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 11808 AND `ord` = 1;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 35848 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 6911 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 6908 AND `ord` = 0;
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(49592, 0, 43001, -1, 2, 0, 0, 0, 'Gauntlet Gate: locked, or the client will not use it (:277-279)'),
(11415, 0, 10070025, 0, 0, 0, 0, 0, 'Ziggurat 1: open once Baroness Anastari is dead (the C++ read Nerub''enkan''s slot: a typo)'),
(11414, 0, 70026, 0, 0, 0, 0, 0, 'Ziggurat 2: open once Nerub''enkan is dead'),
(11416, 0, 10230209, 0, 0, 0, 0, 0, 'Ziggurat 3: open once Maleki the Pallid is dead'),
(11808, 0, 230210, 0, 0, 0, 0, 0, 'Ziggurat 4: open once Ramstein is dead'),
(11808, 1, 10329101, -1, 0, 0, 0, 3291001, 'Ziggurat 4: Ramstein summoned, not dead: he comes back'),
(35848, 0, 230210, 0, 0, 0, 0, 0, 'Ziggurat 5: open once Ramstein is dead'),
(6911, 0, 429057, 0, 0, 0, 0, 0, 'Gauntlet port: open once the three crystals are down'),
(6908, 0, 429057, 0, 0, 0, 0, 0, 'Slaughter port: open once the three crystals are down');

-- The generic store's slots (AC7; the table from ac7_instance_data_slot.sql).
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 0;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 1;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 2;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 3;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 4;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 5;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 6;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 7;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 8;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 9;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 10;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 12;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 13;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 14;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 15;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 16;
DELETE FROM `instance_data_slot` WHERE `map` = 329 AND `slot` = 17;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(329, 0, 1, 'Baron run (0 off, 1 running, 2 failed, 3 done)'),
(329, 1, 1, 'Baroness Anastari (3 done)'),
(329, 2, 1, 'Nerub''enkan (3 done)'),
(329, 3, 1, 'Maleki the Pallid (3 done)'),
(329, 4, 1, 'Ramstein (1 in progress, 2 failed, 3 done, 4 special)'),
(329, 5, 1, 'Baron Rivendare (1 in progress, 2 failed, 3 done)'),
(329, 6, 0, 'Ash''ari Crystals down (0-3, 3 the slaughter open)'),
(329, 7, 1, 'Aurius (4 special, 1 fight, 2 failed, 3 done)'),
(329, 8, 1, 'Ramstein summoned (3)'),
(329, 9, 1, 'postmaster (1, 4, 3)'),
(329, 10, 1, 'the Unforgiven (3 summoned)'),
(329, 12, 4, 'an Ash''ari Crystal fell (an event)'),
(329, 13, 0, 'abominations dead (0-13)'),
(329, 14, 4, 'Black Guards dead (0-5)'),
(329, 15, 4, 'rat trap A cooling down'),
(329, 16, 4, 'rat trap B cooling down'),
(329, 17, 4, 'abomination walk loop running');

