# AGENTS.md - database repository

For AI coding agents.

## What this repository is

The content half of the MCM test environment: the database for the MCM core
(a VMaNGOS fork). It holds the rows package (`sql/rows_package`: creature and instance
scripts as database rows), the base schema and updates (`sql/`), published world dumps
(`dumps/`) and the conversion and check tools (`tools/db`, checked by `tests/`).

## Installing

Do not install from here. Installation is driven by the core repository's installer; follow
`AGENTS.md` in the core checkout (`tools/testlab_pipeline/`). This repository only has to be
checked out and given to the installer as `db_repo.dir`.

## Rules

- Do not edit files under `sql/rows_package` by hand: they are generated; change the
  generator or the source data and regenerate.
- Before proposing a change run `python -m pytest tests -q` from the repository root, and
  `python tools/db/package_lint.py` if your checkout contains it.
- Tools that touch a database take the password from the environment (`MYSQL_PWD` or the
  tool's documented variable), never from the command line; never print or commit secrets.
- Use only database names with a prefix that belongs to you; never run a tool against a
  database someone else uses.
- No `git push` unless the human asks for it.
