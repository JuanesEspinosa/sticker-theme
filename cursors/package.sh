#!/usr/bin/env bash
# Empaqueta el cursor para publicarlo: dist/Sticker-cursors-<version>.tar.xz
# Uso: ./package.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
THEME_NAME="Sticker-cursors"
VERSION=$(sed -n 's/^THEME_VERSION = "\(.*\)"$/\1/p' "$ROOT/build.py")
LICENSE_FILE="$ROOT/../LICENSE"
DIST="$ROOT/dist"
ARCHIVE="$DIST/$THEME_NAME-$VERSION.tar.xz"

[[ -n "$VERSION" ]] || { echo "No pude leer THEME_VERSION de build.py" >&2; exit 1; }
[[ -f "$LICENSE_FILE" ]] || { echo "Falta $LICENSE_FILE" >&2; exit 1; }

"$ROOT/.venv/bin/python" -I "$ROOT/build.py"
python3 -I "$ROOT/tools/check.py"

cp "$LICENSE_FILE" "$ROOT/build/$THEME_NAME/LICENSE"
mkdir -p "$DIST"
rm -f "$ARCHIVE"
tar -cJf "$ARCHIVE" -C "$ROOT/build" "$THEME_NAME"   # tar conserva los symlinks
echo "Paquete: $ARCHIVE ($(du -h "$ARCHIVE" | cut -f1))"
