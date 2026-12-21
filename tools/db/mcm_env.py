# SPDX-License-Identifier: GPL-2.0-or-later
"""Locations of external programs and checkouts, taken from the environment (no built-in paths).

  MCM_MYSQL        path of the mysql client binary
  MCM_MYSQLDUMP    path of the mysqldump binary (default: next to MCM_MYSQL)
  MCM_CORE_DIR     root of the core checkout (holds src/scripts and modules/)
  MCM_SPEC_DIR     directory with the C7 spec files (convert_c7.py)
  MCM_SAFE_DB_PREFIXES  comma list of prefixes that mark a database as disposable (default mcm_)
"""
import os
import sys


def need(name: str, what: str) -> str:
    value = os.environ.get(name)
    if not value:
        sys.exit("error: environment variable %s is not set (%s)" % (name, what))
    return value


def mysql() -> str:
    return need("MCM_MYSQL", "path of the mysql client binary")


def core_dir() -> str:
    return need("MCM_CORE_DIR", "root of the core checkout")


def core_module_tools() -> str:
    return os.path.join(core_dir(), "modules", "mod-tortoise-db-scripts", "tools")


def core_module_import() -> str:
    return os.path.join(core_dir(), "modules", "mod-tortoise-db-scripts", "sql", "import") + "/"


def safe_db_prefixes() -> list:
    raw = os.environ.get("MCM_SAFE_DB_PREFIXES", "mcm_")
    return [p.strip() for p in raw.split(",") if p.strip()]
