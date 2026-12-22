# tools/db - gates and checkers

Run by the core installer on the finished world, and usable by hand. All of them read a database through the mysql/mariadb client;
passwords come from the environment (`MYSQL_PWD`), never from the command line.

- `boot_gate.py` - boots the staged server and checks the result against `boot_allowlist.tsv` / `warning_allowlist.tsv`; `warning_classes.py` classifies boot warnings.
- `areatrigger_scripts_bound.py`, `ai_name_blank.py`, `bg_safe_locs.py` - world gates (area-trigger script names, AI name rows, battleground safe locations).
- `condition_orphans.py`, `generic_script_refs.py`, `check_refs.py`, `dead_rows.py`, `package_lint.py` - reference and orphan checks of the rows package.
- `script_numbering.py`, `script_numbering_gate.py` - the script id ranges.
- `mcm_env.py` - shared environment helpers.

Tests: `python -m pytest tests -q`.
