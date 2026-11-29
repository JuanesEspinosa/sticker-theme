# shellcheck shell=bash
# Piezas comunes de install.sh y package.sh: contextos del tema y generacion de index.theme.

THEME_NAME="Sticker"
THEME_VERSION="1.0.0"
THEME_AUTHOR="JuanesEspinosa"

# Carpeta en svg/ -> Context del estandar freedesktop.
declare -A CONTEXTS=(
  [apps]=Applications [places]=Places [mimetypes]=MimeTypes [devices]=Devices [categories]=Categories
)

# copy_contexts <src-svg> <theme-dir> ; imprime los directorios copiados (scalable/<ctx>), uno por linea.
copy_contexts() {
  local src="$1" dest="$2" ctx
  for ctx in "${!CONTEXTS[@]}"; do
    [[ -d "$src/$ctx" ]] || continue
    mkdir -p "$dest/scalable/$ctx"
    cp -P "$src/$ctx"/*.svg "$dest/scalable/$ctx/"   # -P conserva los alias (symlinks)
    echo "scalable/$ctx"
  done
}

# write_index_theme <theme-dir> <inherits> <comment> <dir...>
write_index_theme() {
  local dest="$1" inherits="$2" comment="$3"; shift 3
  local dirs=("$@") d
  {
    cat <<EOF
# $THEME_NAME $THEME_VERSION by $THEME_AUTHOR — CC BY-SA 4.0
[Icon Theme]
Name=$THEME_NAME
Comment=$comment
Inherits=$inherits
Example=folder
Directories=$(IFS=,; echo "${dirs[*]}")
EOF
    for d in "${dirs[@]}"; do
      cat <<EOF

[$d]
Size=64
MinSize=16
MaxSize=512
Type=Scalable
Context=${CONTEXTS[${d#scalable/}]}
EOF
    done
  } > "$dest/index.theme"
}
