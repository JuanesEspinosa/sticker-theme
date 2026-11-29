#!/usr/bin/env bash
# Captura para el README: docs/preview.png con todos los cursores a 48 px, sobre claro y oscuro.
# Usa los PNG de build/png (corre build.py antes). Requiere Chrome.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CHROME=$(command -v google-chrome || command -v chromium || true)
[[ -n "$CHROME" ]] || { echo "No encontre google-chrome ni chromium" >&2; exit 1; }
[[ -d "$ROOT/build/png" ]] || { echo "Corre build.py primero" >&2; exit 1; }

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$ROOT/docs"

{
  echo '<!doctype html><body style="margin:0">'
  for bg in '#eef1f5' '#1e1e2e'; do
    echo "<div style=\"background:$bg;padding:20px;display:grid;grid-template-columns:repeat(11,64px);gap:6px\">"
    for dir in "$ROOT"/build/png/*/; do
      echo "<img src=\"file://${dir}48_00.png\" width=\"48\" height=\"48\" style=\"margin:8px\">"
    done
    echo '</div>'
  done
  echo '</body>'
} > "$TMP/preview.html"

"$CHROME" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
  --window-size=790,488 --screenshot="$ROOT/docs/preview.png" "file://$TMP/preview.html" 2>/dev/null
[[ -s "$ROOT/docs/preview.png" ]] || { echo "No se genero docs/preview.png" >&2; exit 1; }
echo "Captura: $ROOT/docs/preview.png"
