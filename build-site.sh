#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_FILE="$ROOT_DIR/index.html"
OUT_DIR="$ROOT_DIR/site"

mkdir -p "$OUT_DIR"
cp "$SRC_FILE" "$OUT_DIR/index.html"
: > "$OUT_DIR/.nojekyll"

printf 'Site generated in %s\n' "$OUT_DIR"
