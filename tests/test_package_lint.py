# SPDX-License-Identifier: GPL-2.0-or-later
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "tools", "db"))
import package_lint as pl

HEAD = "INSERT IGNORE INTO `conditions` (`condition_entry`,`type`,`value1`,`value2`,`value3`,`value4`,`flags`) VALUES\n"


def test_insert_row_of_type_1300_is_found_with_its_line():
    text = HEAD + "(7,1062,5,0,0,0,0),\n(8,1300,15990,0,0,0,0);\n"
    assert pl.lint_text(text) == [3]


def test_update_to_type_1300_is_found():
    assert pl.lint_text("UPDATE `conditions` SET `type` = 1300 WHERE `condition_entry` = 9;") == [1]


def test_other_types_and_a_1300_in_another_column_pass():
    text = HEAD + "(1300,1062,1300,0,0,0,0),(8,13001,0,0,0,0,0);\nUPDATE `conditions` SET `value1` = 1300 WHERE `condition_entry` = 9;\n"
    assert pl.lint_text(text) == []


def test_package_with_a_fixture_row_fails_and_a_clean_one_passes(tmp_path):
    (tmp_path / "10_x.sql").write_text(HEAD + "(1,1300,1,0,0,0,0);\n")
    out = pl.lint_package(str(tmp_path))
    assert out == ["10_x.sql:2: condition type 1300 is not supported in the rows package (see the registry note)"]
    (tmp_path / "10_x.sql").write_text(HEAD + "(1,1062,1,0,0,0,0);\n")
    assert pl.lint_package(str(tmp_path)) == []


def test_the_real_rows_package_has_no_type_1300():
    assert pl.lint_package(pl.DEFAULT_PACKAGE) == []
