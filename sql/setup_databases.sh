#!/usr/bin/env bash
set -euo pipefail

# mcm-tortoise-db: create the four vmangos databases from the committed base and apply
# database_updates/{world,character,auth} in order.
# Connection overrides: MYSQL_HOST, MYSQL_PORT, MYSQL_USER, MYSQL_PASSWORD (or MYSQL_PWD).
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CREATE_SQL="$SCRIPT_DIR/create_databases.sql"
BASE_DIR="$SCRIPT_DIR/base"
UPDATES_DIR="$SCRIPT_DIR/database_updates"

if [[ -z "${MYSQL_BIN:-}" ]]; then
  MYSQL_BIN=""
  if command -v mariadb >/dev/null 2>&1; then
    MYSQL_BIN="mariadb"
  elif command -v mysql >/dev/null 2>&1; then
    MYSQL_BIN="mysql"
  else
    echo "Error: neither mariadb nor mysql client was found in PATH (set MYSQL_BIN)."
    exit 1
  fi
fi

MYSQL_ARGS=()
[[ -n "${MYSQL_HOST:-}" ]] && MYSQL_ARGS+=("-h$MYSQL_HOST")
[[ -n "${MYSQL_PORT:-}" ]] && MYSQL_ARGS+=("-P$MYSQL_PORT")
[[ -n "${MYSQL_USER:-}" ]] && MYSQL_ARGS+=("-u$MYSQL_USER")
if [[ -n "${MYSQL_PASSWORD:-}" ]]; then
  export MYSQL_PWD="$MYSQL_PASSWORD"
fi

run_mysql_file() {
  local db="$1" file="$2"
  echo "Importing $(basename "$file")${db:+ into $db}..."
  if [[ -n "$db" ]]; then
    "$MYSQL_BIN" "${MYSQL_ARGS[@]}" "$db" < "$file"
  else
    "$MYSQL_BIN" "${MYSQL_ARGS[@]}" < "$file"
  fi
}

if [[ ! -f "$CREATE_SQL" ]]; then
  echo "Error: missing $CREATE_SQL"
  exit 1
fi

echo "Using database client: $MYSQL_BIN"
run_mysql_file "" "$CREATE_SQL"

if [[ ! -d "$BASE_DIR" ]]; then
  echo "Error: missing base directory $BASE_DIR"
  exit 1
fi

shopt -s nullglob
world_files=("$BASE_DIR"/vmangos_world_*.sql)
if [[ ${#world_files[@]} -eq 0 ]]; then
  echo "Error: no vmangos_world_*.sql files in $BASE_DIR"
  exit 1
fi
for sql_file in "${world_files[@]}"; do
  run_mysql_file "vmangos_world" "$sql_file"
done
for pair in "vmangos_characters:vmangos_characters.sql" "vmangos_logon:vmangos_logon.sql" "vmangos_logs:vmangos_logs.sql"; do
  db="${pair%%:*}"
  file="$BASE_DIR/${pair#*:}"
  if [[ -f "$file" ]]; then
    run_mysql_file "$db" "$file"
  else
    echo "Error: missing base file $file"
    exit 1
  fi
done

if [[ ! -d "$UPDATES_DIR" ]]; then
  echo "Error: missing database_updates directory."
  exit 1
fi

applied=0
for pair in "world:vmangos_world" "character:vmangos_characters" "auth:vmangos_logon"; do
  sub="${pair%%:*}"
  db="${pair#*:}"
  dir="$UPDATES_DIR/$sub"
  [[ -d "$dir" ]] || continue
  update_files=("$dir"/*.sql)
  for sql_file in "${update_files[@]}"; do
    run_mysql_file "$db" "$sql_file"
    applied=$((applied + 1))
  done
done

echo "All SQL files imported successfully ($applied update files)."
