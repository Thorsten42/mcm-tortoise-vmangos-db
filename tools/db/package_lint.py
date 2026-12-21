#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-2.0-or-later
"""Static lint of the rows package (sql/rows_package/*.sql). Reads the files only; no database.

  package_lint.py [--package DIR]      exit 1 and one line per finding

Checks:
  condition type 1300 (SCRIPT_REGISTERED) is not supported in the rows package. It asks whether a new-style CreatureScript object is
  bound to a creature template, and no module registers one, so it is false everywhere; a row gated on its reverse would always fire.
  A type-1300 condition is a `conditions` row (INSERT ... (type, ...) or UPDATE ... SET `type` = 1300); generic_scripts, creature_ai_* and
  the other tables only name such a row by condition_id, and composites name it as an operand row, so the rows are what to refuse.
"""
import argparse
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT_PACKAGE = os.path.join(HERE, "..", "..", "sql", "rows_package")
UNSUPPORTED_TYPE = 1300
MESSAGE = "condition type 1300 is not supported in the rows package (see the registry note)"

INSERT_RE = re.compile(r"\b(?:INSERT|REPLACE)\b[^;]*?\bINTO\s+`?conditions`?\s*\(([^)]*)\)\s*VALUES\s*(.*?);", re.I | re.S)
TUPLE_RE = re.compile(r"\(([^()]*)\)")
UPDATE_RE = re.compile(r"\bUPDATE\s+`?conditions`?\s+SET\s+(.*?)\bWHERE\b", re.I | re.S)


def lint_text(text):
    """Return the 1-based line numbers of every conditions row of the unsupported type in one file's text."""
    hits = []
    for m in INSERT_RE.finditer(text):
        cols = [c.strip().strip("`").lower() for c in m.group(1).split(",")]
        if "type" not in cols:
            continue
        at = cols.index("type")
        for t in TUPLE_RE.finditer(m.group(2)):
            vals = [v.strip() for v in t.group(1).split(",")]
            if len(vals) > at and vals[at] == str(UNSUPPORTED_TYPE):
                hits.append(text.count("\n", 0, m.start(2) + t.start()) + 1)
    for m in UPDATE_RE.finditer(text):
        if re.search(r"`?\btype`?\s*=\s*%d\b" % UNSUPPORTED_TYPE, m.group(1)):
            hits.append(text.count("\n", 0, m.start()) + 1)
    return sorted(set(hits))


def lint_package(package_dir):
    findings = []
    for name in sorted(os.listdir(package_dir)):
        if not name.endswith(".sql"):
            continue
        with open(os.path.join(package_dir, name), encoding="utf-8", errors="replace") as fh:
            for line in lint_text(fh.read()):
                findings.append("%s:%d: %s" % (name, line, MESSAGE))
    return findings


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--package", default=DEFAULT_PACKAGE)
    a = ap.parse_args()
    findings = lint_package(a.package)
    for f in findings:
        print("FAIL " + f)
    if not findings:
        print("PASS rows package: no condition type %d" % UNSUPPORTED_TYPE)
    return 1 if findings else 0


if __name__ == "__main__":
    sys.exit(main())
