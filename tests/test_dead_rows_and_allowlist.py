import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "tools", "db"))
import boot_gate  # noqa: E402
import dead_rows as m  # noqa: E402

ALLOW = os.path.join(os.path.dirname(__file__), "..", "tools", "db", "boot_allowlist.tsv")


def explained(line):
    return any(r[0].search(line) for r in boot_gate.load_allow_list(ALLOW))


class DeadRows(unittest.TestCase):
    def test_rule_names_are_unique(self):
        names = [r[0] for r in m.RULES]
        self.assertEqual(len(names), len(set(names)))

    def test_every_rule_is_lossless_and_idempotent(self):
        for rule in m.RULES:
            sql = m.rule_sql(rule)
            self.assertIn("CREATE TABLE IF NOT EXISTS `mcm_dead_%s`" % rule[1], sql)
            self.assertIn("INSERT INTO `mcm_dead_%s`" % rule[1], sql)
            self.assertLess(sql.index("INSERT INTO"), sql.index("DELETE" if rule[2] == "delete" else "UPDATE"))
            # the same predicate selects the ledger rows and the fixed rows, so a fixed row never matches again
            self.assertEqual(sql.count(rule[3]), 2)

    def test_zero_rules_clear_what_the_predicate_tests(self):
        for name, table, kind, pred, _lines, zero in m.RULES:
            if kind == "zero":
                col = zero.split("=")[0].strip()
                self.assertIn(col, pred, name)

    def test_unused_gossip_menu_rule_runs_before_its_option_rule_and_checks_every_user(self):
        names = [r[0] for r in m.RULES]
        self.assertLess(names.index("gossip_menu_unused_no_text"), names.index("gossip_option_no_menu"))
        pred = dict((r[0], r[3]) for r in m.RULES)["gossip_menu_unused_no_text"]
        for user in ("`npc_text`", "`creature_template`", "`gameobject_template`", "`action_menu_id`"):
            self.assertIn(user, pred)

    def test_a_delete_rule_never_reads_its_own_table_outside_a_derived_table(self):
        # MariaDB error 1093: DELETE FROM t ... WHERE ... (SELECT .. FROM t ..) is refused unless the read is a derived table
        for name, table, kind, pred, _l, _z in m.RULES:
            if kind != "delete":
                continue
            flat = pred.replace("(SELECT m.`entry` FROM `gossip_menu` m JOIN `npc_text` n ON n.`ID` = m.`text_id`)", "")
            self.assertNotIn("FROM `%s` " % table, flat, name)

    def test_empty_pool_rule_only_touches_pools_this_stage_emptied(self):
        self.assertIn("mcm_dead_pool_creature", m.EMPTY_POOL_PRED)
        self.assertIn("mcm_dead_pool_gameobject", m.EMPTY_POOL_PRED)


class AllowList(unittest.TestCase):
    def test_every_line_has_a_reason(self):
        for rx, cls, reason in boot_gate.load_allow_list(ALLOW):
            self.assertTrue(cls and len(reason) > 30, cls)

    def test_explains_inherited_lines(self):
        self.assertTrue(explained("ERROR: Calculated period for transport 176080 doesn't match db value. (1 vs 2)"))
        self.assertTrue(explained("ERROR: Script registering but script_name spell_first_aid is not assigned in database. Script will not be used."))

    def test_our_own_defects_are_not_allow_listed(self):
        self.assertFalse(explained("ERROR: Table `creature_ai_scripts` has an unknown or refused MCM target_type = 141 used for id 5500706."))
        self.assertFalse(explained("ERROR: MCM: script command 1001 refused: the id is already registered (ids are claimed first come, by one module)."))

    def test_does_not_hide_what_the_dead_row_stage_fixes(self):
        for line in ("ERROR: Table creature_movement contains path for creature guid 5, but this creature guid does not exist. Skipping.",
                     "ERROR: Table `npc_trainer` have data for creature (Entry: 3) without trainer flag, ignore",
                     "ERROR: Gameobject (Entry: 9) has gossip_menu_id = 4 for nonexistent menu",
                     "ERROR: `pool_creature` has a non existing creature spawn (GUID: 1) defined for pool id (2), skipped.",
                     "ERROR: Pool Id (43525) is empty.",
                     "ERROR: Table gossip_menu entry 62987 are using non-existing text_id 62987",
                     "ERROR: Gossip menu option (MenuId: 62987) for nonexistent menu"):
            self.assertFalse(explained(line), line)


if __name__ == "__main__":
    unittest.main()
