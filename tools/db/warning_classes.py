#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-2.0-or-later
"""Classify the warning-level boot lines of DBErrors.log.

A class is a log line with its time stamp cut off and every number replaced by a placeholder. The allow-list
(tools/db/warning_allowlist.tsv: regex, class, reason) is built from such classes; boot_gate.py counts a warning
line as explained when a regex of the list matches it.

  warning_classes.py table --log DBErrors.log [--baseline Tortoise-errors.log --baseline-prefix 2026-09-28]
  warning_classes.py allow-regex "Creature (Entry: 5) has nonexistent pet_spell_list_id (7)"
"""
from __future__ import annotations

import argparse
import re
import sys
from collections import Counter
from pathlib import Path

STAMP = re.compile(r"^\d{4}-\d\d-\d\d \d\d:\d\d:\d\d ")
NUM = re.compile(r"\d+(?:\.\d+)?")
NUM_RE = r"-?\d+(?:\.\d+)?"
ERROR = re.compile(r"\bERROR\b|\bERROR:")


def strip_stamp(line: str) -> str:
    return STAMP.sub("", line.rstrip("\r\n"))


def class_of(line: str) -> str:
    """The line without time stamp, numbers as N."""
    return NUM.sub("N", strip_stamp(line))


def allow_regex(line: str) -> str:
    """A regex that matches every line of the same class (numbers vary, the text does not)."""
    parts = NUM.split(strip_stamp(line))
    out = []
    for i, part in enumerate(parts):
        if i < len(parts) - 1:
            part = part[:-1] if part.endswith("-") else part   # the sign belongs to the number pattern
            out.append(re.escape(part) + NUM_RE)
        else:
            out.append(re.escape(part))
    return "".join(out)


def warning_lines(path: Path, prefix: str = "") -> list[str]:
    """The non-ERROR lines of a DBErrors-style log (ERROR lines are the boot gate's error part)."""
    lines = []
    for raw in path.read_text(encoding="utf-8", errors="replace").splitlines():
        if not raw.strip() or (prefix and not raw.startswith(prefix)):
            continue
        if ERROR.search(raw):
            continue
        lines.append(raw)
    return lines


def count_classes(lines: list[str]) -> Counter:
    return Counter(class_of(ln) for ln in lines)


def cmd_table(a: argparse.Namespace) -> int:
    ours = count_classes(warning_lines(Path(a.log)))
    base = count_classes(warning_lines(Path(a.baseline), a.baseline_prefix)) if a.baseline else Counter()
    print("| lines | baseline | class |")
    print("|---:|---:|---|")
    for cls, n in ours.most_common():
        print(f"| {n} | {base.get(cls, 0) if a.baseline else '-'} | `{cls[:160]}` |")
    print(f"\n{sum(ours.values())} warning lines, {len(ours)} classes")
    return 0


def cmd_regex(a: argparse.Namespace) -> int:
    print(allow_regex(a.line))
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    t = sub.add_parser("table")
    t.add_argument("--log", required=True)
    t.add_argument("--baseline", default="")
    t.add_argument("--baseline-prefix", default="")
    t.set_defaults(fn=cmd_table)
    r = sub.add_parser("allow-regex")
    r.add_argument("line")
    r.set_defaults(fn=cmd_regex)
    a = ap.parse_args()
    return a.fn(a)


if __name__ == "__main__":
    sys.exit(main())
