# SPDX-License-Identifier: GPL-2.0-or-later
"""The tools take tool locations from the environment; the unit tests never run them, so placeholders suffice."""
import os

os.environ.setdefault("MCM_MYSQL", "mysql")
os.environ.setdefault("MCM_MYSQLDUMP", "mysqldump")
os.environ.setdefault("MCM_CORE_DIR", os.path.join(os.path.dirname(os.path.abspath(__file__)), "no-core-checkout"))
