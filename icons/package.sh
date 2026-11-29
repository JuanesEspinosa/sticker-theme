#!/usr/bin/env bash
# Empaqueta el tema para publicarlo (KDE Store / GitHub): dist/Sticker-<version>.tar.xz
# Hereda de Breeze (viene con Plasma) en vez de Papirus, para no depender de nada extra.
# Uso: ./package.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=tools/theme-lib.sh
source "$ROOT/tools/theme-lib.sh"
DIST="$ROOT/dist"
STAGE="$DIST/$THEME_NAME"
ARCHIVE="$DIST/$THEME_NAME-$THEME_VERSION.tar.xz"

LICENSE_FILE="$ROOT/../LICENSE"
[[ -f "$LICENSE_FILE" ]] || { echo "Falta $LICENSE_FILE" >&2; exit 1; }

"$ROOT/build.sh"

rm -rf "$STAGE" "$ARCHIVE"
mkdir -p "$STAGE"
mapfile -t dirs < <(copy_contexts "$ROOT/svg" "$STAGE")
write_index_theme "$STAGE" "breeze,hicolor" \
  "Sticker-style icons: thick black outline, flat colors, solid drop shadow" "${dirs[@]}"
cp "$LICENSE_FILE" "$STAGE/LICENSE"

broken=$(find "$STAGE" -xtype l | wc -l)
(( broken == 0 )) || { echo "Hay $broken alias rotos en $STAGE" >&2; exit 1; }

tar -cJf "$ARCHIVE" -C "$DIST" "$THEME_NAME"   # tar conserva los symlinks tal cual
echo "Paquete: $ARCHIVE ($(du -h "$ARCHIVE" | cut -f1), $(find "$STAGE/scalable" -type f | wc -l) iconos + $(find "$STAGE/scalable" -type l | wc -l) alias)"
