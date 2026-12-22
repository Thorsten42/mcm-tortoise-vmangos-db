# mcm-tortoise-vmangos-db

New data for vmangos: the rows package and the overlays that the MCM core (`mcm-tortoise-vmangos-core`, a fork of vmangos/core) loads, the
check tools that go with them, and the pointers to the vmangos base database and to the converted world. The repository holds no raw
Tortoise data and no conversion tools. It is a new project (not a fork); licence and origin: `LICENSE`, `NOTICE`.

## Used by the installer

This repository is consumed by the installer of the core (`tools/testlab_pipeline/`; see "Quick install" in the core README and its `AGENTS.md`). The installer downloads and checks the vmangos base (`sql/base.source`) and the converted world dump (`sql/world-converted.source`), applies the rows package and the overlays, and runs the gates in `tools/db/`. Check this repository out next to the core (`<root>/core`, `<root>/db`); nothing here is run by hand except `tools/db/package_lint.py` before proposing a change. See also `REVIEW.md`.

## What is here

- `sql/rows_package/` - the rows package of the core's rows engine `mod-tortoise-db-scripts`: conditions, generic scripts, hook-table
  rows, references and the raid creature rows (Naxxramas, Molten Core, AQ20, AQ40), with `MD5SUMS.txt`, `EXPECTED.txt` and
  `91_content_version.sql` (see its README).
- `sql/overlay/` - value and row overlays applied after the package. `sql/easter_egg/` - the mod-easter-egg-loot rows and their reverse
  (applied by a person).
- `sql/create_databases.sql`, `sql/setup_databases.*` - create the four databases and load the vmangos base; `sql/database_updates/`,
  `sql/wip_updates/`, `sql/check_update.py` - dated migrations and their checker.
- `sql/base.source`, `sql/base.manifest.tsv` - the vmangos base database (snapshot `db-89a0aef`) is not stored here; the setup
  script downloads the archive named in `base.source` and checks the SHA-256 of the archive and of every file.
- `tools/db/`, `tests/` - the gates and checkers that the installer runs on the finished data (boot gate, area-trigger and AI-name
  gates, condition and package lint, safe-locations check, dead-row and boot-warning classes).
- `docs/` - the boot error and warning classes and the allow-lists that the boot gate uses.

## The converted world

The complete converted world (the vmangos world database with the Tortoise-derived rows applied) is published as a release asset of this
repository, `world-converted.sql.gz`, with `world-converted.sha256` and `world-converted.manifest.json`. The core installer
(`database.world.source = dump`, the default) downloads it, checks the SHA-256 and imports it. `database.world.source = stock` installs the
plain vmangos world and applies the rows package.

## Setup of the base databases

Connection parameters are flags or environment variables; no credentials are stored here:

```sh
bash sql/setup_databases.sh --host 127.0.0.1 --port 3306 --user <user> --password <password> --prefix vmangos
```

Windows: `sql\setup_databases.bat --host 127.0.0.1 --port 3306 --user <user> --password <password> --prefix vmangos`
(or `powershell -File sql\setup_databases.ps1 ...`; add `-MySQL C:\path\to\mysql.exe` when neither `mariadb` nor `mysql` is on `PATH`).
The database user needs server-level `CREATE`/`DROP` and database `ALTER`/`INDEX`/`INSERT` privileges.

The base is looked up in `sql/base/`; when it is missing the script downloads the archive from `sql/base.source`. For a machine without
network access put the archive on disk and pass it with `MCM_BASE_ARCHIVE=<file>` (the SHA-256 is still checked).

Databases created from prefix `P`: `P` (world), `P_characters`, `P_logon`, `P_logs`. When `P.migrations` already has rows the base is not
reloaded; only migrations whose 14-digit timestamp is not in the `migrations` table are applied and recorded.

## Adding a migration

1. Put one or more `*.sql` files in `sql/wip_updates/`.
2. Run `./create_update.sh --target world` (or `character` / `auth`); Windows: `create_update.ps1 -Target world`.
3. The result is `sql/database_updates/<target>/<YYYYMMDDHHMMSS>_<suffix>.sql` with the header `-- target:`, `-- migration:`,
   `-- generated:`, `-- files:`. `python sql/check_update.py sql/database_updates` checks all migrations (target matches the directory,
   statements are idempotent).

## Source and licence

The base database is the official vmangos database snapshot `db-89a0aef` (GPL-2.0). The rows in `sql/rows_package/`, `sql/overlay/` and
`sql/easter_egg/` are derived from Tortoise WoW world data, converted and renumbered for vmangos; game text belongs to its rights holders.
The code (tools, tests, setup scripts) is GPL-2.0-or-later (`LICENSE`). See `NOTICE`.
