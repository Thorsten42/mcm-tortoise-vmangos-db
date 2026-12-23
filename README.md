# mcm-tortoise-vmangos-db

The complete converted world for the MCM core (`mcm-tortoise-vmangos-core`, a fork of vmangos/core) as plain SQL, the updates on top of it,
and the check tools that go with them. Installing only loads SQL; no conversion runs on your machine. It is a new project (not a fork);
licence and origin: `LICENSE`, `NOTICE`, `sql/base/world/LICENSE`.

## Used by the installer

This repository is consumed by the installer of the core (`tools/testlab_pipeline/`; see "Quick install" in the core README and its `AGENTS.md`). The installer loads `sql/base` and the updates, then runs the gates in `tools/db/`. Check this repository out next to the core (`<root>/core`, `<root>/db`); nothing here is run by hand. See also `REVIEW.md`.

## What is here

- `sql/base/world/` - the complete converted world, one file per table (vmangos base plus the Tortoise WoW content). `sql/base/*.sql` -
  the other three databases (vmangos base).
- `sql/database_updates/`, `sql/wip_updates/` - later fixes: ordinary dated SQL updates applied on top of the base.
- `sql/rows_package/` - the creature and instance scripts as database rows (conditions, generic scripts, hook-table rows, references, raid
  creature rows), already contained in `sql/base/world`; the installer applies only its files 53 and 54 for the rows selections
  without the raid modules.
- `sql/overlay/` - value and row overlays, already contained in `sql/base/world`. `sql/easter_egg/` - the mod-easter-egg-loot rows and their
  reverse (applied by a person).
- `sql/create_databases.sql`, `sql/setup_databases.*` - create the four databases, load `sql/base` and apply the updates;
  `sql/check_update.py` - checks the updates.
- `tools/db/`, `tests/` - the gates and checkers that the installer runs on the finished data (boot gate, area-trigger and AI-name
  gates, condition and package lint, safe-locations check, dead-row and boot-warning classes).
- `docs/` - the boot error and warning classes and the allow-lists that the boot gate uses.

## Setup of the base databases

Connection parameters are flags or environment variables; no credentials are stored here:

```sh
bash sql/setup_databases.sh --host 127.0.0.1 --port 3306 --user <user> --password <password> --prefix vmangos
```

Windows: `sql\setup_databases.bat --host 127.0.0.1 --port 3306 --user <user> --password <password> --prefix vmangos`
(or `powershell -File sql\setup_databases.ps1 ...`; add `-MySQL C:\path\to\mysql.exe` when neither `mariadb` nor `mysql` is on `PATH`).
The database user needs server-level `CREATE`/`DROP` and database `ALTER`/`INDEX`/`INSERT` privileges.

Databases created from prefix `P`: `P` (world), `P_characters`, `P_logon`, `P_logs`. When `P.migrations` already has rows the base is not
reloaded; only migrations whose 14-digit timestamp is not in the `migrations` table are applied and recorded.

## Adding a migration

1. Put one or more `*.sql` files in `sql/wip_updates/`.
2. Run `./create_update.sh --target world` (or `character` / `auth`); Windows: `create_update.ps1 -Target world`.
3. The result is `sql/database_updates/<target>/<YYYYMMDDHHMMSS>_<suffix>.sql` with the header `-- target:`, `-- migration:`,
   `-- generated:`, `-- files:`. `python sql/check_update.py sql/database_updates` checks all migrations (target matches the directory,
   statements are idempotent).

## Source and licence

The base is the official vmangos database snapshot `db-89a0aef` (GPL-2.0) with the Tortoise WoW world content (AGPL-3.0, see
`sql/base/world/LICENSE`) converted into the world database; game text belongs to its rights holders. The code (tools, tests, setup
scripts) is GPL-2.0-or-later (`LICENSE`). See `NOTICE`.
