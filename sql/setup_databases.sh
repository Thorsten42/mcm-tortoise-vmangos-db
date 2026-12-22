#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
set -euo pipefail

# mcm-tortoise-vmangos-db: create/load the vmangos base, then apply missing
# database_updates/{world,character,auth} migrations in order.
#
# Usage:
#   setup_databases.sh [--host H] [--port P] [--user U] [--password PW]
#                      [--prefix PREFIX] [--mysql PATH]
# Defaults: prefix=vmangos; connection defaults come from the mysql client
# (or MYSQL_HOST/MYSQL_PORT/MYSQL_USER/MYSQL_PASSWORD env). Password is passed
# only through MYSQL_PWD, never argv.
#
# Databases: <prefix> (world), <prefix>_characters, <prefix>_logon, <prefix>_logs.
# Re-run: if <prefix>.migrations already has rows, the base is not reloaded;
# only migrations whose timestamp is not in the target DB's migrations table
# are applied and then recorded.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CREATE_SQL="$SCRIPT_DIR/create_databases.sql"
BASE_DIR="$SCRIPT_DIR/base"
UPDATES_DIR="$SCRIPT_DIR/database_updates"

HOST="${MYSQL_HOST:-}"
PORT="${MYSQL_PORT:-}"
USER="${MYSQL_USER:-}"
PASSWORD="${MYSQL_PASSWORD:-}"
PREFIX="${DB_PREFIX:-vmangos}"
MYSQL_BIN="${MYSQL_BIN:-}"

usage() {
  sed -n '4,15p' "$0" | sed 's/^# \{0,1\}//'
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --host) HOST="${2:-}"; shift 2 ;;
    --port) PORT="${2:-}"; shift 2 ;;
    --user) USER="${2:-}"; shift 2 ;;
    --password) PASSWORD="${2:-}"; shift 2 ;;
    --prefix) PREFIX="${2:-}"; shift 2 ;;
    --mysql) MYSQL_BIN="${2:-}"; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Error: unknown argument: $1" >&2; usage >&2; exit 2 ;;
  esac
done

if [[ ! "$PREFIX" =~ ^[A-Za-z0-9_]+$ ]]; then
  echo "Error: --prefix must match [A-Za-z0-9_]+ (got '$PREFIX')" >&2
  exit 2
fi
WORLD_DB="$PREFIX"
CHAR_DB="${PREFIX}_characters"
LOGON_DB="${PREFIX}_logon"
LOGS_DB="${PREFIX}_logs"

if [[ -z "$MYSQL_BIN" ]]; then
  if command -v mariadb >/dev/null 2>&1; then
    MYSQL_BIN="mariadb"
  elif command -v mysql >/dev/null 2>&1; then
    MYSQL_BIN="mysql"
  else
    echo "Error: neither mariadb nor mysql client was found in PATH (set --mysql or MYSQL_BIN)." >&2
    exit 1
  fi
fi

MYSQL_ARGS=()
[[ -n "$HOST" ]] && MYSQL_ARGS+=("-h$HOST")
[[ -n "$PORT" ]] && MYSQL_ARGS+=("-P$PORT")
[[ -n "$USER" ]] && MYSQL_ARGS+=("-u$USER")
if [[ -n "$PASSWORD" ]]; then
  export MYSQL_PWD="$PASSWORD"
fi

run_mysql_file() {
  local db="$1" file="$2" label="$3"
  echo "Importing ${label:-$(basename "$file")}${db:+ into $db}..."
  local err rc=0
  if [[ -n "$db" ]]; then
    err=$("$MYSQL_BIN" "${MYSQL_ARGS[@]}" "$db" < "$file" 2>&1) || rc=$?
  else
    err=$("$MYSQL_BIN" "${MYSQL_ARGS[@]}" < "$file" 2>&1) || rc=$?
  fi
  if [[ $rc -ne 0 ]]; then
    echo "Error: failed to apply $label (${file}) to database ${db:-$WORLD_DB} (exit $rc)." >&2
    [[ -n "$err" ]] && printf '%s\n' "$err" >&2
    exit 1
  fi
}

mysql_scalar() {
  "$MYSQL_BIN" "${MYSQL_ARGS[@]}" -N -B -e "$1" 2>/dev/null | tr -d '\r\n' || true
}

base_loaded() {
  local n
  n=$(mysql_scalar "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='${WORLD_DB}' AND table_name='migrations'")
  [[ "$n" == "1" ]] || return 1
  n=$(mysql_scalar "SELECT COUNT(*) FROM \`${WORLD_DB}\`.migrations")
  [[ "$n" =~ ^[0-9]+$ && "$n" -gt 0 ]]
}

migration_applied() {
  local db="$1" ts="$2" n
  n=$(mysql_scalar "SELECT COUNT(*) FROM \`${db}\`.migrations WHERE id='${ts}'")
  [[ "$n" =~ ^[0-9]+$ && "$n" -gt 0 ]]
}

record_migration() {
  local db="$1" ts="$2" rc=0 err
  err=$("$MYSQL_BIN" "${MYSQL_ARGS[@]}" "$db" -e "INSERT IGNORE INTO migrations (id) VALUES ('${ts}')" 2>&1) || rc=$?
  if [[ $rc -ne 0 ]]; then
    echo "Error: applied migration ${ts} to ${db} but failed to record it in migrations: $err" >&2
    exit 1
  fi
}

apply_updates() {
  local sub="$1" db="$2" dir="$UPDATES_DIR/$1" file base ts err rc
  [[ -d "$dir" ]] || return 0
  shopt -s nullglob
  for file in "$dir"/*.sql; do
    base="$(basename "$file")"
    ts="${base%%_*}"
    if [[ ! "$ts" =~ ^[0-9]{14}$ ]]; then
      echo "Error: migration $file lacks a YYYYMMDDHHMMSS_ prefix; not applied." >&2
      exit 1
    fi
    if migration_applied "$db" "$ts"; then
      echo "Skipping $sub/$base (migration $ts already applied in $db)."
      continue
    fi
    echo "Applying $sub/$base to $db..."
    run_mysql_file "$db" "$file" "database_updates/$sub/$base"
    record_migration "$db" "$ts"
  done
}

if [[ ! -f "$CREATE_SQL" ]]; then
  echo "Error: missing $CREATE_SQL" >&2
  exit 1
fi
ensure_base() {
  # The base is not stored in the repository: download the archive named in base.source (or take MCM_BASE_ARCHIVE) and verify it.
  if compgen -G "$BASE_DIR/vmangos_world_*.sql" >/dev/null; then return 0; fi
  local src="$SCRIPT_DIR/base.source" manifest="$SCRIPT_DIR/base.manifest.tsv" url want archive="${MCM_BASE_ARCHIVE:-}" got tmp=""
  [[ -f "$src" && -f "$manifest" ]] || { echo "Error: missing base directory $BASE_DIR and no base.source / base.manifest.tsv" >&2; exit 1; }
  url="$(sed -n 's/^archive_url=//p' "$src")"; want="$(sed -n 's/^archive_sha256=//p' "$src")"
  if [[ -z "$archive" ]]; then
    tmp="$(mktemp)"; archive="$tmp"
    echo "Downloading the vmangos base: $url"
    curl -fL --retry 3 -o "$archive" "$url" || { echo "Error: download failed: $url (set MCM_BASE_ARCHIVE=<file> for an offline machine)" >&2; rm -f "$tmp"; exit 1; }
  fi
  got="$( (sha256sum "$archive" 2>/dev/null || shasum -a 256 "$archive") | cut -d' ' -f1 )"
  if [[ "${got,,}" != "${want,,}" ]]; then echo "Error: SHA-256 of the base archive is $got, expected $want" >&2; [[ -n "$tmp" ]] && rm -f "$tmp"; exit 1; fi
  tar -xzf "$archive" -C "$SCRIPT_DIR" || { echo "Error: cannot extract $archive" >&2; exit 1; }
  [[ -n "$tmp" ]] && rm -f "$tmp"
  local name size hash bad=0
  while IFS=$'\t' read -r name size hash; do
    [[ "$name" == "file" ]] && continue
    got="$( (sha256sum "$SCRIPT_DIR/${name#sql/}" 2>/dev/null || shasum -a 256 "$SCRIPT_DIR/${name#sql/}") | cut -d' ' -f1 )"
    [[ "${got,,}" == "${hash,,}" ]] || { echo "Error: base file differs from the manifest: $name" >&2; bad=1; }
  done < "$manifest"
  [[ $bad -eq 0 ]] || exit 1
}
ensure_base

echo "Using database client: $MYSQL_BIN"
shopt -s nullglob

if base_loaded; then
  echo "Base already present in ${WORLD_DB} (migrations table non-empty); skipping create/base load."
else
  tmp_sql="$(mktemp "${TMPDIR:-/tmp}/mcm_create.XXXXXX.sql")"
  trap 'rm -f "$tmp_sql"' EXIT
  sed -e "s/\`vmangos_characters\`/\`${CHAR_DB}\`/g" \
      -e "s/\`vmangos_logon\`/\`${LOGON_DB}\`/g" \
      -e "s/\`vmangos_logs\`/\`${LOGS_DB}\`/g" \
      -e "s/\`vmangos\`/\`${WORLD_DB}\`/g" \
      "$CREATE_SQL" > "$tmp_sql"
  run_mysql_file "" "$tmp_sql" "create_databases.sql (prefix ${PREFIX})"

  world_files=("$BASE_DIR"/vmangos_world_*.sql)
  if [[ ${#world_files[@]} -eq 0 ]]; then
    echo "Error: no vmangos_world_*.sql base files in $BASE_DIR" >&2
    exit 1
  fi
  for sql_file in "${world_files[@]}"; do
    run_mysql_file "$WORLD_DB" "$sql_file" "base/$(basename "$sql_file")"
  done
  for pair in "${CHAR_DB}:vmangos_characters.sql" "${LOGON_DB}:vmangos_logon.sql" "${LOGS_DB}:vmangos_logs.sql"; do
    db="${pair%%:*}"
    file="$BASE_DIR/${pair#*:}"
    if [[ ! -f "$file" ]]; then
      echo "Error: missing base file $file" >&2
      exit 1
    fi
    run_mysql_file "$db" "$file" "base/$(basename "$file")"
  done
  rm -f "$tmp_sql"
  trap - EXIT
fi

if [[ ! -d "$UPDATES_DIR" ]]; then
  echo "Error: missing database_updates directory $UPDATES_DIR" >&2
  exit 1
fi

apply_updates world "$WORLD_DB"
apply_updates character "$CHAR_DB"
apply_updates auth "$LOGON_DB"

echo "All databases ready (${WORLD_DB}, ${CHAR_DB}, ${LOGON_DB}, ${LOGS_DB})."
