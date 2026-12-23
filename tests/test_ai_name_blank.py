# SPDX-License-Identifier: GPL-2.0-or-later
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "tools", "db"))
import ai_name_blank as m  # noqa: E402


class Blank(unittest.TestCase):
    def test_lists_are_disjoint(self):
        self.assertFalse(set(m.BLANK) & set(m.NO_EVENTS))
        self.assertEqual(len(m.ALL), len(set(m.ALL)))

    def test_guards(self):
        sql = m.generic_sql()
        self.assertIn("`ai_name` = 'EventAI'", sql)
        self.assertIn("NOT EXISTS", sql)


if __name__ == "__main__":
    unittest.main()
