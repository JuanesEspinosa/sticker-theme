# shellcheck shell=bash
# Apps base de Plasma (seccion 2 del plan). Base cuadrada de `icon`, glifo centrado en 31,31.
# Se carga desde build.sh (usa INK, G, icon, alias_icon).
DIR=apps

# P1
# Kate: hoja de codigo con lineas de sintaxis de colores.
icon kate '#7C5CD6' <<EOF
  <g $G>
    <rect x="15" y="15" width="32" height="32" rx="4" fill="#2A2D3A"/>
    <g stroke-width="3">
      <path d="M20.5 22 L28 22 M31 22 L36 22" fill="none" stroke="#F472B6"/>
      <path d="M24 28 L33 28" fill="none" stroke="#A3E635"/>
      <path d="M24 34 L29 34 M32 34 L41 34" fill="none" stroke="#60A5FA"/>
      <path d="M20.5 40 L26 40" fill="none" stroke="#FBBF24"/>
    </g>
  </g>
EOF
alias_icon kate org.kde.kate kate2

# KWrite: hoja con lapiz.
icon kwrite '#F4A261' <<EOF
  <g $G>
    <path fill="#fff" d="M17 14 L33 14 L40 21 L40 48 L17 48 Z"/>
    <path d="M22 25 L32 25 M22 31 L30 31 M22 37 L27 37" fill="none" stroke="#9AA6B5" stroke-width="2.5"/>
    <path fill="#FFD166" d="M45.5 26 L49.5 30 L35 44.5 L29.5 46 L31 40.5 Z"/>
    <path d="M42.5 29 L46.5 33" fill="none" stroke-width="2.5"/>
  </g>
EOF
alias_icon kwrite accessories-text-editor org.kde.kwrite

# Monitor del sistema: velocimetro.
icon utilities-system-monitor '#2A9D8F' <<EOF
  <g $G>
    <path fill="#fff" d="M13.5 40 A17.5 17.5 0 0 1 48.5 40 Z"/>
    <path d="M18.5 36 A12.5 12.5 0 0 1 22 28" fill="none" stroke="#7BE07B" stroke-width="3.5" stroke-linecap="butt"/>
    <path d="M24 26.2 A12.5 12.5 0 0 1 38 26.2" fill="none" stroke="#FBBF24" stroke-width="3.5" stroke-linecap="butt"/>
    <path d="M40 28 A12.5 12.5 0 0 1 43.5 36" fill="none" stroke="#F87171" stroke-width="3.5" stroke-linecap="butt"/>
    <path d="M31 40 L39 29" fill="none" stroke-width="3.5"/>
    <circle cx="31" cy="40" r="3.2" fill="$INK" stroke="none"/>
    <path d="M13.5 45.5 L48.5 45.5" fill="none"/>
  </g>
EOF
alias_icon utilities-system-monitor org.kde.plasma-systemmonitor plasma-systemmonitor ksysguard \
  org.kde.ksysguard

# KCalc: calculadora.
icon accessories-calculator '#FB8500' <<EOF
  <g $G>
    <rect x="18" y="13" width="26" height="36" rx="4" fill="#fff"/>
    <rect x="22" y="17.5" width="18" height="8" rx="1.5" fill="#2A2D3A" stroke-width="2.5"/>
$(for y in 31 38; do for x in 22.5 29.5 36.5; do
    echo "    <rect x=\"$x\" y=\"$y\" width=\"4\" height=\"4\" rx=\"1\" fill=\"$INK\" stroke=\"none\"/>"
  done; done)
    <rect x="36.5" y="38" width="4" height="7" rx="1" fill="#FB8500" stroke="none"/>
    <rect x="22.5" y="43" width="11" height="2.5" rx="1" fill="$INK" stroke="none"/>
  </g>
EOF
alias_icon accessories-calculator kcalc org.kde.kcalc

# Centro de informacion: "i" en circulo.
icon hwinfo '#4361EE' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="16" fill="#fff"/>
    <circle cx="31" cy="23" r="2.8" fill="$INK" stroke="none"/>
    <path d="M27.5 29 L31.5 29 L31.5 39.5 M27.5 39.5 L35 39.5" fill="none" stroke-width="3.5"/>
  </g>
EOF
alias_icon hwinfo kinfocenter org.kde.kinfocenter yast-hwinfo

# P2
# Elisa: disco con nota musical.
icon elisa '#FF7043' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="16.5" fill="#2A2D3A"/>
    <circle cx="31" cy="31" r="10" fill="none" stroke="#fff" stroke-opacity=".25" stroke-width="2"/>
    <circle cx="27.5" cy="37" r="4" fill="#fff" stroke-width="2.5"/>
    <path d="M31.5 37 L31.5 22 L38.5 25" fill="none" stroke="#fff" stroke-width="3"/>
  </g>
EOF
alias_icon elisa org.kde.elisa

# Haruna: tira de pelicula con boton de play.
icon haruna '#E63946' <<EOF
  <g $G>
    <rect x="13" y="18" width="36" height="26" rx="3" fill="#2A2D3A"/>
    <g fill="#fff" stroke="none">
      <rect x="16" y="21" width="3" height="3" rx=".8"/><rect x="16" y="29.5" width="3" height="3" rx=".8"/>
      <rect x="16" y="38" width="3" height="3" rx=".8"/><rect x="43" y="21" width="3" height="3" rx=".8"/>
      <rect x="43" y="29.5" width="3" height="3" rx=".8"/><rect x="43" y="38" width="3" height="3" rx=".8"/>
    </g>
    <path fill="#fff" stroke-width="2.5" d="M27 24.5 L37 31 L27 37.5 Z"/>
  </g>
EOF
alias_icon haruna org.kde.haruna

# KDE Connect: celular con ondas de enlace.
icon kdeconnect '#2EC4B6' <<EOF
  <g $G>
    <rect x="15" y="14" width="18" height="33" rx="4" fill="#2A2D3A"/>
    <rect x="18.5" y="18.5" width="11" height="22" rx="1.5" fill="#74BDF2" stroke-width="2"/>
    <path d="M38 25 Q42 31 38 37 M43 21 Q49.5 31 43 41" fill="none" stroke="#fff" stroke-width="3"/>
  </g>
EOF
alias_icon kdeconnect preferences-kde-connect org.kde.kdeconnect.app org.kde.kdeconnect

# KWalletManager: billetera con broche.
icon kwalletmanager '#6A4C93' <<EOF
  <g $G>
    <path fill="#C98B4A" d="M17 20 L39 15.5 L41 22 Z"/>
    <rect x="13" y="21" width="35" height="25" rx="4" fill="#E9A85B"/>
    <path fill="#C98B4A" d="M35 28 L48 28 L48 39 L35 39 Q31.5 39 31.5 35.5 L31.5 31.5 Q31.5 28 35 28 Z"/>
    <circle cx="37.5" cy="33.5" r="2.2" fill="#FFD166" stroke-width="2"/>
  </g>
EOF
alias_icon kwalletmanager org.kde.kwalletmanager5 org.kde.kwalletmanager

# Filelight: grafico de anillos (sunburst).
icon filelight '#264653' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="17" fill="#fff"/>
    <g fill="none" stroke-linecap="butt" transform="rotate(-90 31 31)">
      <circle cx="31" cy="31" r="12.5" stroke="#E76F51" stroke-width="6" stroke-dasharray="30 48.6"/>
      <circle cx="31" cy="31" r="12.5" stroke="#E9C46A" stroke-width="6" stroke-dasharray="0 30 22 26.6"/>
      <circle cx="31" cy="31" r="12.5" stroke="#2A9D8F" stroke-width="6" stroke-dasharray="0 52 26.6 0"/>
    </g>
    <circle cx="31" cy="31" r="17" fill="none"/>
    <circle cx="31" cy="31" r="8" fill="#fff"/>
    <path d="M31 14 L31 23 M42.5 43.6 L36.4 36.9 M16.5 39.9 L24.2 35.2" fill="none" stroke-width="2.5"/>
  </g>
EOF
alias_icon filelight org.kde.filelight

# Kdenlive: claqueta.
icon kdenlive '#527FFF' <<EOF
  <g $G>
    <rect x="14" y="27" width="34" height="20" rx="2.5" fill="#2A2D3A"/>
    <path fill="#fff" d="M13.5 20 L45 14 L46.5 21 L15 27 Z"/>
    <path d="M21 18.6 L25.5 25 M29 17 L33.5 23.5 M37 15.5 L41.5 22" fill="none" stroke-width="3" stroke-linecap="butt"/>
    <path d="M14 33 L48 33" fill="none" stroke-width="2.5"/>
    <path d="M19.5 39.5 L30 39.5" fill="none" stroke="#fff" stroke-opacity=".6" stroke-width="2.5"/>
  </g>
EOF
alias_icon kdenlive org.kde.kdenlive

# Krita: pincel con trazo de pintura.
icon krita '#E85D75' <<EOF
  <g $G>
    <path d="M14 44 Q20 36 27 40 Q33 44 38 38" fill="none" stroke-width="9"/>
    <path d="M14 44 Q20 36 27 40 Q33 44 38 38" fill="none" stroke="#FFD166" stroke-width="3.5"/>
    <path fill="#fff" d="M44 13 L49 18 L36 33.5 L30 28 Z"/>
    <path fill="#8E6FD8" d="M30 28 L36 33.5 Q34 39 28 38.5 Q26 37 24.5 36 Q28 33 30 28 Z"/>
  </g>
EOF
alias_icon krita org.kde.krita
