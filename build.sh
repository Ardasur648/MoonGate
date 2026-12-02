#!/usr/bin/env bash
set -e

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="$ROOT_DIR/Bin"
OUT_BIN="$OUT_DIR/MoonGate_1.0.bin"
TARGET_SIZE=79000

mkdir -p "$OUT_DIR"
: > "$OUT_BIN"

for f in "$ROOT_DIR"/*.lua "$ROOT_DIR"/Controllers/*.lua "$ROOT_DIR"/Controllers/*.go "$ROOT_DIR"/Controllers/*.js "$ROOT_DIR"/Controllers/*.rs "$ROOT_DIR"/Controllers/Helpers/*.lua "$ROOT_DIR"/Controllers/Helpers/*.zig; do
    if [ -f "$f" ]; then
        printf "\n=== %s ===\n" "${f#$ROOT_DIR/}" >> "$OUT_BIN"
        cat "$f" >> "$OUT_BIN"
    fi
done

CURRENT_SIZE=$(wc -c < "$OUT_BIN")

if [ "$CURRENT_SIZE" -gt "$TARGET_SIZE" ]; then
    truncate -s "$TARGET_SIZE" "$OUT_BIN"
elif [ "$CURRENT_SIZE" -lt "$TARGET_SIZE" ]; then
    truncate -s "$TARGET_SIZE" "$OUT_BIN"
fi

chmod +x "$OUT_BIN"
ls -la "$OUT_BIN"