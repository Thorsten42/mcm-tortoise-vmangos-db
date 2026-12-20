#!/usr/bin/env python3
"""Dead rows: rows (and references) the converted world carries that the core's loaders skip with an ERROR line (MCM-1449).

The Tortoise source world holds them too (its own core logs the same lines or skips them quietly, see docs/boot-error-classes.md), so
the conversion copies them. A row whose parent does not exist, or a reference to a menu / trap / condition that does not exist, is
read by nothing: the core skips it, and the boot log counts an ERROR. This stage takes them out of the live tables after the last
writer of those tables and before carry_src. Nothing is lost:

  * undo is by hand from the ledger: INSERT the rows back / copy the saved column back by the table's key;
  * a removed row goes to `mcm_dead_<table>` (first column `mcm_rule`, then the table's own columns, no keys);
  * a zeroed reference keeps the whole old row there too (the row as it was, before the UPDATE);
  * every rule only fires on rows that still offend, so a rerun inserts and changes nothing.

  dead_rows.py check --db WORLD          exit 1 while a rule still finds offending rows (the gate)
  dead_rows.py count --db WORLD          offending rows per rule against the log lines of the 2026-12-20 boot (documentation)
  dead_rows.py apply --db WORLD          ledger + fix, rule by rule in order

Rules are ordered: a rule may leave work for a later one (menu options go before their locale rows, pool members before the empty pools).
"""
import argparse
import subprocess
import sys

LEDGER = "mcm_dead_%s"

# (rule, table, kind, offending-row predicate over alias t, log lines of the 2026-12-20 boot, SET clause for kind 'zero')
# Predicates read parent tables only; none reads the table it fixes except pools and the unused-menu rule (written with a derived table: MariaDB refuses to DELETE from a table it also reads, error 1093).
RULES = [
    ("movement_orphan_guid", "creature_movement", "delete",
     "NOT EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid` = t.`id`)", 314, None),
    ("trainer_without_flag", "npc_trainer", "delete",
     "t.`entry` IN (SELECT c.`entry` FROM `creature_template` c WHERE (c.`npc_flags` & 16) = 0 AND c.`patch` = "
     "(SELECT MAX(x.`patch`) FROM `creature_template` x WHERE x.`entry` = c.`entry`))", 66, None),
    # a menu whose every row names a missing npc_text and that nothing opens: the core skips it at load and then
    # logs its options as being for a nonexistent menu, so both go (the options by the next rule)
    ("gossip_menu_unused_no_text", "gossip_menu", "delete",
     "t.`entry` NOT IN (SELECT d.`entry` FROM (SELECT m.`entry` FROM `gossip_menu` m JOIN `npc_text` n ON n.`ID` = m.`text_id`) d) AND "
     "NOT EXISTS (SELECT 1 FROM `creature_template` c WHERE c.`gossip_menu_id` = t.`entry`) AND "
     "NOT EXISTS (SELECT 1 FROM `gameobject_template` g WHERE (g.`type` = 2 AND g.`data3` = t.`entry`) OR (g.`type` = 10 AND g.`data19` = t.`entry`)) AND "
     "NOT EXISTS (SELECT 1 FROM `gossip_menu_option` o WHERE o.`action_menu_id` = t.`entry`)", 1, None),
    ("gossip_option_no_menu", "gossip_menu_option", "delete",
     "NOT EXISTS (SELECT 1 FROM `gossip_menu` m WHERE m.`entry` = t.`menu_id`)", 2, None),
    ("go_questgiver_no_menu", "gameobject_template", "zero",
     "t.`type` = 2 AND t.`data3` > 0 AND NOT EXISTS (SELECT 1 FROM `gossip_menu` m WHERE m.`entry` = t.`data3`)", 63, "t.`data3` = 0"),
    ("go_goober_no_menu", "gameobject_template", "zero",
     "t.`type` = 10 AND t.`data19` > 0 AND NOT EXISTS (SELECT 1 FROM `gossip_menu` m WHERE m.`entry` = t.`data19`)", 0, "t.`data19` = 0"),
    ("creature_no_menu", "creature_template", "zero",
     "t.`gossip_menu_id` > 0 AND NOT EXISTS (SELECT 1 FROM `gossip_menu` m WHERE m.`entry` = t.`gossip_menu_id`)", 4, "t.`gossip_menu_id` = 0"),
    ("go_button_no_trap", "gameobject_template", "zero",
     "t.`type` = 1 AND t.`data3` > 0 AND NOT EXISTS (SELECT 1 FROM `gameobject_template` g WHERE g.`entry` = t.`data3`)", 0, "t.`data3` = 0"),
    ("go_chest_no_trap", "gameobject_template", "zero",
     "t.`type` = 3 AND t.`data7` > 0 AND NOT EXISTS (SELECT 1 FROM `gameobject_template` g WHERE g.`entry` = t.`data7`)", 0, "t.`data7` = 0"),
    ("go_focus_no_trap", "gameobject_template", "zero",
     "t.`type` = 8 AND t.`data2` > 0 AND NOT EXISTS (SELECT 1 FROM `gameobject_template` g WHERE g.`entry` = t.`data2`)", 0, "t.`data2` = 0"),
    ("go_goober_no_trap", "gameobject_template", "zero",
     "t.`type` = 10 AND t.`data12` > 0 AND NOT EXISTS (SELECT 1 FROM `gameobject_template` g WHERE g.`entry` = t.`data12`)", 0, "t.`data12` = 0"),
    ("go_focus_trap_not_a_trap", "gameobject_template", "zero",
     "t.`type` = 8 AND t.`data2` > 0 AND EXISTS (SELECT 1 FROM `gameobject_template` g WHERE g.`entry` = t.`data2` AND g.`type` <> 6)", 1, "t.`data2` = 0"),
    ("locales_gameobject_orphan", "locales_gameobject", "delete",
     "NOT EXISTS (SELECT 1 FROM `gameobject_template` g WHERE g.`entry` = t.`entry`)", 20, None),
    ("event_creature_data_orphan", "game_event_creature_data", "delete",
     "NOT EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid` = t.`guid`)", 14, None),
    ("locales_gossip_option_orphan", "locales_gossip_menu_option", "delete",
     "NOT EXISTS (SELECT 1 FROM `gossip_menu_option` o WHERE o.`menu_id` = t.`menu_id` AND o.`id` = t.`id`)", 14, None),
    ("pool_creature_orphan", "pool_creature", "delete",
     "NOT EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid` = t.`guid`)", 9, None),
    ("pool_gameobject_orphan", "pool_gameobject", "delete",
     "NOT EXISTS (SELECT 1 FROM `gameobject` g WHERE g.`guid` = t.`guid`)", 6, None),
    ("event_quest_orphan", "game_event_quest", "delete",
     "NOT EXISTS (SELECT 1 FROM `quest_template` q WHERE q.`entry` = t.`quest`)", 4, None),
    ("go_questrelation_orphan", "gameobject_questrelation", "delete",
     "NOT EXISTS (SELECT 1 FROM `gameobject_template` g WHERE g.`entry` = t.`id`)", 1, None),
    ("go_involvedrelation_orphan", "gameobject_involvedrelation", "delete",
     "NOT EXISTS (SELECT 1 FROM `gameobject_template` g WHERE g.`entry` = t.`id`)", 1, None),
    ("gossip_menu_condition_missing", "gossip_menu", "zero",
     "t.`condition_id` > 0 AND NOT EXISTS (SELECT 1 FROM `conditions` c WHERE c.`condition_entry` = t.`condition_id`)", 2, "t.`condition_id` = 0"),
    ("fishing_loot_condition_missing", "fishing_loot_template", "zero",
     "t.`condition_id` > 0 AND NOT EXISTS (SELECT 1 FROM `conditions` c WHERE c.`condition_entry` = t.`condition_id`)", 2, "t.`condition_id` = 0"),
    # a pool whose gameobject members are on map 0 and that also holds a creature of an instanceable map: the core
    # skips the whole pool (and the parent pools) at load. The creature is the foreign member of the Tortoise source.
    ("pool_creature_foreign_map", "pool_creature", "delete",
     "EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid` = t.`guid` AND EXISTS (SELECT 1 FROM `pool_gameobject` pg "
     "JOIN `gameobject` g ON g.`guid` = pg.`guid` WHERE pg.`pool_entry` = t.`pool_entry` AND g.`map` <> c.`map`))", 12, None),
    # a spellcaster object with no spell, no spawn and no reference anywhere
    ("go_spellcaster_no_spell_unused", "gameobject_template", "delete",
     "t.`type` = 22 AND t.`data0` = 0 AND NOT EXISTS (SELECT 1 FROM `gameobject` g WHERE g.`id` = t.`entry`) AND "
     "NOT EXISTS (SELECT 1 FROM `locales_gameobject` l WHERE l.`entry` = t.`entry`) AND "
     "NOT EXISTS (SELECT 1 FROM `gameobject_questrelation` q WHERE q.`id` = t.`entry`) AND "
     "NOT EXISTS (SELECT 1 FROM `gameobject_involvedrelation` q WHERE q.`id` = t.`entry`)", 1, None),
    # The core moves a transport by the path time it calculates from the client's path data (ShipTransport::SetPeriod(pathTime)); the
    # `period` column is only compared with that value at boot (TransportMgr "Calculated period ... doesn't match db value"). Tortoise's own
    # core never reads the column (its transports table is guid, entry), so the Tortoise values are leftovers: the five within 1 to 554 ms
    # are rounding, the six 13 to 223 s off are placeholders. The column is set to the calculated value, the ledger keeps the old one.
    ("transport_period_calculated", "transports", "zero",
     "t.`entry` IN (176231, 177233, 175080, 176244, 20809, 20808, 181646, 190549, 190550, 190552, 176250) AND t.`period` <> CASE t.`entry` WHEN 176231 THEN 329312 WHEN 177233 THEN 317040 WHEN 175080 THEN 303462 WHEN 176244 THEN 316411 WHEN 20809 THEN 355554 WHEN 20808 THEN 363975 WHEN 181646 THEN 234534 WHEN 190549 THEN 566763 WHEN 190550 THEN 245034 WHEN 190552 THEN 374052 WHEN 176250 THEN 300055 ELSE t.`period` END", 11,
     "t.`period` = CASE t.`entry` WHEN 176231 THEN 329312 WHEN 177233 THEN 317040 WHEN 175080 THEN 303462 WHEN 176244 THEN 316411 WHEN 20809 THEN 355554 WHEN 20808 THEN 363975 WHEN 181646 THEN 234534 WHEN 190549 THEN 566763 WHEN 190550 THEN 245034 WHEN 190552 THEN 374052 WHEN 176250 THEN 300055 ELSE t.`period` END"),
    # script names that name no code anywhere: '0' is an export artefact; the others are named by Tortoise rows whose
    # C++ does not exist in the Tortoise source either (Tortoise logs "Script not found" for them too). Clearing the
    # name changes nothing at run time and the ledger keeps the old name.
    ("script_name_zero_creature", "creature_template", "zero", "t.`script_name` = '0'", 1, "t.`script_name` = ''"),
    ("script_name_zero_gameobject", "gameobject_template", "zero", "t.`script_name` = '0'", 1, "t.`script_name` = ''"),
    ("script_name_no_code_creature", "creature_template", "zero", "t.`script_name` IN ('npc_alexandros_mograine', 'duplicate_tirion_fordring', 'npc_breanna_darrowmont', 'npc_chieftain_icepaw', 'npc_chromie_dialogue', 'npc_distance_trigger', 'npc_frostshiv', 'npc_kitten', 'npc_lady_ripper', 'npc_nasuna', 'npc_surgeon_go', 'npc_teslinah')", 12, "t.`script_name` = ''"),
    ("script_name_no_code_gameobject", "gameobject_template", "zero", "t.`script_name` IN ('custom_dungeon_portal', 'go_airplane', 'go_curious_leaf')", 3, "t.`script_name` = ''"),
    ("script_name_no_code_item", "item_template", "zero", "t.`script_name` IN ('item_radio', 'item_temporal_bronze_disc')", 2, "t.`script_name` = ''"),
    ("script_name_no_code_spell", "spell_template", "zero", "t.`script_name` = 'spell_druid_wrath'", 1, "t.`script_name` = ''"),
]


def run_sql(a, sql):
    r = subprocess.run([a.mysql, "-h" + a.host, "-P" + str(a.port), "-u" + a.user, "-p" + a.password, a.db], input=sql,
                       capture_output=True, encoding="utf-8", errors="replace")
    if r.returncode:
        raise SystemExit("sql failed: " + (r.stderr.strip().splitlines() or ["?"])[-1])


def query(a, sql):
    r = subprocess.run([a.mysql, "-h" + a.host, "-P" + str(a.port), "-u" + a.user, "-p" + a.password, "-N", "-B", a.db, "-e", sql],
                       capture_output=True, encoding="utf-8", errors="replace")
    if r.returncode:
        raise SystemExit("query failed: " + (r.stderr.strip().splitlines() or ["?"])[-1])
    return [line.split("\t") for line in r.stdout.splitlines() if line.strip()]


def table_exists(a, table):
    return bool(query(a, "SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = '%s'" % table))


def count_sql(table, pred):
    return "SELECT COUNT(*) FROM `%s` t WHERE %s" % (table, pred)


def rule_sql(rule):
    name, table, kind, pred, _lines, zero = rule
    ledger = LEDGER % table
    out = ["CREATE TABLE IF NOT EXISTS `%s` AS SELECT CAST('' AS CHAR(48)) AS `mcm_rule`, t.* FROM `%s` t WHERE 0;" % (ledger, table),
           "INSERT INTO `%s` SELECT '%s', t.* FROM `%s` t WHERE %s;" % (ledger, name, table, pred)]
    if kind == "delete":
        out.append("DELETE t FROM `%s` t WHERE %s;" % (table, pred))
    else:
        out.append("UPDATE `%s` t SET %s WHERE %s;" % (table, zero, pred))
    return "\n".join(out) + "\n"


# a pool that lost its members to pool_*_orphan: no creature, gameobject or child pool names it any more
EMPTY_POOL_PRED = ("NOT EXISTS (SELECT 1 FROM `pool_creature` x WHERE x.`pool_entry` = t.`entry`) AND "
                   "NOT EXISTS (SELECT 1 FROM `pool_gameobject` x WHERE x.`pool_entry` = t.`entry`) AND "
                   "NOT EXISTS (SELECT 1 FROM `pool_pool` x WHERE x.`mother_pool` = t.`entry`) AND "
                   "t.`entry` IN (SELECT `pool_entry` FROM `mcm_dead_pool_creature` UNION SELECT `pool_entry` FROM `mcm_dead_pool_gameobject`)")


def all_rules(a):
    """RULES, plus the empty-pool rule once its ledgers exist (it is only defined for pools this stage emptied)."""
    rules = list(RULES)
    if table_exists(a, LEDGER % "pool_creature") and table_exists(a, LEDGER % "pool_gameobject"):
        rules.append(("pool_emptied", "pool_template", "delete", EMPTY_POOL_PRED, 1, None))
    return rules


def offending(a):
    result = []
    for rule in all_rules(a):
        name, table, _kind, pred, lines, _zero = rule
        if not table_exists(a, table):
            continue
        n = int(query(a, count_sql(table, pred))[0][0])
        result.append((name, table, n, lines))
    return result


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("mode", choices=("check", "count", "apply"))
    ap.add_argument("--db")
    ap.add_argument("--host", default="127.0.0.1")
    ap.add_argument("--port", type=int, default=3317)
    ap.add_argument("--user", default="mangos")
    ap.add_argument("--password", default="mangos")
    ap.add_argument("--mysql", default="mysql")
    a = ap.parse_args(argv)
    if not a.db:
        raise SystemExit("--db is required")
    if a.mode in ("check", "count"):
        rows = offending(a)
        bad = 0
        for name, table, n, lines in rows:
            print("%-34s %-28s offending %5d   (boot log lines 2026-12-20: %d)" % (name, table, n, lines))
            bad += n
        print("rules: %d, offending rows: %d" % (len(rows), bad))
        return 1 if (bad and a.mode == "check") else 0
    # apply: the static rules first, then the pools those rules emptied
    for rule in RULES:
        if table_exists(a, rule[1]):
            run_sql(a, rule_sql(rule))
    for rule in all_rules(a)[len(RULES):]:
        run_sql(a, rule_sql(rule))
    print("dead rows applied to %s" % a.db)
    return 0


if __name__ == "__main__":
    sys.exit(main())
