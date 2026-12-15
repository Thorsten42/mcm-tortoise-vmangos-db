# mcm-tortoise-vmangos-db

Local private database repository for the vmangos base in the Tortoise WoW layout.
No remote is configured.

## Layout

- `sql/create_databases.sql` - creates and structures `vmangos_world`,
  `vmangos_characters`, `vmangos_logon`, `vmangos_logs`.
- `sql/base/vmangos_world_*.sql` - one file per world table (175 files), split
  from the official vmangos database snapshot `db-89a0aef` (2026-12-15, max
  migration `20261214185037`), in the Tortoise `tw_world_*.sql` style.
- `sql/base/vmangos_characters.sql`, `vmangos_logon.sql`, `vmangos_logs.sql` -
  the official characters, logon and logs base dumps.
- `sql/setup_databases.sh` / `sql/setup_databases.bat` - create the databases
  from `create_databases.sql`, load the committed base files, then apply
  `sql/database_updates/{world,character,auth}/*.sql` in filename order.
- `sql/database_updates/{world,character,auth}/` - ordered migrations after the
  base snapshot (no upstream migration newer than `20261214185037` exists at
  scaffold time; the directories are ready).
- `sql/wip_updates/create_update.sh` - build a timestamped migration from the
  wip SQL files; defaults to `world`, accepts `world|character|auth`.

## Setup

Set `MYSQL_HOST`, `MYSQL_PORT`, `MYSQL_USER`, `MYSQL_PASSWORD` (or `MYSQL_PWD`)
as needed, then run:

```sh
bash sql/setup_databases.sh
```

On Windows use `sql\setup_databases.bat`.

The resulting world database has the same table list, row counts and
`migrations` table as the official vmangos snapshot `db-89a0aef` portion of
`p5clean_base`; the six module tables and the Tortoise/TW data layer are applied
on top later as separate steps, not in this base repository.
