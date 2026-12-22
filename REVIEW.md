# Review guide - MCM Tortoise rows database

## What this is
The data half of a VMaNGOS-based server project (MCM): creature and instance scripts stored as database rows instead of C++, loaded by the core's `mod-tortoise-db-scripts`. This repository holds only the finished data and the gates that check it. The vmangos base database is not stored here; it is a pinned, checksummed download.

## Install a clean server
Everything is driven from the core repository: read its `AGENTS.md` and `REVIEW.md` and run `make_config.py`, then `Install-Testlab.ps1` (Windows) or `setup-testlab.sh` (Linux). Check this repository out next to the core checkout. Default route: the installer downloads the converted world dump (release asset) and verifies its SHA-256, then applies `sql/rows_package`, `sql/overlay` and `sql/easter_egg` and runs the gates. Alternative: `world.source = stock` builds from the vmangos base plus the rows package.

## What to look at
- `sql/rows_package/` - the rows layer (numbered files, `MD5SUMS` checked by the apply tools).
- `sql/overlay/`, `sql/easter_egg/` - ordered corrections and extras on top of it.
- `tools/db/` - the gates the installer runs (boot gate, allow-lists, AI-name, area-trigger and battleground checks, dead rows) and `package_lint.py`; `tests/` covers exactly these.
- `docs/boot-*-classes.md` - why each allow-listed boot message is accepted.

## Deliberately not included
Raw source-game data, the conversion scripts that produced the rows, dev-time audits and measurement lists. The history here is filtered to the files above.

## Feedback
Open a GitHub issue: one finding per issue, with the file and row id, and what you expected.
