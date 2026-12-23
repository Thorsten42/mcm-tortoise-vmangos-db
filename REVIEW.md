# Review guide - MCM Tortoise rows database

## What this is
The data half of a VMaNGOS-based server project (MCM): the complete converted world as plain SQL (`sql/base/world`, one file per table), the base of the other databases, the updates on top and the gates that check the result. The world is the vmangos world with the Tortoise WoW content converted into it; creature and instance scripts are database rows loaded by the core's `mod-tortoise-db-scripts`.

## Install a clean server
Everything is driven from the core repository: read its `AGENTS.md` and `REVIEW.md` and run `make_config.py`, then `Install-Testlab.ps1` (Windows) or `setup-testlab.sh` (Linux). Check this repository out next to the core checkout. Default route (`world.source = repo`): `setup_databases` loads these SQL files and the installer runs the gates. No conversion runs on the installing machine.

## What to look at
- `sql/base/world/` - the finished world.
- `sql/rows_package/` - the rows layer, already contained in the world (numbered files, `MD5SUMS` checked by the apply tools).
- `sql/overlay/` - ordered corrections, already contained in the world; `sql/easter_egg/` - an extra applied by hand.
- `tools/db/` - the gates the installer runs (boot gate, allow-lists, AI-name, area-trigger and battleground checks, dead rows) and `package_lint.py`; `tests/` covers exactly these.
- `docs/boot-*-classes.md` - why each allow-listed boot message is accepted.

## Deliberately not included
The raw Tortoise source data, the conversion scripts that produced the world, dev-time audits and measurement lists. The history here is filtered to the files above.

## Feedback
Open a GitHub issue: one finding per issue, with the file and row id, and what you expected.
