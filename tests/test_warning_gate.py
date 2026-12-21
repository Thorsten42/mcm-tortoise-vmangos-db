import os
import re
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "tools", "db"))
import boot_gate  # noqa: E402
import warning_classes as w  # noqa: E402

LIST = os.path.join(os.path.dirname(__file__), "..", "tools", "db", "warning_allowlist.tsv")


class WarningClasses(unittest.TestCase):
    def test_class_cuts_stamp_and_numbers(self):
        self.assertEqual(
            w.class_of("2026-12-20 22:57:13 Creature (Entry: 5) has nonexistent pet_spell_list_id (7)"),
            "Creature (Entry: N) has nonexistent pet_spell_list_id (N)")

    def test_regex_matches_the_class_and_nothing_else(self):
        line = "2026-12-20 22:57:13 Table `creature` have creature (GUID: 1 Entry: 2) with low current mana percent (-3.5%)."
        rx = re.compile(w.allow_regex(line))
        self.assertTrue(rx.search("2026-12-21 01:00:00 Table `creature` have creature (GUID: 91 Entry: 22) with low current mana percent (40%)."))
        self.assertTrue(rx.search("Table `creature` have creature (GUID: 91 Entry: 22) with low current mana percent (-7.25%)."))
        self.assertFalse(rx.search("Table `creature` have creature (GUID: 91 Entry: 22) with low current health percent (40%)."))

    def test_error_lines_are_not_warnings(self):
        import tempfile
        from pathlib import Path
        with tempfile.TemporaryDirectory() as d:
            p = Path(d) / "DBErrors.log"
            p.write_text("2026-12-20 22:57:13 ERROR: boom 1\n2026-12-20 22:57:13 warn 2\n\n", encoding="utf-8")
            self.assertEqual(w.warning_lines(p), ["2026-12-20 22:57:13 warn 2"])


class WarningAllowList(unittest.TestCase):
    def test_every_line_has_a_reason_and_a_valid_regex(self):
        rules = boot_gate.load_allow_list(LIST)
        self.assertGreater(len(rules), 10)
        self.assertEqual(len({r[0].pattern for r in rules}), len(rules))

    def test_list_explains_a_known_tortoise_line_and_not_the_open_classes(self):
        rules = boot_gate.load_allow_list(LIST)

        def hit(line):
            return any(r[0].search(line) for r in rules)

        self.assertTrue(hit("2026-12-20 22:57:13 Creature (Entry: 1234) has nonexistent pet_spell_list_id (99)"))
        self.assertFalse(hit("2026-12-20 22:57:13 Table `generic_scripts` has script (Id: 12120) not referenced from anywhere"))


if __name__ == "__main__":
    unittest.main()
