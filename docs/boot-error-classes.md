# Clean boot ERROR lines: classes and what was done (MCM-1449)

Baseline: boot of `t1_clean` (installer conversion 2026-12-20), `boot_gate.py --max-errors -1`: **722 ERROR lines**.

Rule: an ERROR line is never harmless. Either the conversion removes its cause (`tools/db/dead_rows.py`, lossless: every removed or
zeroed row is kept in `mcm_dead_<table>` with the rule name), or the line is proven identical in upstream vmangos or in Tortoise's own
core and listed with a reason in `tools/db/boot_allowlist.tsv`. The core is untouched.

| Class | Lines | Origin | Treatment |
|---|---|---|---|
| creature_movement path for a nonexistent creature guid | 314 | raw Tortoise rows (17 guids), vm_world has none | dead_rows `movement_orphan_guid` |
| npc_trainer rows of a creature without the trainer flag | 66 (1547 rows) | raw Tortoise | `trainer_without_flag` |
| gameobject gossip_menu_id for a nonexistent menu | 63 | raw Tortoise | `go_questgiver_no_menu` (data3 = 0) |
| creature gossip_menu_id for a nonexistent menu | 4 | raw | `creature_no_menu` |
| gossip menu option for a nonexistent menu | 2 | raw | `gossip_option_no_menu` |
| trap GO missing / not a trap | 31 + 1 | raw | `go_*_no_trap`, `go_focus_trap_not_a_trap` (link = 0) |
| locales_gameobject / game_event_creature_data / locales_gossip_menu_option orphans | 20 / 14 / 14 | raw | `*_orphan` rules |
| pool_creature / pool_gameobject spawn that does not exist, empty pool 43525 | 9 / 6 / 1 | raw | `pool_*_orphan`, `pool_emptied` |
| game_event_quest, gameobject_questrelation/involvedrelation orphans | 4 / 1 / 1 | raw | `event_quest_orphan`, `go_*relation_orphan` |
| gossip_menu / fishing_loot_template condition_id that does not exist | 2 / 2 | raw | `*_condition_missing` (condition_id = 0, the core ignores it anyway) |
| transport period mismatch | 11 | `transports` identical in vm_world, raw, t1_clean | allow-list `transport_period` |
| Script registering but script_name not assigned | 102 | upstream C++ scripts Tortoise never assigns; Tortoise's core logs the same | allow-list |
| No script found for script_name | 28 | Tortoise names with no code yet (module backlog EX05) | allow-list |
| mod-shop skipped items 314, 456 | 2 | Tortoise rows with an unknown item | allow-list |
| gossip_menu with no npc_text and no user (62987; menu line + its option line) | 2 | raw | `gossip_menu_unused_no_text` (+ `gossip_option_no_menu` for its option) |
| pool map mix (pool_pool 5665, pool_gameobject 5004) | 12 | raw, upstream PoolMapChecker skips the foreign members | allow-list |
| GO 210287 type 22 with spell 0 | 1 | raw | allow-list |

Own defects fixed instead of allow-listed (manager 2026-12-20): MCM target types 141/143 (Tortoise 41/43) are registered by `McmTwTargets.cpp` since core
ca9774b09 (17:13), the measured boot ran a DLL built at 15:06 - the 7 lines are gone on a current build; `mod-real` provoked three registry refusals on every
boot, now only with `mod-real.GuardSelfTest = 1` (core 2fb650d28).

## Origin proof of each allow-listed class

* **transport period (11):** `transports` has the same 13 rows in vm_world (upstream), raw Tortoise `source_world` and t1_clean; the period check compares them with the client DBC path, so the line is upstream's and Tortoise's.
* **script registering but not assigned (102 lines, 98 names):** 96 of the 98 names are assigned in the stock vmangos DB (vmlin_vmbase) and none are in Tortoise's data: the core registers the upstream C++ scripts (spell_*, at_*, boss_*) that Tortoise data never uses; Tortoise's core logs this message for any unassigned class (ScriptMgr.cpp:4059). 5 names (boss_feugen, boss_magmadar, boss_stalagg, boss_thaddius, mob_masters_eye) are assigned in raw Tortoise but blank in the rows world on purpose: the rows layer replaces the C++ by EventAI rows (checked: creature 11982 and 15928 have script_name '' and ai_name EventAI in t1_clean).
* **no script found (28):** 27 of the names are assigned in raw Tortoise data and exist in no vmangos DB; they are Tortoise C++ scripts without a ported module yet (module backlog EX05); Tortoise's own core resolves them from its modules.
* **pool map mix (12):** pool_pool rows 5004/5031/5164 -> mother 5665 are the same in raw Tortoise (the mother mixes map 0 and map 229 children); the core's PoolMapChecker is upstream code and skips the foreign members the same way.
* **mod-shop 314, 456 (2):** both `shop_items` rows are byte-equal in raw Tortoise (item 92041 / 68070 unknown there too); the module skips them by design.
* **gossip_menu 62987 (2 lines):** raw Tortoise has the menu row and no npc_text 62987, and nothing opens it (no creature, gameobject or option names it; Nar'lan uses 6298701). The core skips it and logs its option as nonexistent; the unused menu and its option are moved to `mcm_dead_gossip_menu` / `mcm_dead_gossip_menu_option`.
* **GO 210287 (1):** raw Tortoise has type 22 data0 = 0 for it (checked).

Expected after: 722 - 563 (dead rows) - 7 (stale DLL) - 3 (mod-real) = **149 allow-listed lines, 0 unexplained**; `boot_gate` now reports `error_count`, `explained_error_count`
and `unexplained_error_count`, and `--max-errors` is checked against the unexplained ones. The number counts only after a rerun of the installer.
