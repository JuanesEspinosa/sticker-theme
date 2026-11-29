#!/usr/bin/env bash
# Capturas para el README / KDE Store: docs/preview-light.png y docs/preview-dark.png.
# Una muestra de iconos dibujados (sin alias) a 64 px, sobre fondo claro y oscuro. Requiere Chrome.
# Uso: tools/preview.sh   (despues de ./build.sh)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/docs"
CHROME=$(command -v google-chrome || command -v chromium || true)
[[ -n "$CHROME" ]] || { echo "No encontre google-chrome ni chromium" >&2; exit 1; }
[[ -d "$ROOT/svg/apps" ]] || { echo "Corre ./build.sh primero" >&2; exit 1; }

# Muestra fija y variada: apps, carpetas, dispositivos, tipos de archivo y categorias.
SAMPLE=(
  apps/org.kde.dolphin apps/firefox apps/vscode apps/discord apps/steam apps/kitty apps/gimp apps/vlc
  apps/telegram apps/spotify-client apps/obsidian apps/blender apps/kate apps/krita apps/docker-desktop
  apps/com.mitchellh.ghostty places/folder places/user-home places/folder-download places/folder-pictures
  places/folder-git places/user-trash-full devices/drive-harddisk devices/drive-removable-media-usb
  devices/input-gaming devices/audio-headphones devices/video-display mimetypes/application-pdf
  mimetypes/text-x-python mimetypes/image-x-generic categories/applications-games
  categories/applications-development
)
COLUMNS=8
WIDTH=$((COLUMNS * 96 + 48))
HEIGHT=$(( (${#SAMPLE[@]} + COLUMNS - 1) / COLUMNS * 96 + 48 ))

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$OUT"

render() { # render <nombre> <fondo>
  {
    echo "<!doctype html><body style=\"margin:0;background:$2\">"
    echo "<div style=\"display:grid;grid-template-columns:repeat($COLUMNS,96px);padding:24px\">"
    for n in "${SAMPLE[@]}"; do
      [[ -f "$ROOT/svg/$n.svg" ]] || { echo "Falta svg/$n.svg" >&2; exit 1; }
      echo "<img src=\"file://$ROOT/svg/$n.svg\" width=\"64\" height=\"64\" style=\"margin:16px\">"
    done
    echo '</div></body>'
  } > "$TMP/$1.html"
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
    --window-size="$WIDTH,$HEIGHT" --screenshot="$OUT/preview-$1.png" "file://$TMP/$1.html" 2>/dev/null
  [[ -s "$OUT/preview-$1.png" ]] || { echo "No se genero $OUT/preview-$1.png" >&2; exit 1; }
}

render light '#eef1f5'
render dark '#1e1e2e'
echo "Capturas: $OUT/preview-light.png $OUT/preview-dark.png"
