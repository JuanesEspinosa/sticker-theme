#!/usr/bin/env bash
# Instala las dos variantes del cursor Sticker en ~/.icons (sin root) y aplica una en Plasma.
# Uso: ./install.sh [white|black] [--size N]  -> compila, valida, instala las dos y aplica la elegida
#                                               (por defecto: white, tamano 32; N: 24, 32, 48, 64 o 96)
#      ./install.sh --revert                  -> vuelve al cursor Brisa (breeze_cursors)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
THEMES=(Sticker-cursors Sticker-cursors-black)
FALLBACK_THEME="breeze_cursors"
DEFAULT_VARIANT="white"
DEFAULT_SIZE=32
VALID_SIZES=(24 32 48 64 96)
# ~/.icons y no ~/.local/share/icons: el XcursorLibraryPath de libXcursor (que tambien usa Plasma
# para listar cursores) en Debian 13 es ~/.icons:/usr/share/icons:/usr/share/pixmaps.
ICONS="$HOME/.icons"
OLD_ICONS="$HOME/.local/share/icons"   # ubicacion de una version anterior de este script
# Tema "default" de libXcursor: lo usan las apps que no leen la configuracion de Plasma. Sin el, caen
# en /usr/share/icons/default (Adwaita).
DEFAULT_INDEX="$ICONS/default/index.theme"
MARKER="# Escrito por sticker-theme/cursors/install.sh"

usage_error() {
  echo "install.sh: $1" >&2
  sed -n '3,5p' "$0" | sed 's/^# \{0,1\}//' >&2
  exit 2
}

theme_of() {
  case "$1" in
    white) echo "Sticker-cursors" ;;
    black) echo "Sticker-cursors-black" ;;
  esac
}

is_valid_size() {
  local s
  for s in "${VALID_SIZES[@]}"; do [[ "$1" == "$s" ]] && return 0; done
  return 1
}

is_ours() { [[ -f "$DEFAULT_INDEX" ]] && grep -qxF "$MARKER" "$DEFAULT_INDEX"; }

revert() {
  plasma-apply-cursortheme "$FALLBACK_THEME"
  if is_ours; then
    rm -f "$DEFAULT_INDEX"
    rmdir --ignore-fail-on-non-empty "$(dirname "$DEFAULT_INDEX")"
    echo "Quitado $DEFAULT_INDEX"
  fi
}

install_themes() {
  local theme
  mkdir -p "$ICONS"
  for theme in "${THEMES[@]}"; do
    # El directorio del tema es solo nuestro: se reemplaza entero para no dejar cursores viejos.
    rm -rf "${ICONS:?}/$theme" "${OLD_ICONS:?}/$theme"
    cp -a "$ROOT/build/$theme" "$ICONS/$theme"   # -a conserva los alias (symlinks)
  done
}

write_default_index() {
  if [[ -e "$DEFAULT_INDEX" ]] && ! is_ours; then
    echo "Aviso: $DEFAULT_INDEX no lo escribio este script; no lo toco." >&2
    return 0
  fi
  mkdir -p "$(dirname "$DEFAULT_INDEX")"
  # Hidden=true: el KCM de cursores de Plasma no lo lista como un tema "default"; libXcursor lo ignora.
  printf '%s\n[Icon Theme]\nInherits=%s\nHidden=true\n' "$MARKER" "$1" > "$DEFAULT_INDEX"
}

apply_theme() {
  local theme="$1" size="$2"
  # plasma-apply-cursortheme (Plasma 6.3) no guarda --size: lo usa solo al recargar los cursores, y
  # Xcursor.size (xrdb) lo toma de cursorSize en kcminputrc. Por eso se escribe antes.
  kwriteconfig6 --file kcminputrc --group Mouse --key cursorSize "$size"
  # Con el tema ya activo, plasma-apply-cursortheme no hace nada (ni cambia el tamano): se pasa
  # antes por el de respaldo.
  if [[ "$(kreadconfig6 --file kcminputrc --group Mouse --key cursorTheme 2>/dev/null)" == "$theme" ]]; then
    plasma-apply-cursortheme "$FALLBACK_THEME" >/dev/null
  fi
  plasma-apply-cursortheme --size "$size" "$theme"
}

main() {
  if [[ "${1:-}" == "--revert" ]]; then
    (($# == 1)) || usage_error "--revert no admite otros argumentos"
    revert
    return 0
  fi
  local variant="$DEFAULT_VARIANT" size="$DEFAULT_SIZE"
  while (($#)); do
    case "$1" in
      white | black) variant="$1" ;;
      --size)
        (($# >= 2)) || usage_error "--size necesita un valor"
        size="$2"
        shift
        ;;
      *) usage_error "argumento no valido: $1" ;;
    esac
    shift
  done
  is_valid_size "$size" || usage_error "tamano no valido: $size (usa ${VALID_SIZES[*]})"
  [[ -x "$ROOT/.venv/bin/python" ]] || {
    echo "Falta el entorno: python3 -m venv $ROOT/.venv && $ROOT/.venv/bin/pip install cairosvg" >&2
    exit 1
  }

  local theme
  theme="$(theme_of "$variant")"
  "$ROOT/.venv/bin/python" -I "$ROOT/build.py"
  python3 -I "$ROOT/tools/check.py"
  "$ROOT/.venv/bin/python" -I "$ROOT/tools/check_palette.py"
  install_themes
  write_default_index "$theme"
  apply_theme "$theme" "$size"
  echo "Cursor $theme (tamano $size) aplicado. Las apps abiertas antes (p. ej. kitty) lo toman al reabrirlas."
}

main "$@"
