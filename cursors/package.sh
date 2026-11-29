#!/usr/bin/env bash
# Empaqueta las dos variantes del cursor para publicarlas:
#   dist/Sticker-cursors-<version>.tar.xz y dist/Sticker-cursors-black-<version>.tar.xz
# Uso: ./package.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
THEMES=(Sticker-cursors Sticker-cursors-black)
VERSION=$(sed -n 's/^THEME_VERSION = "\(.*\)"$/\1/p' "$ROOT/build.py")
LICENSE_FILE="$ROOT/../LICENSE"
DIST="$ROOT/dist"

[[ -n "$VERSION" ]] || { echo "No pude leer THEME_VERSION de build.py" >&2; exit 1; }
[[ -f "$LICENSE_FILE" ]] || { echo "Falta $LICENSE_FILE" >&2; exit 1; }

"$ROOT/.venv/bin/python" -I "$ROOT/build.py"
python3 -I "$ROOT/tools/check.py"
"$ROOT/.venv/bin/python" -I "$ROOT/tools/check_palette.py"

mkdir -p "$DIST"
for theme in "${THEMES[@]}"; do
  archive="$DIST/$theme-$VERSION.tar.xz"
  cp "$LICENSE_FILE" "$ROOT/build/$theme/LICENSE"
  rm -f "$archive"
  tar -cJf "$archive" -C "$ROOT/build" "$theme"   # tar conserva los symlinks
  echo "Paquete: $archive ($(du -h "$archive" | cut -f1))"
done
