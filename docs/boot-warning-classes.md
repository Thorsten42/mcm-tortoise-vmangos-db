# Boot warning classes

Source: `DBErrors.log` of the installer boot `inst-1449` (2140 non-ERROR lines, 83 classes; ERROR lines are in `boot-error-classes.md`).
Baseline: the Tortoise server's own `errors.log` of its 2026-09-28 boot (1444 lines, same line texts, older Tortoise data), column "Tortoise".
A class is a line with the time stamp cut off and every number replaced by N.

## Gate

`boot_gate.py` now counts warning-level lines of `DBErrors.log`: `warning_count`, `explained_warning_count`, `unexplained_warning_count`
(report and markdown), against `tools/db/warning_allowlist.tsv`; `--max-warnings N` fails the gate above N (default -1: report only, until the
last slice lands). `tools/db/warning_classes.py table --log ... --baseline ...` makes the table below; `allow-regex "<line>"` makes the regex of a class.

## Slice 1 (this commit)

- **498 of 2140 lines explained** (47 classes): Tortoise's own server prints the same class from the same kind of row.
  Counts match within a factor 1.6 (older dump), origin Tortoise data, the 1:1 rule keeps them. Allow-list entries carry the Tortoise count.
- **1642 lines in 36 classes stay open** (rows below), to be fixed or explained per slice.
- **generic_scripts "not referenced from anywhere" (1219 lines, the biggest class):**
  - The earlier inflation is gone: `<prefix>_world.generic_scripts` has 16549 rows / 3967 ids (raw Tortoise dump 9367 / 1758, upstream 2314 / 442).
  - The upstream collector in the core (`ScriptMgr::CollectPossibleGenericIds`) was narrower than the Tortoise server's. Core commit bfb40e7b8
    copies the Tortoise rules (commands 31, 105, 113, 3, 68 second script, `item_scripts`, the five Tortoise script tables, `gameobject_spawn_state`;
    differences: `areatrigger_scripts` kept, a table the stock schema lacks is asked only when it exists, shorter code through two helpers). The set
    feeds only two boot log lines (proof: `tools/testlab_pipeline/generic_collector_test.py`). Run on `<prefix>_world` the function's own queries leave
    **800 ids** (3003 rows); that is the expected new line count (a boot with a rebuilt core confirms it).
  - Origin of the 800 (read-only analysis, `tools/db/generic_script_refs.py`; a Tortoise reference world as reference):
    - 461: Turtle-layer ids (`tw_ids.txt`) that are unreferenced in Tortoise's own reference world too (1074 ids there): inherited, no row of
      Tortoise calls them (their caller is C++ or nothing). No row-level port gap: every Turtle-layer id that the reference world references is referenced here.
    - 7: Turtle-layer ids 4091900-4091906 (Molten Core "Rune of ... - its circle gone", command 81): newer than the reference world, but the raw Tortoise dump
      has them unreferenced too, so Tortoise's own data has no row that calls them: inherited, explained with the 461.
    - 332: upstream vmangos scripts (newer stock base dump) whose callers the Tortoise data replaced; Tortoise itself does not have these scripts, so
      its log never prints them. **Slice 2b: 274 of them, plus 60 that only they call, move to `mcm_dead_generic_scripts`** (rule
      `generic_scripts_upstream_orphan`, 401 ids, 1379 rows, lossless: a move, not a drop). Proof per id in `docs/generic-scripts-orphans.tsv`
      (made by `tools/db/generic_orphans.py`): no live caller in the converted world by any collector rule (also through generic chains, creature_ai,
      creature_movement, gossip, spell, quest, event and gameobject scripts and the Tortoise tables), not in the raw Tortoise dump, not a number in
      core/module C++, upstream callers listed (67 ids had one in `vm_world`, replaced by the Tortoise data), 70 chained ids move only with their parent.
      57 ids appear as a number in C++; each was read (coordinates, NPC/spell/text ids, no script id), marked in the proof file. **Kept: 791501**
      (Walking Bomb, Gnomeregan): `instance_gnomeregan.cpp` says the bomb walks by "its own spawn script (EventAI 791501)", the stock
      `creature_ai_scripts` 791501 starts generic 791501 (command 39), but Tortoise's row 791501 of the same id replaced it (cast only), so the
      walk script has no caller. Checked against Tortoise: its reference world has the same cast-only caller and no generic 791501; the bomb walks by C++
      (`mod-gnomeregan` `boss_thermaplugg.cpp`, `MoveFollow` once landed) and a module's script registration replaces the core's, so with the module
      on this is Tortoise's behaviour, not a gap. The row stays (module-off fallback) and the line is allow-listed with that reason.
    - Lines after the move: 800 - 331 = **469**, all explained in the allow-list (468 Turtle-layer inherited, and 791501 above).

## All classes

| lines | Tortoise | status | class |
|---:|---:|---|---|
| 1219 | 1 | **open** | `Table `generic_scripts` has script (Id: N) not referenced from anywhere` |
| 149 | 0 | **open** | `Table `creature` have creature (GUID: N Entry: N) with no CREATURE_STATIC_FLAG_NO_AUTOMATIC_REGEN and low current mana percent (N%).` |
| 101 | 101 | explained: Tortoise prints it too | `Creature (Entry: N) has nonexistent pet_spell_list_id (N)` |
| 77 | 83 | explained: Tortoise prints it too | `Table `creature_template` have creature (Entry: N) with equipment_id N not found in table `creature_equip_template`, set to no equipment.` |
| 48 | 42 | explained: Tortoise prints it too | `Table `creature` have creature (GUID: N Entry: N) with `MovementType`=N (idle) have `wander_distance`<>N, set to N.` |
| 41 | 41 | explained: Tortoise prints it too | ``creature_linking` has a non existing slave (guid: N, master_guid N), skipped` |
| 41 | 0 | **open** | `Table `npc_vendor` has duplicate items N for vendor N (or possible in vendor template N), ignoring` |
| 36 | 0 | **open** | `Table `npc_trainer` (Entry: N) has redundant reqlevel N (=spell level) for spell N` |
| 29 | 24 | explained: Tortoise prints it too | `CREATURE GROUPS: Bad leader guid N` |
| 28 | 30 | explained: Tortoise prints it too | `Creature (Entry: N) has wrong spell N defined in `auras` field in `creature_template`.` |
| 27 | 0 | **open** | `Table 'disenchant_loot_template' entry N (item disenchant id) not exist but used as loot id in DB.` |
| 16 | 0 | **open** | `Item (Entry: N) has wrong BuyCount value (N), set to default(N).` |
| 16 | 31 | explained: Tortoise prints it too | `Table `broadcast_text` is missing text id N, used in database script id N.` |
| 15 | 0 | **open** | `ObjectMgr::LoadConditions: invalid condition_entry N, skip` |
| 15 | 3 | **open** | `Table `creature_ai_scripts` has script (Id: N) not used by any creature AI events.` |
| 14 | 14 | explained: Tortoise prints it too | `Quest N has `RewRepFactionN` = N but `RewRepValueN` = N, quest will not reward this reputation.` |
| 14 | 9 | explained: Tortoise prints it too | `Table `generic_scripts` has target_paramN = N for id N, but this creature guid does not exist.` |
| 13 | 14 | explained: Tortoise prints it too | `Creature (Entry: N) has nonexistent spell list id (N)` |
| 13 | 31 | explained: Tortoise prints it too | `Table `creature_ai_scripts` has out of range broadcast text id (dataint = -N, expected positive value) in SCRIPT_COMMAND_TALK for script id N` |
| 12 | 12 | explained: Tortoise prints it too | `Creature (GUID: N) does not exist but has a record in `creature_addon`` |
| 12 | 0 | **open** | `CREATURE GROUPS: Group with leader (guid N) has member (guid N) on different map!` |
| 12 | 0 | **open** | `Table `generic_scripts` using invalid creature guid in datalong (N) in SCRIPT_COMMAND_LOAD_CREATURE_SPAWN for script id N` |
| 11 | 0 | **open** | `CONDITION_DB_GUID (entry N, type N) uses non-existent guid N in valueN, skipped` |
| 10 | 0 | **open** | `Table `creature` have creature (GUID: N Entry: N) with no CREATURE_STATIC_FLAG_NO_AUTOMATIC_REGEN and low current health percent (N%).` |
| 10 | 0 | **open** | `Table `creature_ai_scripts` has invalid coordinates (X: -N Y: N) in SCRIPT_COMMAND_TEMP_SUMMON_CREATURE for script id N` |
| 8 | 0 | **open** | `Spell N (prev: N, first: N, rank: N, req: N) listed in `spell_chain` has not found previous rank spell in table.` |
| 8 | 0 | **open** | `Item (entry=N) in creature_equip_template.itemN for entry = N is not equipable in a hand, forced to N.` |
| 8 | 8 | explained: Tortoise prints it too | `Quest N has `ReqCreatureOrGOIdN` = N but creature with entry N does not exist, quest can't be done.` |
| 8 | 0 | **open** | `Table `creature_ai_scripts` has nonsensical flag combination (data_flags = N) without a buddy for script id N` |
| 8 | 5 | explained: Tortoise prints it too | `CreatureEventAI: Event N has a non-existent script = N in actionN_script.` |
| 7 | 3 | **open** | `Item (Entry: N) has wrong item class (N) for disenchanting, remove disenchanting loot id.` |
| 7 | 7 | explained: Tortoise prints it too | `Table `creature` have creature (GUID: N Entry: N) with `MovementType`=N (random movement) but with `wander_distance`=N, replace by idle movement type ` |
| 6 | 6 | explained: Tortoise prints it too | `Creature (Entry: N) has wrong value (N) in `inhabit_type`, creature will not correctly walk/swim` |
| 6 | 0 | **open** | `Table `areatrigger_scripts` has script (Id: N) not referenced from anywhere` |
| 6 | 6 | explained: Tortoise prints it too | `Table 'reference_loot_template' entry N (reference id) not exist but used as loot id in DB.` |
| 5 | 5 | explained: Tortoise prints it too | `Spell N listed in `spell_proc_event` has exactly same proc flags as in spell.dbc, field value redundant` |
| 5 | 5 | explained: Tortoise prints it too | `Entry N in table `creature_spells` has invalid probability_N value N, setting it to N instead.` |
| 5 | 0 | **open** | `Table `quest_end_scripts` has script (Id: N) not referenced from anywhere` |
| 4 | 4 | explained: Tortoise prints it too | `Entry N in table `creature_spells` has invalid repeat timers (Min_N = N, Max_N = N), skipping spell.` |
| 3 | 0 | **open** | `Unknown item (entry=N) in creature_equip_template.itemN for entry = N, forced to N.` |
| 3 | 3 | explained: Tortoise prints it too | `Table `spell_script_target`: spellId N listed for TargetEntry N does not have any implicit target TARGET_UNIT_SCRIPT_NEAR_CASTER(N) or TARGET_LOCATION` |
| 3 | 3 | explained: Tortoise prints it too | `Table 'pickpocketing_loot_template' entry N (creature pickpocket lootid) not exist but used as loot id in DB.` |
| 3 | 3 | explained: Tortoise prints it too | `Table `npc_gossip` have nonexistent creature (GUID: N) entry, ignore. ` |
| 3 | 0 | **open** | `Table `creature_movement_scripts` contains unused script, id N.` |
| 3 | 0 | **open** | `Table `locales_creature` has data for not existed creature entry N, skipped.` |
| 3 | 0 | **open** | `Table `generic_scripts` has target_paramN = N for id N, but this gameobject guid does not exist.` |
| 3 | 3 | explained: Tortoise prints it too | `CreatureEventAI:  Creature N has EFLAG_REPEATABLE set. Event can never be repeatable. Removing flag for event N.` |
| 2 | 2 | explained: Tortoise prints it too | `Item (Entry: N) has wrong (not existing) faction in RequiredReputationFaction (N)` |
| 2 | 2 | explained: Tortoise prints it too | `Table `item_required_target`: creature template entry N does not exist.` |
| 2 | 2 | explained: Tortoise prints it too | `Quest N has `RequiredSkill` = N but this skill does not exist` |
| 2 | 0 | **open** | `CONDITION _AND or _OR (entry N, type -N) has valueN N without proper condition, skipped` |
| 2 | 2 | explained: Tortoise prints it too | `Table `areatrigger_tavern` has area trigger (ID:N) not listed in `AreaTrigger.dbc`.` |
| 2 | 2 | explained: Tortoise prints it too | `Table 'creature_loot_template' entry N group N has total chance > N% (N)` |
| 2 | 2 | explained: Tortoise prints it too | `Table `npc_vendor_template` has vendor template N not used by any vendors ` |
| 2 | 0 | **open** | `Table `creature_ai_scripts` has invalid coordinates (X: -N Y: -N) in SCRIPT_COMMAND_TEMP_SUMMON_CREATURE for script id N` |
| 2 | 2 | explained: Tortoise prints it too | `CreatureEventAI:  Creature N has paramN and paramN=N (RepeatMin/RepeatMax) but cannot be repeatable without timers. Removing EFLAG_REPEATABLE for even` |
| 2 | 2 | explained: Tortoise prints it too | `CreatureEventAI:  Event N has script for non-existing creature entry (N), skipping.` |
| 1 | 1 | explained: Tortoise prints it too | `Gameobject (Entry: N GoType: N) have dataN=N but TaxiPath (Id: N) not exist.` |
| 1 | 1 | explained: Tortoise prints it too | `Spell N listed in `spell_threat` as custom rank has same data as Rank N, so redundant` |
| 1 | 1 | explained: Tortoise prints it too | `Item (Entry: N) has non existing first page (Id:N)` |
| 1 | 0 | **open** | `>> Loaded `reputation_reward_rate`, table is empty!` |
| 1 | 1 | explained: Tortoise prints it too | `Quest N has `NextQuestInChain` = N but quest N does not exist, quest chain will not work.` |
| 1 | 1 | explained: Tortoise prints it too | `Quest N has `ZoneOrSort` = N (zone case) but zone with this id does not exist.` |
| 1 | 1 | explained: Tortoise prints it too | `Quest N has `ReqCreatureOrGOIdN` = N but `ReqCreatureOrGOCountN` = N.` |
| 1 | 0 | **open** | `Quest condition (entry N, type N) specifies non-existent quest (N), skipped` |
| 1 | 0 | **open** | `CONDITION_OBJECT_FIT_CONDITION (entry N, type N) has valueN N without proper condition, skipped` |
| 1 | 1 | explained: Tortoise prints it too | `Table 'gameobject_loot_template' entry N item N: item entry not listed in `item_template` - skipped` |
| 1 | 1 | explained: Tortoise prints it too | `Table 'gameobject_loot_template' entry N isn't gameobject lootid and not referenced from loot, and then useless.` |
| 1 | 1 | explained: Tortoise prints it too | `Table 'item_loot_template' entry N group N has total chance > N% (N)` |
| 1 | 1 | explained: Tortoise prints it too | `Table 'pickpocketing_loot_template' entry N item N: item entry not listed in `item_template` - skipped` |
| 1 | 1 | explained: Tortoise prints it too | `Table 'skinning_loot_template' entry N (creature skinning id) not exist but used as loot id in DB.` |
| 1 | 0 | **open** | `Table `gossip_scripts` using non-boolean value in datalong (N) in SCRIPT_COMMAND_FOLLOW_ESCORT for script id N` |
| 1 | 0 | **open** | `Table gossip_menu_option for menu N, id N has unknown option id N. Option will not be used` |
| 1 | 1 | explained: Tortoise prints it too | `Table `npc_vendor` for vendor N contain nonexistent item (N), ignoring` |
| 1 | 1 | explained: Tortoise prints it too | `BattleGroundEvent: missing db-data for map:N, eventN:N, eventN:N ("Ryson's Beacon Horde")` |
| 1 | 1 | explained: Tortoise prints it too | `BattleGroundEvent: missing db-data for map:N, eventN:N, eventN:N ("Ryson's Beacon Alliance")` |
| 1 | 0 | **open** | `Table `spell_scripts` has unsupported spell (Id: N) without SPELL_EFFECT_SCRIPT_EFFECT (N) spell effect` |
| 1 | 0 | **open** | `Table `gameobject_scripts` has condition = N for script id N, but this condition entry does not exist.` |
| 1 | 0 | **open** | `Table `event_scripts` has condition = N for script id N, but this condition entry does not exist.` |
| 1 | 0 | **open** | `Table `generic_scripts` has datalongN=N for a non-existent creature spells template in SCRIPT_COMMAND_CREATURE_SPELLS for script id N.` |
| 1 | 0 | **open** | `Table `generic_scripts` has invalid gameobject (GUID: N) in SCRIPT_COMMAND_LOAD_GAMEOBJECT_SPAWN for script id N` |
| 1 | 0 | **open** | `Table `generic_scripts` does not contain script (Id: N) referenced from another script` |
| 1 | 1 | explained: Tortoise prints it too | `Table `battleground_template` for id N associated with nonexistent refloot id N. Setting to N.` |

## Slice 3: allow-list proofs and conditions

- `NO_AUTOMATIC_REGEN` 159 lines: upstream-core diagnostic (Tortoise core has no such check, baseline 0); all 159 creature rows (guid, entry, current
  health/mana percent) are identical in the raw Tortoise dump -> allow-list enumerated by guid, proof `docs/creature-regen-flag-proof.tsv`.
- `npc_vendor` duplicate items 41 and `npc_trainer` redundant reqlevel 36: every row identical in the raw Tortoise dump -> allow-list per row, proofs
  `docs/npc-vendor-duplicates-proof.tsv`, `docs/npc-trainer-reqlevel-proof.tsv`.
- Conditions (15 "invalid condition_entry" + 11 DB_GUID + 3 AND/OR/fit + 1 quest = 30 lines): upstream conditions whose spawn / quest does not exist in
  the Tortoise world (13 type-52 guids, quest 7670, 10036001); the core already skips them, so they move to `mcm_dead_conditions` by rules
  `conditions_db_guid_missing`, `conditions_quest_missing`, `conditions_dangling_link_1/2` (no runtime change). The other rows that name these
  conditions (event_scripts 3600101, gameobject_scripts 26206) keep their own line.

## Slice 5 (2026-12-21): the last 13 unexplained lines

All 13 are Tortoise rows present in source_world (raw Tortoise), allow-listed with their origin:
8 creature_equip_template lines (entries 20153, 20184-20186, 20189, 20195, 20196, 20445: a non-hand item in a hand slot; the same item is in the raw row),
reputation_reward_rate empty (empty in source_world and vm_world), gossip_menu_option 5500930 id 1 (option 20 unknown to the core), spell_scripts 19250 (no script effect),
and the two script lines naming condition 10036002 (Deadmines cannon; its operand 10036001, type 55, is in source_world but the conversion could not carry it, so the core skips the
condition exactly as it skips the dependent scripts).
With the conditions rules (slice 3), the generic-orphan move and the core collector (a rebuild with core bfb40e7b8), the expected unexplained count of a rerun is 0;
the --max-warnings default is set from that measurement.

## Measured result (2026-12-22)

Fresh installs of core 1fe2e978c with this database (718d955): selection `all` 0 unexplained errors and 0 unexplained warnings; selection `rows` ERROR 195/0 unexplained and warnings 1538/0 unexplained; selection `both` (35/35 modules) 0 unexplained. The installers now pass `--max-warnings` from `gates.boot_max_warnings` (default 0), so a boot with an unexplained warning fails the gate. Last classes closed on the way: generic script 175268 moved with its orphaned parent 175270 (895628b), the rows-only script_waypoint lines (7 escort NPCs without escort AI in rows) allow-listed with their reason, the rows-only battleground_template lines gone with mod-world-safe-locs in the rows selection.
