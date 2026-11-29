#!/usr/bin/env bash
# Instala el tema "Sticker" en ~/.local (sin root). Hereda de Papirus-Dark todo lo que no dibujamos.
# Uso: ./install.sh            -> instala/actualiza y activa el tema
#      ./install.sh --revert   -> vuelve a Papirus-Dark
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SRC="$ROOT/svg"
# shellcheck source=tools/theme-lib.sh
source "$ROOT/tools/theme-lib.sh"
FALLBACK_THEME="Papirus-Dark"
THEME_DIR="$HOME/.local/share/icons/$THEME_NAME"
APPS_DIR="$HOME/.local/share/applications"
CHANGE_ICONS=/usr/lib/x86_64-linux-gnu/libexec/plasma-changeicons

if [[ "${1:-}" == "--revert" ]]; then
  "$CHANGE_ICONS" "$FALLBACK_THEME"
  echo "Tema revertido a $FALLBACK_THEME"
  exit 0
fi

[[ -d "$SRC" ]] || { echo "No existe $SRC; corre ./build.sh primero" >&2; exit 1; }

# El directorio del tema es solo nuestro: se reemplaza entero para no dejar iconos viejos.
rm -rf "$THEME_DIR/scalable"
mapfile -t dirs < <(copy_contexts "$SRC" "$THEME_DIR")
# Local: Papirus-Dark primero, porque los alias masivos de mimetypes siguen sus nombres.
write_index_theme "$THEME_DIR" "$FALLBACK_THEME,breeze,hicolor" \
  "Iconos estilo sticker (borde negro, colores planos) sobre $FALLBACK_THEME" "${dirs[@]}"

# Copia local de un .desktop cambiando solo el primer Icon= (el de la app, no el de sus acciones).
override_icon() { # override_icon <archivo.desktop> <nuevo-icono>
  local sys="/usr/share/applications/$1"
  [[ -f "$sys" ]] || { echo "Aviso: no existe $sys, se omite" >&2; return 0; }
  sed "0,/^Icon=/s|^Icon=.*|Icon=$2|" "$sys" > "$APPS_DIR/$1"
}

override_icon dbeaver-ce.desktop dbeaver        # usa un PNG por ruta absoluta
override_icon org.kde.konsole.desktop konsole   # comparte utilities-terminal con kitty

"$CHANGE_ICONS" "$THEME_NAME"
kbuildsycoca6 >/dev/null 2>&1 || true
echo "Tema $THEME_NAME instalado con $(find "$THEME_DIR/scalable" -name "*.svg" | wc -l) iconos"
