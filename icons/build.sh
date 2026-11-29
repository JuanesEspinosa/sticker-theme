#!/usr/bin/env bash
# Genera los iconos estilo sticker en svg/<contexto>/ (apps, places...).
# Cada archivo se llama como el nombre de icono que pide el sistema (Icon= de la app, folder-*, etc.).
set -euo pipefail
cd "$(dirname "$0")/svg"
rm -rf apps places mimetypes devices categories ./*.svg
mkdir -p apps places mimetypes devices categories
DIR=apps   # contexto actual; cada seccion lo cambia

# alias <original> <otro-nombre...> : mismo icono con otro nombre (symlink relativo)
alias_icon() {
  local src="$1"; shift
  for name in "$@"; do ln -sf "$src.svg" "$DIR/$name.svg"; done
}

INK='#1a1a1a'

# Base comun: sombra solida desplazada + cuadrado redondeado con borde + brillo.
base() {
  cat <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">
  <rect x="7" y="7.5" width="54" height="54" rx="15" fill="$INK"/>
  <rect x="4" y="4" width="54" height="54" rx="15" fill="$1" stroke="$INK" stroke-width="3"/>
  <path d="M11.5 21 Q11.5 11.5 21 11.5" fill="none" stroke="#fff" stroke-opacity=".55" stroke-width="3" stroke-linecap="round"/>
EOF
}

# icon <nombre> <color-base> ; el glifo llega por stdin
icon() {
  { base "$2"; cat; echo '</svg>'; } > "$DIR/$1.svg"
}

G="stroke=\"$INK\" stroke-width=\"3\" stroke-linejoin=\"round\" stroke-linecap=\"round\""

# Texto -> trazos SVG (tools/textpath.py): label_path <texto> <cx> <cy> <alto> <ancho-max>
ROOT="$(cd .. && pwd)"
label_path() { "$ROOT/.venv/bin/python" -I "$ROOT/tools/textpath.py" "$@"; }

# ---------- Tanda 1 ----------
icon discord '#5865F2' <<EOF
  <g transform="translate(-1 0)" $G>
    <path fill="#fff" d="M20 21 Q26 18 30 18.5 L31 20.5 Q32 20.4 33 20.5 L34 18.5 Q38 18 44 21 Q48 28 47.5 39 Q44 42.5 39 44 L37 41 Q32 42.5 27 41 L25 44 Q20 42.5 16.5 39 Q16 28 20 21 Z"/>
    <ellipse cx="26.5" cy="32" rx="3" ry="3.6" fill="$INK" stroke="none"/>
    <ellipse cx="37.5" cy="32" rx="3" ry="3.6" fill="$INK" stroke="none"/>
  </g>
EOF

# Brave: leon con melena esponjosa (bultos redondeados generados con awk) y cara blanca.
MANE=$(LC_ALL=C awk 'BEGIN{pi=atan2(0,-1); cx=31; cy=31.5; n=10; r=15; bump=5.6;
  for(i=0;i<=n;i++){t=(i*360/n-90)*pi/180; x=cx+r*cos(t); y=cy+r*sin(t);
    d=d (i==0 ? sprintf("M%.2f %.2f ", x, y) : sprintf("A%.1f %.1f 0 0 1 %.2f %.2f ", bump, bump, x, y))}
  print d "Z"}')
icon brave-browser '#FF6A2B' <<EOF
  <g $G>
    <path fill="#FFC24B" d="$MANE"/>
    <g transform="translate(31 33) scale(0.85) translate(-31 -32.5)">
    <circle cx="24.5" cy="23.5" r="3.2" fill="#fff" stroke-width="2.5"/>
    <circle cx="37.5" cy="23.5" r="3.2" fill="#fff" stroke-width="2.5"/>
    <ellipse cx="31" cy="32.5" rx="9.5" ry="10" fill="#fff"/>
    <ellipse cx="27.3" cy="30.5" rx="1.6" ry="2" fill="$INK" stroke="none"/>
    <ellipse cx="34.7" cy="30.5" rx="1.6" ry="2" fill="$INK" stroke="none"/>
    <path d="M28.5 34.5 L33.5 34.5 L31 37.3 Z" fill="$INK" stroke-width="1.5"/>
    <path d="M31 37.3 L31 38.8 M31 38.8 Q29.5 40.8 27.6 40 M31 38.8 Q32.5 40.8 34.4 40" fill="none" stroke-width="2"/>
    </g>
  </g>
EOF

# Carpeta sin carita: solo un brillo en la solapa frontal.
icon org.kde.dolphin '#B9A9F7' <<EOF
  <g $G>
    <path fill="#3E8ED0" d="M18 21.5 Q18 18 21.5 18 L27 18 L30 21 L41 21 Q44 21 44 24 L44 41.5 Q44 44.5 41 44.5 L21 44.5 Q18 44.5 18 41.5 Z"/>
    <rect x="17" y="26.5" width="28" height="18" rx="3.5" fill="#74BDF2"/>
    <path d="M21 31 L28 31" stroke="#fff" stroke-opacity=".7" stroke-width="2.5"/>
  </g>
EOF

CODE='M23 23 L15.5 31 L23 39 M39 23 L46.5 31 L39 39 M34 21 L28 41'
icon vscode '#2F80ED' <<EOF
  <g fill="none" stroke-linecap="round" stroke-linejoin="round">
    <path d="$CODE" stroke="$INK" stroke-width="9"/>
    <path d="$CODE" stroke="#fff" stroke-width="4"/>
  </g>
EOF

# ---------- Tanda 2 ----------
icon com.obsproject.Studio '#6E56CF' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="15" fill="#fff"/>
    <circle cx="31" cy="23.5" r="4.6" fill="$INK" stroke="none"/>
    <circle cx="37.5" cy="34.8" r="4.6" fill="$INK" stroke="none"/>
    <circle cx="24.5" cy="34.8" r="4.6" fill="$INK" stroke="none"/>
  </g>
EOF

# Engranaje de 8 dientes generado con awk.
GEAR=$(LC_ALL=C awk 'BEGIN{pi=atan2(0,-1); cx=31; cy=31; ro=15; ri=11; d="";
  for(i=0;i<8;i++){a=i*45;
    split((a-17)" "(a-9)" "(a+9)" "(a+17), A, " ");
    split(ri" "ro" "ro" "ri, R, " ");
    for(k=1;k<=4;k++){t=A[k]*pi/180; d=d sprintf("%s%.2f %.2f ", (d==""?"M":"L"), cx+R[k]*cos(t), cy+R[k]*sin(t))}}
  print d "Z"}')
icon preferences-system '#94A3B8' <<EOF
  <g $G>
    <path fill="#fff" d="$GEAR"/>
    <circle cx="31" cy="31" r="4.8" fill="#94A3B8"/>
  </g>
EOF
alias_icon preferences-system systemsettings

icon plasmadiscover '#22C3A6' <<EOF
  <g $G>
    <path d="M25 26 V22 Q25 16 31 16 Q37 16 37 22 V26" fill="none"/>
    <path fill="#fff" d="M18 25 L44 25 L42 45 L20 45 Z"/>
    <circle cx="25.5" cy="30.5" r="1.7" fill="$INK" stroke="none"/>
    <circle cx="36.5" cy="30.5" r="1.7" fill="$INK" stroke="none"/>
  </g>
EOF

# Terminal: el ">_" de Papirus en estilo sticker (contorno doble).
PROMPT='M18.5 21.5 L28 31 L18.5 40.5 M32.5 40.5 L44 40.5'
icon kitty '#5C6475' <<EOF
  <g fill="none" stroke-linecap="round" stroke-linejoin="round">
    <path d="$PROMPT" stroke="$INK" stroke-width="10"/>
    <path d="$PROMPT" stroke="#fff" stroke-width="5"/>
  </g>
EOF
alias_icon kitty utilities-terminal

icon google-chrome '#F1F3F4' <<EOF
  <g stroke="$INK" stroke-width="2" stroke-linejoin="round">
    <path fill="#EA4335" d="M31 31 L18.01 23.5 A15 15 0 0 1 43.99 23.5 Z"/>
    <path fill="#FBBC04" d="M31 31 L43.99 23.5 A15 15 0 0 1 31 46 Z"/>
    <path fill="#34A853" d="M31 31 L31 46 A15 15 0 0 1 18.01 23.5 Z"/>
    <circle cx="31" cy="31" r="15" fill="none" stroke-width="3"/>
    <circle cx="31" cy="31" r="7.5" fill="#fff" stroke-width="2.5"/>
    <circle cx="31" cy="31" r="4.6" fill="#4285F4" stroke="none"/>
  </g>
EOF

# Barra entre las bolas + bracito de la bola pequena hacia la izquierda, subiendo.
STEAM_BAR='M22.5 39 L37.5 25 M22.5 39 L12.5 33.5'
icon steam '#4D8AC4' <<EOF
  <g stroke-linecap="round">
    <path d="$STEAM_BAR" stroke="$INK" stroke-width="10"/>
    <path d="$STEAM_BAR" stroke="#fff" stroke-width="5"/>
  </g>
  <g $G>
    <circle cx="37.5" cy="25" r="10.5" fill="#fff"/>
    <circle cx="37.5" cy="25" r="4.5" fill="none" stroke-width="3"/>
    <circle cx="22.5" cy="39" r="6" fill="#fff"/>
  </g>
EOF

# DBeaver: base de datos con dientes de castor.
icon dbeaver '#A0703F' <<EOF
  <g $G>
    <rect x="27.3" y="42" width="3.7" height="6" rx="1" fill="#fff" stroke-width="2"/>
    <rect x="31" y="42" width="3.7" height="6" rx="1" fill="#fff" stroke-width="2"/>
    <path fill="#fff" d="M19 21 L19 39.5 A12 4.5 0 0 0 43 39.5 L43 21 Z"/>
    <path d="M19 30.5 A12 4.5 0 0 0 43 30.5" fill="none"/>
    <ellipse cx="31" cy="21" rx="12" ry="4.5" fill="#fff"/>
  </g>
EOF

icon minecraft-launcher '#FFD166' <<EOF
  <g $G>
    <rect x="17" y="17" width="28" height="28" rx="3" fill="#8B5A2B"/>
    <path fill="#5DB346" stroke-width="2.5" d="M17 20 Q17 17 20 17 L42 17 Q45 17 45 20 L45 25 L41 25 L41 28.5 L37 28.5 L37 25 L31 25 L31 29.5 L27 29.5 L27 25 L22 25 L22 27.5 L17 27.5 Z"/>
    <g fill="#5E3A17" stroke="none">
      <rect x="22" y="34" width="3.5" height="3.5"/>
      <rect x="35" y="36" width="3.5" height="3.5"/>
      <rect x="29" y="39.5" width="3.5" height="3.5"/>
    </g>
  </g>
EOF

LOCK_ARC='M24.5 28 V23.5 Q24.5 16.5 31 16.5 Q37.5 16.5 37.5 23.5 V28'
icon keepassxc '#6CAC4D' <<EOF
  <g fill="none" stroke-linecap="round">
    <path d="$LOCK_ARC" stroke="$INK" stroke-width="8.5"/>
    <path d="$LOCK_ARC" stroke="#fff" stroke-width="3.5"/>
  </g>
  <g $G>
    <rect x="18.5" y="27" width="25" height="18.5" rx="4" fill="#fff"/>
    <circle cx="31" cy="34" r="2.6" fill="$INK" stroke="none"/>
    <rect x="29.9" y="35" width="2.2" height="5" rx="1" fill="$INK" stroke="none"/>
  </g>
EOF

icon vlc '#FFF3E0' <<EOF
  <g $G>
    <path fill="#FF8800" stroke="none" d="M24 40 L29 18.5 Q31 15 33 18.5 L38 40 Z"/>
    <path fill="#fff" stroke="none" d="M26.6 28 L35.4 28 L36.5 33 L25.5 33 Z"/>
    <path fill="none" d="M24 40 L29 18.5 Q31 15 33 18.5 L38 40"/>
    <rect x="18" y="39" width="26" height="6.5" rx="2.5" fill="#FF8800"/>
  </g>
EOF

# ---------- Tanda 3 ----------
icon firefox-esr '#FFD8A8' <<EOF
  <g $G>
    <path fill="#FF7139" d="M19.5 25 L18 14.5 L26 19.5 Z"/>
    <circle cx="31" cy="31" r="15" fill="#FF7139"/>
    <circle cx="28.5" cy="29.5" r="10.5" fill="#7542E5" stroke-width="2.5"/>
  </g>
EOF
alias_icon firefox-esr firefox

icon gimp '#E0C9A6' <<EOF
  <g $G>
    <path fill="#7D6B5C" d="M19 29 L15.5 17 L25.5 25 Z M43 29 L46.5 17 L36.5 25 Z"/>
    <ellipse cx="31" cy="34" rx="14" ry="11" fill="#7D6B5C"/>
    <circle cx="25" cy="31" r="4.5" fill="#fff" stroke-width="2.5"/>
    <circle cx="37" cy="31" r="4.5" fill="#fff" stroke-width="2.5"/>
    <circle cx="26" cy="31.5" r="2" fill="$INK" stroke="none"/>
    <circle cx="38" cy="31.5" r="2" fill="$INK" stroke="none"/>
    <ellipse cx="31" cy="38.5" rx="3" ry="2" fill="$INK" stroke="none"/>
  </g>
EOF

# ONLYOFFICE: tres capas apiladas.
icon onlyoffice-desktopeditors '#E8EEF5' <<EOF
  <g $G>
    <path fill="#3DA9F5" d="M31 31 L45 38 L31 45 L17 38 Z"/>
    <path fill="#8BC34A" d="M31 24 L45 31 L31 38 L17 31 Z"/>
    <path fill="#FF6F3D" d="M31 17 L45 24 L31 31 L17 24 Z"/>
  </g>
EOF

# LibreOffice: misma hoja con esquina doblada; cambia el color y el contenido.
PAGE='<path fill="#fff" d="M20.5 15 L36 15 L43 22 L43 46.5 L20.5 46.5 Z"/><path fill="#E3E7EC" d="M36 15 L36 22 L43 22 Z"/>'
lo() { # lo <nombre> <color> ; contenido por stdin
  icon "$1" "$2" <<EOF
  <g $G>
    $PAGE
$(cat)
  </g>
EOF
}

lo libreoffice-startcenter '#9AA5B1' <<EOF
    <rect x="24.5" y="27" width="6" height="6" rx="1.5" fill="#3E8FE0" stroke-width="2"/>
    <rect x="33" y="27" width="6" height="6" rx="1.5" fill="#2FB344" stroke-width="2"/>
    <rect x="24.5" y="35.5" width="6" height="6" rx="1.5" fill="#F06A2A" stroke-width="2"/>
    <rect x="33" y="35.5" width="6" height="6" rx="1.5" fill="#F7C948" stroke-width="2"/>
EOF

lo libreoffice-writer '#3E8FE0' <<EOF
    <path d="M25 27 L39 27 M25 32 L39 32 M25 37 L39 37 M25 42 L33 42" fill="none" stroke-width="2.5"/>
EOF

lo libreoffice-calc '#2FB344' <<EOF
    <rect x="24.5" y="26" width="14.5" height="16" rx="1.5" fill="#CFF2D6" stroke-width="2.2"/>
    <path d="M24.5 31.3 L39 31.3 M24.5 36.6 L39 36.6 M31.7 26 L31.7 42" fill="none" stroke-width="2"/>
EOF

lo libreoffice-impress '#F06A2A' <<EOF
    <rect x="24.5" y="26" width="15" height="10.5" rx="1.5" fill="#FFD9C4" stroke-width="2.2"/>
    <path d="M32 36.5 L32 41 M28 42.5 L36 42.5" fill="none" stroke-width="2.2"/>
EOF

lo libreoffice-draw '#F7C948' <<EOF
    <circle cx="28.5" cy="30.5" r="4.5" fill="#FF8FA3" stroke-width="2.2"/>
    <path d="M34.5 29 L39.5 38 L29.5 38 Z" fill="#7FC8F8" stroke-width="2.2"/>
EOF

lo libreoffice-math '#8E9AAF' <<EOF
    <path d="M38 27 L26 27 L32 34 L26 41 L38 41" fill="none" stroke-width="3"/>
EOF

icon spectacle '#EF5B5B' <<EOF
  <g $G>
    <path fill="#fff" d="M24 23 L26.5 17.5 L35.5 17.5 L38 23 Z"/>
    <rect x="15" y="22" width="32" height="22.5" rx="5" fill="#fff"/>
    <circle cx="31" cy="33" r="7" fill="#7FC8F8"/>
    <circle cx="29" cy="31" r="1.8" fill="#fff" stroke="none"/>
  </g>
EOF

MAG_HANDLE='M41 39 L46 44'
icon okular '#D95550' <<EOF
  <g $G>
    <rect x="17" y="15.5" width="22" height="28" rx="3" fill="#fff"/>
    <path d="M21.5 22.5 L33 22.5 M21.5 27.5 L29 27.5" fill="none" stroke-width="2.5"/>
  </g>
  <g fill="none" stroke-linecap="round">
    <path d="$MAG_HANDLE" stroke="$INK" stroke-width="9"/>
    <path d="$MAG_HANDLE" stroke="#fff" stroke-width="4"/>
  </g>
  <circle cx="36" cy="34" r="7.5" fill="#BFE3FF" stroke="$INK" stroke-width="3"/>
EOF

icon gwenview '#F7A6C8' <<EOF
  <g $G>
    <rect x="15" y="19" width="32" height="25" rx="4" fill="#CDEBFF"/>
    <path fill="#5DB346" stroke-width="2.5" d="M17 42.5 L26 31.5 L32 37.5 L37 32.5 L45 42.5 Z"/>
    <circle cx="39" cy="26" r="3" fill="#FFD25A" stroke-width="2"/>
  </g>
EOF

# ---------- Tanda 4 ----------
# Konsole: pantalla oscura sobre azul KDE (distinto del ">_" gris de kitty).
icon konsole '#3DAEE9' <<EOF
  <g $G>
    <rect x="14" y="17" width="34" height="27" rx="4.5" fill="#2A2D3A"/>
    <path d="M20 25 L25.5 30.5 L20 36 M28.5 36.5 L37 36.5" fill="none" stroke="#fff"/>
  </g>
EOF

# Ark: caja de archivo con cremallera.
icon ark '#A3B65A' <<EOF
  <g $G>
    <rect x="17" y="24" width="28" height="20.5" rx="2.5" fill="#F2CF8D"/>
    <rect x="15" y="17.5" width="32" height="8" rx="2.5" fill="#E2B066"/>
    <path d="M31 28 L31 41" fill="none" stroke-width="3.5" stroke-dasharray="2 2.2" stroke-linecap="butt"/>
  </g>
EOF


# ---------- Tanda 5: resto de apps instaladas ----------
icon caffeine '#2A9D8F' <<EOF
  <g $G>
    <path d="M25 21 Q23.5 18.5 25 16 M31 21 Q29.5 18.5 31 16" fill="none" stroke-width="2.5"/>
    <path d="M39 28 Q45 28 45 33 Q45 38 39 38" fill="none"/>
    <path fill="#fff" d="M18 24.5 L40 24.5 L40 36 Q40 44 32 44 L26 44 Q18 44 18 36 Z"/>
    <path d="M21.5 28.5 L36.5 28.5" fill="none" stroke="#8B5A2B" stroke-width="3"/>
    <path d="M14 47.5 L44 47.5" fill="none"/>
  </g>
EOF

icon btop '#E76F51' <<EOF
  <g $G>
    <rect x="14" y="17" width="34" height="27" rx="4.5" fill="#2A2D3A"/>
    <path d="M18.5 37 L24 30.5 L28 34.5 L33.5 24 L38 31 L43.5 26.5" fill="none" stroke="#A3E635"/>
  </g>
EOF

icon htop '#FF9F1C' <<EOF
  <g $G>
    <rect x="14" y="17" width="34" height="27" rx="4.5" fill="#2A2D3A"/>
    <g stroke="none">
      <rect x="18.5" y="22" width="17" height="4" rx="1.5" fill="#A3E635"/>
      <rect x="18.5" y="28.5" width="24" height="4" rx="1.5" fill="#F87171"/>
      <rect x="18.5" y="35" width="11" height="4" rx="1.5" fill="#60A5FA"/>
    </g>
  </g>
EOF

icon nvidia-settings '#76B900' <<EOF
  <g $G>
    <path fill="#fff" d="M13 31 Q31 13 49 31 Q31 49 13 31 Z"/>
    <circle cx="31" cy="31" r="7.5" fill="#76B900"/>
    <circle cx="31" cy="31" r="2.8" fill="$INK" stroke="none"/>
  </g>
EOF

ORBITS='<ellipse cx="31" cy="31" rx="15.5" ry="6"/><ellipse cx="31" cy="31" rx="15.5" ry="6" transform="rotate(60 31 31)"/><ellipse cx="31" cy="31" rx="15.5" ry="6" transform="rotate(120 31 31)"/>'
icon kvantum '#E879F9' <<EOF
  <g fill="none"><g stroke="$INK" stroke-width="6.5">$ORBITS</g><g stroke="#fff" stroke-width="2.8">$ORBITS</g></g>
  <circle cx="31" cy="31" r="4" fill="$INK"/>
EOF

icon partitionmanager '#FB7185' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="14.5" fill="#fff"/>
    <path fill="#3E8FE0" stroke-width="2.5" d="M31 31 L31 16.5 A14.5 14.5 0 0 1 43.56 38.25 Z"/>
    <path fill="#F7C948" stroke-width="2.5" d="M31 31 L43.56 38.25 A14.5 14.5 0 0 1 23.75 43.56 Z"/>
    <circle cx="31" cy="31" r="14.5" fill="none"/>
  </g>
EOF

KONQ_K=$(label_path K 31 31.5 15 16)
icon konqueror '#0EA5E9' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="14.5" fill="#fff"/>
    <path d="$KONQ_K" fill="#0EA5E9" stroke="none"/>
  </g>
EOF

icon dragonplayer '#E11D48' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="14.5" fill="#fff"/>
    <path fill="$INK" stroke-width="2" d="M27 23.5 L38.5 31 L27 38.5 Z"/>
  </g>
EOF

icon juk '#F59E0B' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="15" fill="$INK"/>
    <circle cx="31" cy="31" r="10" fill="none" stroke="#fff" stroke-opacity=".35" stroke-width="1.5"/>
    <circle cx="31" cy="31" r="5.5" fill="#FFD25A" stroke="none"/>
    <circle cx="31" cy="31" r="1.6" fill="#fff" stroke="none"/>
  </g>
EOF

RSS_ARCS='M20.5 28.5 A13.5 13.5 0 0 1 34 42 M20.5 19.5 A22.5 22.5 0 0 1 43 42'
icon akregator '#F97316' <<EOF
  <g fill="none" stroke-linecap="round">
    <path d="$RSS_ARCS" stroke="$INK" stroke-width="9"/>
    <path d="$RSS_ARCS" stroke="#fff" stroke-width="4"/>
  </g>
  <circle cx="22" cy="40.5" r="3.6" fill="#fff" stroke="$INK" stroke-width="3"/>
EOF

BROOM='M41 14 L31.5 29'
icon sweeper '#14B8A6' <<EOF
  <g fill="none" stroke-linecap="round">
    <path d="$BROOM" stroke="$INK" stroke-width="8"/>
    <path d="$BROOM" stroke="#fff" stroke-width="3.5"/>
  </g>
  <g $G>
    <path fill="#FFD25A" d="M25 27.5 L36 34 L31 46.5 L16 39 Z"/>
    <path d="M22 37.5 L25.5 43.5 M26.5 36 L29 44.5" fill="none" stroke-width="2"/>
  </g>
EOF

VIM_V=$(label_path V 31 31 13 14)
icon gvim '#019833' <<EOF
  <g $G>
    <path fill="#fff" d="M31 13.5 L48.5 31 L31 48.5 L13.5 31 Z"/>
    <path d="$VIM_V" fill="#019833" stroke="none"/>
  </g>
EOF

icon mini.xterm '#7DD3FC' <<EOF
  <g $G>
    <rect x="14" y="17" width="34" height="27" rx="4.5" fill="#2A2D3A"/>
    <path d="M21 24.5 L29 34.5 M29 24.5 L21 34.5 M32.5 36.5 L40 36.5" fill="none" stroke="#fff"/>
  </g>
EOF

STAR=$(LC_ALL=C awk 'BEGIN{pi=atan2(0,-1); for(i=0;i<10;i++){r=(i%2==0)?7:3; t=(i*36-90)*pi/180;
  printf "%s%.2f %.2f ", (i==0?"M":"L"), 40+r*cos(t), 21+r*sin(t)} print "Z"}')
WAND='M19 45 L35 29'
icon display-im7.q16 '#7C3AED' <<EOF
  <g fill="none" stroke-linecap="round">
    <path d="$WAND" stroke="$INK" stroke-width="8"/>
    <path d="$WAND" stroke="#fff" stroke-width="3.5"/>
  </g>
  <path d="$STAR" fill="#FFD25A" stroke="$INK" stroke-width="2.5" stroke-linejoin="round"/>
EOF

icon kmail '#6366F1' <<EOF
  <g $G>
    <rect x="15" y="20" width="32" height="22" rx="3" fill="#fff"/>
    <path d="M16 21.5 L31 33 L46 21.5" fill="none"/>
  </g>
EOF

icon kontact '#10B981' <<EOF
  <g $G>
    <circle cx="31" cy="24.5" r="6" fill="#fff"/>
    <path fill="#fff" d="M19 44 Q19 33 31 33 Q43 33 43 44 Z"/>
  </g>
EOF

icon kaddressbook '#84CC16' <<EOF
  <g $G>
    <rect x="18" y="15" width="26" height="32" rx="3" fill="#fff"/>
    <path d="M23.5 15 L23.5 47" fill="none" stroke-width="2.5"/>
    <circle cx="34" cy="27" r="3.6" fill="$INK" stroke="none"/>
    <path fill="$INK" stroke="none" d="M28 38.5 Q28 32.5 34 32.5 Q40 32.5 40 38.5 Z"/>
  </g>
EOF

icon sieveeditor '#A855F7' <<EOF
  <g $G>
    <path fill="#fff" d="M15.5 18 L46.5 18 L35 31.5 L35 44 L27 40 L27 31.5 Z"/>
  </g>
EOF

icon tools-report-bug '#EF4444' <<EOF
  <g $G>
    <path d="M22 28 L17 25 M22 35 L16 35 M22 42 L17 45 M40 28 L45 25 M40 35 L46 35 M40 42 L45 45 M28 18 L26 14.5 M34 18 L36 14.5" fill="none" stroke-width="2.6"/>
    <circle cx="31" cy="22" r="5.5" fill="#fff"/>
    <ellipse cx="31" cy="35" rx="9.5" ry="11" fill="#fff"/>
    <path d="M31 25 L31 45.5" fill="none" stroke-width="2.4"/>
  </g>
EOF

# Debian: espiral generada en coordenadas polares.
SWIRL=$(LC_ALL=C awk 'BEGIN{pi=atan2(0,-1); n=60; for(i=0;i<=n;i++){th=i/n*3.4*pi; r=3+th*1.15; t=th-pi/2;
  printf "%s%.2f %.2f ", (i==0?"M":"L"), 31-r*cos(t), 31+r*sin(t)} }')
icon debian-reference '#F8F8F8' <<EOF
  <g fill="none" stroke-linecap="round" stroke-linejoin="round">
    <path d="$SWIRL" stroke="$INK" stroke-width="8"/>
    <path d="$SWIRL" stroke="#D70A53" stroke-width="4"/>
  </g>
EOF

# =====================================================================
# PLACES: carpetas y lugares. Sin base cuadrada: la silueta de la carpeta
# lleva el borde negro y la sombra solida. El emblema va en la solapa frontal.
# =====================================================================
DIR=places

FOLDER_BACK='M10 17 Q10 12 15 12 L25 12 L29.5 17 L49 17 Q54 17 54 22 L54 47 Q54 52 49 52 L15 52 Q10 52 10 47 Z'
FOLDER_FRONT='M9 28 Q9 23 14 23 L50 23 Q55 23 55 28 L55 47 Q55 52 50 52 L14 52 Q9 52 9 47 Z'
OPEN_FRONT='M15 26 L56 26 Q59 26 58.3 29 L53.5 49 Q52.8 52 49.8 52 L10 52 Q7 52 7.7 49 L12 29 Q12.7 26 15 26 Z'
BACK_COLOR='#3E8ED0'
FRONT_COLOR='#74BDF2'

# folder_icon <nombre> [frente] ; el emblema (centrado en 32,38.5) llega por stdin
folder_icon() {
  local front="${2:-$FOLDER_FRONT}"
  {
    cat <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">
  <g transform="translate(3 3.5)" fill="$INK"><path d="$FOLDER_BACK"/><path d="$front"/></g>
  <g $G>
    <path fill="$BACK_COLOR" d="$FOLDER_BACK"/>
EOF
    [[ "$front" == "$OPEN_FRONT" ]] && echo "    <path fill=\"#fff\" d=\"M17 30 L19 15 L45 15 L47 30 Z\"/>"
    cat <<EOF
    <path fill="$FRONT_COLOR" d="$front"/>
    <path d="M15 28.5 L26 28.5" stroke="#fff" stroke-opacity=".7" stroke-width="2.5"/>
  </g>
  <g $G>
$(cat)
  </g>
</svg>
EOF
  } > "$DIR/$1.svg"
}

folder_icon folder < /dev/null
alias_icon folder inode-directory

folder_icon folder-open "$OPEN_FRONT" < /dev/null
alias_icon folder-open folder-drag-accept

folder_icon user-home <<EOF
    <path fill="#fff" d="M23.5 38.5 L32 31 L40.5 38.5 L40.5 47 L23.5 47 Z" stroke-width="2.5"/>
    <rect x="30" y="41" width="4" height="6" fill="$INK" stroke="none"/>
EOF
alias_icon user-home folder-home

folder_icon user-desktop <<EOF
    <rect x="22.5" y="30.5" width="19" height="12.5" rx="2" fill="#fff" stroke-width="2.5"/>
    <path d="M32 43 L32 46 M27.5 46.5 L36.5 46.5" fill="none" stroke-width="2.5"/>
EOF
alias_icon user-desktop folder-desktop

folder_icon folder-documents <<EOF
    <path fill="#fff" d="M26 30 L35 30 L39 34 L39 47 L26 47 Z" stroke-width="2.5"/>
    <path d="M29 37.5 L36 37.5 M29 41.5 L36 41.5" fill="none" stroke-width="2.2"/>
EOF
alias_icon folder-documents folder-document

folder_icon folder-download <<EOF
    <path d="M32 30 L32 42.5 M26.5 37.5 L32 43 L37.5 37.5" fill="none" stroke-width="3.5"/>
    <path d="M25 47 L39 47" fill="none" stroke-width="3.5"/>
EOF
alias_icon folder-download folder-downloads

folder_icon folder-music <<EOF
    <circle cx="29.5" cy="43.5" r="3.6" fill="$INK" stroke="none"/>
    <path d="M32.6 43.5 L32.6 31 L39 33.8" fill="none" stroke-width="3"/>
EOF
alias_icon folder-music folder-sound

folder_icon folder-pictures <<EOF
    <rect x="22.5" y="31" width="19" height="15" rx="2" fill="#fff" stroke-width="2.5"/>
    <path fill="$INK" stroke="none" d="M24 44.5 L29.3 38 L33 41.8 L35.6 39.2 L40 44.5 Z"/>
    <circle cx="36.8" cy="34.8" r="1.9" fill="$INK" stroke="none"/>
EOF
alias_icon folder-pictures folder-images folder-image

folder_icon folder-videos <<EOF
    <rect x="22.5" y="31" width="19" height="15" rx="2" fill="#fff" stroke-width="2.5"/>
    <path fill="$INK" stroke-width="1.5" d="M29.5 34.5 L36.5 38.5 L29.5 42.5 Z"/>
EOF
alias_icon folder-videos folder-video

# Papelera: bote propio con la misma sombra solida.
TRASH_BODY='M18 23 L46 23 L43.2 53 Q43 55.5 40.5 55.5 L23.5 55.5 Q21 55.5 20.8 53 Z'
trash_icon() { # trash_icon <nombre> <tapa-transform> <extra>
  cat > "$DIR/$1.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">
  <g transform="translate(3 3.5)" fill="$INK">
    <path d="$TRASH_BODY"/>
    <rect x="14" y="16" width="36" height="7.5" rx="3" transform="$2"/>
  </g>
  <g $G>
$3
    <path fill="#CFD8E3" d="$TRASH_BODY"/>
    <path d="M27 29.5 L27.7 49 M32 29.5 L32 49 M37 29.5 L36.3 49" fill="none" stroke-width="2.5"/>
    <g transform="$2">
      <path d="M27 16 L27 13 Q27 11 29 11 L35 11 Q37 11 37 13 L37 16" fill="none"/>
      <rect x="14" y="16" width="36" height="7.5" rx="3" fill="#E8EEF5"/>
    </g>
  </g>
</svg>
EOF
}
trash_icon user-trash 'rotate(0)' ''
trash_icon user-trash-full 'rotate(-16 14 23.5) translate(0 -1)' \
  '    <path fill="#fff" d="M24 24 L26 12.5 L35 14 L33.5 24 Z"/>
    <circle cx="40" cy="19.5" r="5" fill="#fff"/>'
alias_icon user-trash trashcan_empty
alias_icon user-trash-full trashcan_full

# ---------- Carpetas P2 ----------
folder_icon folder-templates <<EOF
    <rect x="23" y="31" width="18" height="15" rx="2" fill="#fff" stroke-width="2.5"/>
    <path d="M23 35.5 L41 35.5 M30 35.5 L30 46" fill="none" stroke-width="2.2"/>
EOF

folder_icon folder-publicshare <<EOF
    <path d="M26 38.5 L37.5 32.5 M26 38.5 L37.5 44.5" fill="none" stroke-width="2.5"/>
    <circle cx="26" cy="38.5" r="2.8" fill="$INK" stroke="none"/>
    <circle cx="37.5" cy="32.5" r="2.8" fill="$INK" stroke="none"/>
    <circle cx="37.5" cy="44.5" r="2.8" fill="$INK" stroke="none"/>
EOF
alias_icon folder-publicshare folder-public

folder_icon folder-remote <<EOF
    <circle cx="32" cy="38.5" r="7.5" fill="#fff" stroke-width="2.5"/>
    <ellipse cx="32" cy="38.5" rx="3.2" ry="7.5" fill="none" stroke-width="2"/>
    <path d="M24.5 38.5 L39.5 38.5" fill="none" stroke-width="2"/>
EOF

folder_icon folder-cloud <<EOF
    <path fill="#fff" stroke-width="2.5" d="M26 44.5 Q22 44.5 22 41 Q22 37.5 25.5 37.5 Q26.5 32.5 31.5 32.5 Q36 32.5 37.5 36.5 Q42 36.5 42 40.5 Q42 44.5 38 44.5 Z"/>
EOF

folder_icon folder-development <<EOF
    <path d="M27 34 L23 38.5 L27 43 M37 34 L41 38.5 L37 43 M33.5 32.5 L30.5 44.5" fill="none" stroke-width="2.8"/>
EOF
alias_icon folder-development folder-projects folder-code folder-script

folder_icon folder-git <<EOF
    <path d="M27 32.5 L27 44.5 M37 36.5 Q37 41 27 41.5" fill="none" stroke-width="2.5"/>
    <circle cx="27" cy="32.5" r="2.7" fill="$INK" stroke="none"/>
    <circle cx="27" cy="44.5" r="2.7" fill="$INK" stroke="none"/>
    <circle cx="37" cy="35.5" r="2.7" fill="$INK" stroke="none"/>
EOF

folder_icon folder-github <<EOF
    <circle cx="32" cy="38.5" r="8" fill="$INK" stroke="none"/>
    <path fill="#fff" stroke="none" d="M28 37 L28 33.5 L30.5 35.3 Q32 35 33.5 35.3 L36 33.5 L36 37 Q37.5 38.5 37 40.5 Q36 43 32 43 Q28 43 27 40.5 Q26.5 38.5 28 37 Z"/>
EOF

folder_icon folder-games <<EOF
    <path fill="#fff" stroke-width="2.5" d="M24 35 Q24.5 33 26.5 33 L37.5 33 Q39.5 33 40 35 L41.5 42 Q42 45 39.5 45 Q38 45 36.5 42.5 L27.5 42.5 Q26 45 24.5 45 Q22 45 22.5 42 Z"/>
    <path d="M27.2 36.3 L27.2 40.3 M25.2 38.3 L29.2 38.3" fill="none" stroke-width="1.8"/>
    <circle cx="36" cy="37.2" r="1.2" fill="$INK" stroke="none"/>
    <circle cx="38" cy="39.4" r="1.2" fill="$INK" stroke="none"/>
EOF
alias_icon folder-games folder-gamepad

folder_icon folder-recent <<EOF
    <circle cx="32" cy="38.5" r="7.5" fill="#fff" stroke-width="2.5"/>
    <path d="M32 34.3 L32 38.5 L35 40.5" fill="none" stroke-width="2.5"/>
EOF
alias_icon folder-recent folder-open-recent

folder_icon folder-root <<EOF
    <path d="M28.5 37 L28.5 34.5 Q28.5 31 32 31 Q35.5 31 35.5 34.5 L35.5 37" fill="none" stroke-width="2.5"/>
    <rect x="26" y="37" width="12" height="9.5" rx="2" fill="#fff" stroke-width="2.5"/>
EOF
alias_icon folder-root folder-locked

folder_icon network-workgroup <<EOF
    <path d="M32 36 L32 38.5 M26 41 L26 38.5 L38 38.5 L38 41" fill="none" stroke-width="2"/>
    <rect x="29" y="31" width="6" height="5" rx="1" fill="#fff" stroke-width="2"/>
    <rect x="23" y="41" width="6" height="5" rx="1" fill="#fff" stroke-width="2"/>
    <rect x="35" y="41" width="6" height="5" rx="1" fill="#fff" stroke-width="2"/>
EOF
alias_icon network-workgroup folder-network

folder_icon bookmarks <<EOF
    <path fill="#fff" stroke-width="2.5" d="M27 31 L37 31 L37 46 L32 42 L27 46 Z"/>
EOF
alias_icon bookmarks folder-favorites user-bookmarks

# =====================================================================
# MIMETYPES: tipos de archivo. Hoja con esquina doblada + sombra solida.
# Los formatos concretos llevan una etiqueta de color con el nombre (texto
# convertido a trazos con tools/textpath.py); las familias llevan un dibujo.
# =====================================================================
DIR=mimetypes

PAGE_D='M17 6 L40 6 L51 17 L51 55 Q51 58 48 58 L17 58 Q14 58 14 55 L14 9 Q14 6 17 6 Z'
FOLD_D='M40 6 L40 14 Q40 17 43 17 L51 17 Z'
BAND='x="9" y="36" width="36" height="14" rx="3.5"'

# mime_page <nombre> <color-hoja> <con-etiqueta:0|1> ; contenido por stdin
mime_page() {
  local band_shadow=""
  [[ "$3" == 1 ]] && band_shadow="<rect $BAND/>"
  cat > "$DIR/$1.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">
  <g transform="translate(3 3.5)" fill="$INK"><path d="$PAGE_D"/>$band_shadow</g>
  <g $G>
    <path fill="$2" d="$PAGE_D"/>
    <path fill="#E3E7EC" d="$FOLD_D"/>
$(cat)
  </g>
</svg>
EOF
}

# mime_label <nombre> <color-etiqueta> <color-texto> <TEXTO>
mime_label() {
  local d; d=$(label_path "$4" 27 43 8 29)
  mime_page "$1" '#fff' 1 <<EOF
    <path d="M20 16 L33 16 M20 21.5 L38 21.5 M20 27 L35 27" fill="none" stroke="#C5CDD6" stroke-width="2.5"/>
    <rect $BAND fill="$2"/>
    <path d="$d" fill="$3" stroke="none"/>
EOF
}

# mime_glyph <nombre> [color-hoja] ; dibujo (centrado en 32,34) por stdin
mime_glyph() { mime_page "$1" "${2:-#fff}" 0; }

# --- Formatos con etiqueta ---
mime_label application-pdf '#E5252A' '#fff' PDF
mime_label text-x-python '#3776AB' '#FFD43B' PY
alias_icon text-x-python text-x-python3 application-x-python-bytecode
mime_label text-javascript '#F7DF1E' "$INK" JS
alias_icon text-javascript application-javascript application-x-javascript
mime_label text-x-typescript '#3178C6' '#fff' TS
alias_icon text-x-typescript application-x-typescript text-vnd.trolltech.linguist
mime_label text-html '#E34F26' '#fff' HTML
alias_icon text-html application-xhtml+xml
mime_label text-css '#1572B6' '#fff' CSS
mime_label application-json '#FFB13B' "$INK" JSON
mime_label text-markdown '#5C6475' '#fff' MD
alias_icon text-markdown text-x-markdown
mime_label application-x-shellscript '#2E3440' '#A3E635' SH
alias_icon application-x-shellscript text-x-script application-x-sh text-x-sh
mime_label application-sql '#00758F' '#fff' SQL
alias_icon application-sql text-x-sql
mime_label text-rust '#DEA584' "$INK" RS
alias_icon text-rust text-x-rust
mime_label text-x-csrc '#5C6BC0' '#fff' C
mime_label text-x-chdr '#7986CB' '#fff' H
mime_label text-x-c++src '#00599C' '#fff' 'C++'
alias_icon text-x-c++src text-x-cpp
mime_label text-x-java '#E76F00' '#fff' JAVA
alias_icon text-x-java text-x-java-source
mime_label application-yaml '#CB171E' '#fff' YML
alias_icon application-yaml application-x-yaml text-x-yaml
mime_label application-vnd.debian.binary-package '#A80030' '#fff' DEB
alias_icon application-vnd.debian.binary-package application-x-deb
mime_label application-x-cd-image '#7E57C2' '#fff' ISO
alias_icon application-x-cd-image application-vnd.efi.iso application-x-iso9660-image
mime_label application-x-msdownload '#6C7A89' '#fff' EXE
alias_icon application-x-msdownload application-x-ms-dos-executable

# --- Familias con dibujo ---
mime_glyph text-x-generic <<EOF
    <path d="M21 25 L43 25 M21 31 L43 31 M21 37 L43 37 M21 43 L35 43" fill="none" stroke-width="2.6"/>
EOF
alias_icon text-x-generic text-plain

mime_glyph image-x-generic <<EOF
    <rect x="20" y="25" width="24" height="19" rx="2.5" fill="#CDEBFF" stroke-width="2.5"/>
    <path fill="#5DB346" stroke-width="2.2" d="M21.5 42.5 L28.5 34 L33 38.5 L36 35.5 L42.5 42.5 Z"/>
    <circle cx="38" cy="30" r="2.4" fill="#FFD25A" stroke-width="2"/>
EOF

mime_glyph video-x-generic <<EOF
    <rect x="20" y="25" width="24" height="19" rx="2.5" fill="#FF8A80" stroke-width="2.5"/>
    <path fill="#fff" stroke-width="2.2" d="M29 30 L36.5 34.5 L29 39 Z"/>
EOF

mime_glyph audio-x-generic <<EOF
    <circle cx="32" cy="34.5" r="10.5" fill="#B9A9F7" stroke-width="2.5"/>
    <circle cx="29.5" cy="38.5" r="3.2" fill="$INK" stroke="none"/>
    <path d="M32.3 38.5 L32.3 28 L37.5 30.2" fill="none" stroke-width="2.6"/>
EOF

mime_glyph application-x-archive '#F2CF8D' <<EOF
    <path d="M32 7.5 L32 31" fill="none" stroke-width="4" stroke-dasharray="2.4 2" stroke-linecap="butt"/>
    <rect x="28.5" y="30.5" width="7" height="10" rx="2" fill="#A3B65A" stroke-width="2.5"/>
EOF
alias_icon application-x-archive application-zip application-x-compressed-tar application-x-7z-compressed \
  application-x-rar application-vnd.rar application-x-tar application-x-xz-compressed-tar application-gzip

mime_glyph application-x-executable <<EOF
    <g transform="translate(32 34) scale(0.62) translate(-31 -31)">
      <path fill="#94A3B8" stroke-width="4" d="$GEAR"/>
      <circle cx="31" cy="31" r="4.8" fill="#fff" stroke-width="4"/>
    </g>
EOF
alias_icon application-x-executable application-x-sharedlib application-x-object

mime_glyph x-office-document <<EOF
    <rect x="20" y="22" width="24" height="24" rx="2.5" fill="#3E8FE0" stroke-width="2.5"/>
    <path d="M24.5 28.5 L39.5 28.5 M24.5 33.5 L39.5 33.5 M24.5 38.5 L34 38.5" fill="none" stroke="#fff" stroke-width="2.4"/>
EOF

mime_glyph x-office-spreadsheet <<EOF
    <rect x="20" y="23" width="24" height="22" rx="2.5" fill="#CFF2D6" stroke-width="2.5"/>
    <path d="M20 30.3 L44 30.3 M20 37.6 L44 37.6 M28 23 L28 45 M36 23 L36 45" fill="none" stroke-width="2"/>
EOF

mime_glyph x-office-presentation <<EOF
    <rect x="19.5" y="24" width="25" height="16" rx="2.5" fill="#F06A2A" stroke-width="2.5"/>
    <path d="M32 40 L32 45 M27 46 L37 46" fill="none" stroke-width="2.5"/>
EOF

FONT_AA=$(label_path Aa 32 34.5 13 22)
mime_glyph font-x-generic <<EOF
    <path d="$FONT_AA" fill="$INK" stroke="none"/>
EOF

QMARK=$(label_path "?" 32 35 26 24)
mime_glyph unknown <<EOF
    <path d="$QMARK" fill="$INK" stroke="none"/>
EOF
alias_icon unknown application-octet-stream

# Alias masivos: todo nombre de Papirus de estas familias que no dibujamos apunta
# a nuestro icono generico (si no, Papirus ganaria por tener el nombre exacto).
PAPIRUS_MIME="$HOME/.local/share/icons/Papirus/64x64/mimetypes"
if [[ -d "$PAPIRUS_MIME" ]]; then
  for f in "$PAPIRUS_MIME"/*.svg; do
    n=$(basename "$f" .svg)
    [[ -e "$DIR/$n.svg" || -L "$DIR/$n.svg" ]] && continue
    case "$n" in
      image-*) t=image-x-generic ;;
      video-*) t=video-x-generic ;;
      audio-*) t=audio-x-generic ;;
      *opendocument.text*|*msword*|*wordprocessingml*|*-rtf|x-office-document-*) t=x-office-document ;;
      *spreadsheet*|*ms-excel*|text-csv|x-office-spreadsheet-*) t=x-office-spreadsheet ;;
      *presentation*|*powerpoint*) t=x-office-presentation ;;
      *-zip|*-zip-*|*-rar|*-7z*|*compressed*|*-tar|*-bzip*|*-lzma*|*-zstd*|*-archive) t=application-x-archive ;;
      font-*|application-x-font-*) t=font-x-generic ;;
      text-*) t=text-x-generic ;;
      *) continue ;;
    esac
    alias_icon "$t" "$n"
  done
else
  echo "Aviso: no encontre Papirus en $PAPIRUS_MIME; sin alias masivos" >&2
fi

# shellcheck source=sections/devices.sh
source "$ROOT/sections/devices.sh"
# shellcheck source=sections/plasma-apps.sh
source "$ROOT/sections/plasma-apps.sh"
# shellcheck source=sections/categories.sh
source "$ROOT/sections/categories.sh"
# shellcheck source=sections/thirdparty-p1.sh
source "$ROOT/sections/thirdparty-p1.sh"
# shellcheck source=sections/thirdparty-p2-dev.sh
source "$ROOT/sections/thirdparty-p2-dev.sh"
# shellcheck source=sections/thirdparty-p2-apps.sh
source "$ROOT/sections/thirdparty-p2-apps.sh"
# shellcheck source=sections/thirdparty-p3.sh
source "$ROOT/sections/thirdparty-p3.sh"

# Lista para preview.html (solo archivos reales, sin alias).
{
  printf 'var icons=['
  find apps places mimetypes devices categories -type f -name '*.svg' | sort | sed "s/\.svg$//; s/.*/'&'/" | paste -sd,
  printf '];\n'
} > ../icons.js
echo "$(find apps places mimetypes devices categories -type f | wc -l) iconos + $(find apps places mimetypes devices categories -type l | wc -l) alias"
