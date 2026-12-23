# AGENTS.md - database repository

For AI coding agents.

## What this repository is

The data half of the MCM test environment. It holds the complete converted world and the base of the other databases as plain SQL
(`sql/base`), the updates on top (`sql/database_updates`), the setup scripts (`sql/`), the rows package and overlays that are already part of
the world (`sql/rows_package`, `sql/overlay`) and the checkers (`tools/db`, tested by `tests/`).

## Installing

Do not install from here. Installation is driven by the core repository's installer; follow `AGENTS.md` in the core checkout
(`tools/testlab_pipeline/`). This repository is checked out and given to the installer as `db_repo.dir`.

## Rules

- Do not edit files under `sql/rows_package` by hand: they are generated and checked by `MD5SUMS.txt`.
- Before proposing a change run `python -m pytest tests -q` from the repository root, and `python tools/db/package_lint.py`.
- Tools that touch a database take the password from the environment (`MYSQL_PWD` or the tool's documented variable), never from the
  command line; never print or commit secrets.
- Use only database names with a prefix that belongs to you; never run a tool against a database someone else uses.
- No `git push` unless the human asks for it.
