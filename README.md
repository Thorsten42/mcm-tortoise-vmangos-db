# mcm-tortoise-vmangos-db

A standalone database project for vmangos in the Tortoise WoW layout: the vmangos base, the Tortoise-derived rows
and the tools that convert and check them. It is a new project (not a fork) and the data companion of
`mcm-tortoise-vmangos-core`, which is a fork of vmangos. Licence and origin: see `LICENSE`, `NOTICE` and the last section.

## Layout

- `sql/create_databases.sql` - creates and structures the default databases
  (`vmangos` world, `vmangos_characters`, `vmangos_logon`, `vmangos_logs`).
- `sql/base/vmangos_world_*.sql` - one file per world table (175 files), split
  from the official vmangos database snapshot `db-89a0aef` (2026-12-15, max
  migration `20261214185037`), in the Tortoise `tw_world_*.sql` style.
- `sql/base/vmangos_characters.sql`, `vmangos_logon.sql`, `vmangos_logs.sql` -
  the official characters, logon and logs base dumps.
- `sql/setup_databases.sh` (Linux) and `sql/setup_databases.ps1` / `.bat`
  (Windows) - create the databases, load the base, then apply missing
  `sql/database_updates/{world,character,auth}/*.sql` migrations in order.
- `sql/database_updates/{world,character,auth}/` - ordered migrations after the
  base snapshot (no upstream migration newer than `20261214185037` exists at
  scaffold time; the directories are ready).
- `sql/wip_updates/` - drop new `*.sql` files here, then run
  `create_update.sh` (Linux) or `create_update.ps1` / `.bat` (Windows) to build
  a timestamped migration.
- `sql/check_update.py` - migration checker (naming, header, target, idempotency).
- `sql/tortoise_source/client_dbc_tables.sql` - schema of the 93 client-DBC tables the Tortoise
  repository has no base file for; `tools/db/build_repo_world.py` adds them when it builds
  `tw_world_src` from a Tortoise repository checkout.
- `sql/rows_package/` - the rows package of the core's rows engine mod-tortoise-db-scripts: conditions, generic scripts,
  hook-table rows, references and the raid creature rows (Naxxramas, Molten Core, AQ20/AQ40), with MD5SUMS, EXPECTED and
  `91_content_version.sql` (see its README). `sql/easter_egg/` - the mod-easter-egg-loot rows and their reverse (hand tools).
- `dumps/tw_world_src/` - mysqldump of `tw_world_src`, the source of the conversion pipeline
  (34.9 MB gz), with SHA-256, per-table row counts and a README. Tortoise-derived data (see `NOTICE`).

## Setup

Connection parameters are accepted as flags or environment variables; no
credentials are stored in this repository:

```sh
bash sql/setup_databases.sh --host 127.0.0.1 --port 3306 --user <user> \
  --password <password> --prefix vmangos
```

Windows:

```bat
sql\setup_databases.bat --host 127.0.0.1 --port 3306 --user <user> --password <password> --prefix vmangos
```

or `powershell -File sql\setup_databases.ps1 -DbHost ... -Port ... -User ... -Password ... -Prefix vmangos`.
Add `-MySQL C:\path\to\mysql.exe` when neither `mariadb` nor `mysql` is on `PATH`. The database user must have server-level `CREATE`/`DROP` and database `ALTER`/`INDEX`/`INSERT` privileges (an account restricted to per-prefix grants is not enough; use an administrative account for the first load). The row-layer tables (`modules/mod-tortoise-db-scripts/sql/module_tables.sql` of the core) and the Turtle-minus-upstream rows (`sql/rows_package/` here, applied by the core's `modules/mod-tortoise-db-scripts/sql/import/apply.py --package-dir sql/rows_package`) go on top of this base.

Databases created from prefix `P`: `P` (world), `P_characters`, `P_logon`,
`P_logs`. The world base files (`vmangos_world_*.sql`) load into `P`.

### Idempotency and migrations

- First run on an empty server: applies `create_databases.sql`, loads the base
  (175 world table files + characters/logon/logs), then applies migrations.
- Re-run: when `P.migrations` already has rows, the base is not reloaded; only
  migration files whose 14-digit timestamp is not in the target DB's `migrations`
  table are applied and recorded there (`INSERT IGNORE INTO migrations (id)`).
- A failing SQL file stops the script with its path and target database named.

## Adding a migration (wip_updates)

1. Put one or more `*.sql` files in `sql/wip_updates/` (generated migrations are
   ignored as input).
2. Run `./create_update.sh --target world` (or `character` / `auth`); Windows:
   `create_update.ps1 -Target world` or `create_update.bat -Target world`.
3. The generated file is `sql/database_updates/<target>/<YYYYMMDDHHMMSS>_<suffix>.sql`
   with suffix `world`, `characters` or `logon`. Its required header is:

   ```sql
   -- target: world|character|auth
   -- migration: YYYYMMDDHHMMSS_suffix
   -- generated: YYYY-MM-DDTHH:MM:SSZ
   -- files: file1.sql, file2.sql
   ```

4. The generator calls `python sql/check_update.py <file>` and removes the file
   on failure. Run `python sql/check_update.py sql/database_updates` to check
   all migrations. The checker requires the filename/header target to match the
   directory and rejects non-idempotent statements: bare `INSERT INTO` (use
   `INSERT IGNORE`, `REPLACE`, or `ON DUPLICATE KEY UPDATE`), `CREATE TABLE`
   without `IF NOT EXISTS`, `DROP TABLE` without `IF EXISTS`, `CREATE INDEX`
   without `IF NOT EXISTS`, `ALTER TABLE ADD/DROP COLUMN` without
   `IF [NOT] EXISTS`, database create/drop without guards, and `RENAME TABLE`.

The resulting world database matches the official vmangos snapshot tables, row
counts and `migrations` table; the module tables and special layers are applied
on top as separate steps.

## Source and license note

The Turtle-derived content here (`dumps/tw_world_src/`, `sql/rows_package/`, `sql/easter_egg/`, `sql/tortoise_source/`, the overlays that carry Turtle rows) is Tortoise WoW content, copied from the Tortoise WoW world data, renumbered and diffed against vmangos for this core. The same Source note applies as for the modules of the core (`modules/ORIGINS.md`, `NOTICE`): the rights to publish it are those of the Tortoise WoW project and are not stated in this repository. The vmangos base is upstream content (GPL-2.0).

## Origin, naming and licence

- **Name:** `mcm-tortoise-vmangos-db` is a new standalone project. It is not a fork of the vmangos database; it
  contains a split copy of the official vmangos base and adds the Tortoise-derived rows and the tools around them.
- **Companion:** `mcm-tortoise-vmangos-core` is the fork of vmangos/core that loads these rows (its module
  `mod-tortoise-db-scripts`).
- **Licence:** GPL-2.0-or-later for the code (`LICENSE`); see `NOTICE` for the origin of each data directory.
  Credentials are never stored here; pass them with flags or environment variables.
