#!/usr/bin/env bash
# Capturas para el README: todos los cursores a 48 px, sobre claro y oscuro.
#   docs/preview.png (blanca) y docs/preview-black.png (negra)
# Usa los PNG de build/png/<tema> (corre build.py antes). Requiere Chrome.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CHROME=$(command -v google-chrome || command -v chromium || true)
[[ -n "$CHROME" ]] || { echo "No encontre google-chrome ni chromium" >&2; exit 1; }

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$ROOT/docs"

# capture <tema> <archivo de salida>
capture() {
  local png_dir="$ROOT/build/png/$1" out="$ROOT/docs/$2"
  [[ -d "$png_dir" ]] || { echo "No existe $png_dir; corre build.py primero" >&2; exit 1; }
  {
    echo '<!doctype html><body style="margin:0">'
    for bg in '#eef1f5' '#1e1e2e'; do
      echo "<div style=\"background:$bg;padding:20px;display:grid;grid-template-columns:repeat(11,64px);gap:6px\">"
      for dir in "$png_dir"/*/; do
        echo "<img src=\"file://${dir}48_00.png\" width=\"48\" height=\"48\" style=\"margin:8px\">"
      done
      echo '</div>'
    done
    echo '</body>'
  } > "$TMP/$1.html"
  rm -f "$out"
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
    --window-size=790,488 --screenshot="$out" "file://$TMP/$1.html" 2>/dev/null
  [[ -s "$out" ]] || { echo "No se genero $out" >&2; exit 1; }
  echo "Captura: $out"
}

capture Sticker-cursors preview.png
capture Sticker-cursors-black preview-black.png
