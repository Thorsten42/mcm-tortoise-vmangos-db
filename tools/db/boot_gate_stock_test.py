"""The stock allow-lists explain exactly the documented classes, in exactly the documented counts.

The fixtures are the lines of a real boot (testdata/): the baseline (stock world, every module off, no rows package) and
the map lines of the stock rows boot. A new unexplained line, or a rule that stops matching, changes a count and fails here.
Run: python boot_gate_stock_test.py"""
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import boot_gate  # noqa: E402


def lines(name):
    return [l for l in (HERE / "testdata" / name).read_text(encoding="utf-8").splitlines() if l.strip()]


def rules(default_name, stock_name, stock):
    r = boot_gate.load_allow_list(str(HERE / default_name))
    return r + boot_gate.load_allow_list(str(HERE / stock_name)) if stock else r


class StockAllowList(unittest.TestCase):
    def test_baseline_errors_all_explained_by_class(self):
        explained, unexplained = boot_gate.classify_lines(
            lines("stock_baseline_errors.txt"), rules("boot_allowlist.tsv", "stock_boot_allowlist.tsv", True))
        self.assertEqual(unexplained, [])
        self.assertEqual(explained, {"base_floor_taxi": 306, "base_floor_transport": 9,
                                     "base_floor_gameobject": 1, "base_floor_game_event": 1})

    def test_baseline_warnings_all_explained_by_class(self):
        explained, unexplained = boot_gate.classify_lines(
            lines("stock_baseline_warnings.txt"), rules("warning_allowlist.tsv", "stock_warning_allowlist.tsv", True))
        self.assertEqual(unexplained, [])
        self.assertEqual(sum(explained.values()), len(lines("stock_baseline_warnings.txt")))
        self.assertEqual(explained.get("base_floor_dbc"), 122)

    def test_map_lines_of_the_rows_boot(self):
        explained, unexplained = boot_gate.classify_lines(
            lines("stock_rows_map_errors.txt"), rules("boot_allowlist.tsv", "stock_boot_allowlist.tsv", True))
        self.assertEqual(unexplained, [])
        self.assertEqual(explained, {"tortoise_map_absent": len(lines("stock_rows_map_errors.txt"))})
        _, unexplained = boot_gate.classify_lines(
            lines("stock_rows_map_warnings.txt"), rules("warning_allowlist.tsv", "stock_warning_allowlist.tsv", True))
        self.assertEqual(unexplained, [])

    def test_rows_package_references_to_absent_content(self):
        r = rules("warning_allowlist.tsv", "stock_warning_allowlist.tsv", True)
        explained, unexplained = boot_gate.classify_lines(lines("stock_rows_package_warnings.txt"), r)
        self.assertEqual(unexplained, [])
        self.assertEqual(explained, {"package_script_without_caller": 625, "package_script_target_absent": 80,
                                     "package_content_absent": 263, "package_condition_target_absent": 69})
        # none of these classes may hide a line the baseline (no package) already shows or that a stock boot without the package shows
        _, base_unexplained = boot_gate.classify_lines(lines("stock_baseline_warnings.txt"), r)
        self.assertEqual(base_unexplained, [])
        for ln in lines("stock_baseline_warnings.txt"):
            hit = next((x for x in r if x[0].search(ln)), None)
            self.assertFalse(hit and hit[1].startswith("package_"), ln)

    def test_a_new_package_warning_kind_stays_unexplained(self):
        r = rules("warning_allowlist.tsv", "stock_warning_allowlist.tsv", True)
        new = ["Table `spawns_creatures` has a brand new kind of complaint 5"]
        _, unexplained = boot_gate.classify_lines(new, r)
        self.assertEqual(unexplained, new)

    def test_all_selection_on_stock(self):
        explained, unexplained = boot_gate.classify_lines(
            lines("stock_all_errors.txt"), rules("boot_allowlist.tsv", "stock_boot_allowlist.tsv", True))
        self.assertEqual(unexplained, [])
        self.assertEqual(explained, {"module_script_without_rows": 930, "module_data_item_absent": 788, "tortoise_map_absent": 29})
        explained, unexplained = boot_gate.classify_lines(
            lines("stock_all_warnings.txt"), rules("warning_allowlist.tsv", "stock_warning_allowlist.tsv", True))
        self.assertEqual(unexplained, [])
        self.assertEqual(explained, {"module_data_content_absent": 8, "tortoise_map_absent": 2})

    def test_module_classes_do_not_hide_baseline_lines(self):
        r = rules("boot_allowlist.tsv", "stock_boot_allowlist.tsv", True)
        for ln in lines("stock_baseline_errors.txt"):
            hit = next((x for x in r if x[0].search(ln)), None)
            self.assertFalse(hit and hit[1].startswith("module_"), ln)

    def test_a_new_module_error_stays_unexplained(self):
        r = rules("boot_allowlist.tsv", "stock_boot_allowlist.tsv", True)
        new = ["ERROR: mod-shop: something else 5 failed", "ERROR: instance_data_slot: row (map 999, slot 0, flags 0) is no dungeon or raid, past slot 63 or has unknown flags (known: 0x1F)."]
        _, unexplained = boot_gate.classify_lines(new, r)
        self.assertEqual(unexplained, new)

    def test_not_loaded_without_stock(self):
        _, unexplained = boot_gate.classify_lines(
            lines("stock_baseline_errors.txt"), rules("boot_allowlist.tsv", "stock_boot_allowlist.tsv", False))
        self.assertEqual(len(unexplained), 317)

    def test_a_new_error_stays_unexplained(self):
        r = rules("boot_allowlist.tsv", "stock_boot_allowlist.tsv", True)
        new = ["ERROR: Table `taxi_path_transitions`: somethingElse 5 does not exist",
               "ERROR: Table `instance_data_slot` has map 999, which is no dungeon or raid, skipped."]
        _, unexplained = boot_gate.classify_lines(new, r)
        self.assertEqual(unexplained, new)

    def test_every_rule_has_a_reason_and_a_known_class(self):
        for name in ("stock_boot_allowlist.tsv", "stock_warning_allowlist.tsv"):
            for rx, cls, reason in boot_gate.load_allow_list(str(HERE / name)):
                self.assertTrue(cls.startswith(("base_floor_", "package_", "module_")) or cls == "tortoise_map_absent", cls)
                self.assertGreater(len(reason), 20)


if __name__ == "__main__":
    unittest.main()
