#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
set -euo pipefail

# Build a timestamped, validated migration from the *.sql files in this wip_updates
# directory. Usage: ./create_update.sh [--target world|character|auth]
TARGET="world"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) TARGET="${2:-}"; shift 2 ;;
    -h|--help) echo "Usage: $0 [--target world|character|auth]"; exit 0 ;;
    *) echo "Error: unknown argument: $1" >&2; exit 2 ;;
  esac
done
case "$TARGET" in
  world)     SUFFIX="world" ;;
  character) SUFFIX="characters" ;;
  auth)      SUFFIX="logon" ;;
  *) echo "Error: target must be world, character or auth" >&2; exit 1 ;;
esac

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TIMESTAMP=$(date +"%Y%m%d%H%M%S")
GENERATED=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
OUTPUT_DIR="$SCRIPT_DIR/../database_updates/$TARGET"
OUTPUT="$OUTPUT_DIR/${TIMESTAMP}_${SUFFIX}.sql"
mkdir -p "$OUTPUT_DIR"

shopt -s nullglob
files=()
for f in "$SCRIPT_DIR"/*.sql; do
  base="$(basename "$f")"
  # never feed generated migrations back into a new migration
  [[ "$base" =~ ^[0-9]{14}_(world|characters|logon)\.sql$ ]] && continue
  files+=("$f")
done
if [[ ${#files[@]} -eq 0 ]]; then
  echo "Error: no wip *.sql files in $SCRIPT_DIR" >&2
  exit 1
fi

file_list=""
for f in "${files[@]}"; do
  base="$(basename "$f")"
  file_list="${file_list:+${file_list}, }${base}"
done

{
  echo "-- target: $TARGET"
  echo "-- migration: ${TIMESTAMP}_${SUFFIX}"
  echo "-- generated: $GENERATED"
  echo "-- files: $file_list"
  for f in "${files[@]}"; do
    base="$(basename "$f")"
    echo "-- =============================================="
    echo "-- FILE: $base"
    echo "-- =============================================="
    cat "$f"
    echo
  done
} > "$OUTPUT"

PYTHON=""
if command -v python3 >/dev/null 2>&1; then PYTHON="python3"
elif command -v python >/dev/null 2>&1; then PYTHON="python"
fi
if [[ -n "$PYTHON" ]]; then
  if ! "$PYTHON" "$SCRIPT_DIR/../check_update.py" "$OUTPUT"; then
    rm -f "$OUTPUT"
    echo "Error: generated migration failed check_update.py" >&2
    exit 1
  fi
else
  echo "Warning: python not found; check_update.py was not run on $OUTPUT" >&2
fi
echo "Created $OUTPUT"
