#!/usr/bin/env bash
# Instala el cursor "Sticker-cursors" en ~/.local (sin root) y lo aplica en Plasma.
# Uso: ./install.sh            -> compila, valida, instala y aplica
#      ./install.sh --revert   -> vuelve al cursor Brisa (breeze_cursors)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
THEME_NAME="Sticker-cursors"
FALLBACK_THEME="breeze_cursors"
# ~/.icons y no ~/.local/share/icons: el XcursorLibraryPath de libXcursor (que tambien usa Plasma
# para listar cursores) en Debian 13 es ~/.icons:/usr/share/icons:/usr/share/pixmaps.
DEST="$HOME/.icons/$THEME_NAME"
OLD_DEST="$HOME/.local/share/icons/$THEME_NAME"

if [[ "${1:-}" == "--revert" ]]; then
  plasma-apply-cursortheme "$FALLBACK_THEME"
  exit 0
fi

[[ -x "$ROOT/.venv/bin/python" ]] || {
  echo "Falta el entorno: python3 -m venv $ROOT/.venv && $ROOT/.venv/bin/pip install cairosvg" >&2
  exit 1
}
"$ROOT/.venv/bin/python" -I "$ROOT/build.py"
python3 -I "$ROOT/tools/check.py"

# El directorio del tema es solo nuestro: se reemplaza entero para no dejar cursores viejos.
rm -rf "$DEST" "$OLD_DEST"   # OLD_DEST: ubicacion de una version anterior de este script
mkdir -p "$(dirname "$DEST")"
cp -a "$ROOT/build/$THEME_NAME" "$DEST"   # -a conserva los alias (symlinks)

plasma-apply-cursortheme "$THEME_NAME"
echo "Cursor $THEME_NAME instalado en $DEST. Algunas apps lo toman al reabrirlas."
