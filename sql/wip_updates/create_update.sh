#!/usr/bin/env bash
set -euo pipefail

# Create a timestamped migration from the *.sql files in this wip_updates directory.
# Usage: ./create_update.sh [world|character|auth]   (default: world)
TARGET="${1:-world}"
case "$TARGET" in
  world)     SUFFIX="world" ;;
  character) SUFFIX="characters" ;;
  auth)      SUFFIX="logon" ;;
  *) echo "Error: target must be world, character or auth" >&2; exit 1 ;;
esac

TIMESTAMP=$(date +"%Y%m%d%H%M%S")
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="$SCRIPT_DIR/../database_updates/$TARGET"
OUTPUT="$OUTPUT_DIR/${TIMESTAMP}_${SUFFIX}.sql"

mkdir -p "$OUTPUT_DIR"

: > "$OUTPUT"
for f in "$SCRIPT_DIR"/*.sql; do
  [[ -e "$f" ]] || continue
  base="$(basename "$f")"
  [[ "$base" == *_${SUFFIX}.sql ]] && continue
  {
    echo "-- =============================================="
    echo "-- FILE: $base"
    echo "-- GENERATED: $TIMESTAMP"
    echo "-- =============================================="
    cat "$f"
    echo
  } >> "$OUTPUT"
done

echo "Created $OUTPUT"
