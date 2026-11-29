# shellcheck shell=bash
# Apps de terceros P2: gaming, diseno y productividad (seccion 3 del plan). Reinterpretaciones
# sticker, no copias del logo. Base cuadrada de `icon`, glifo centrado en 31,31.
# Se carga desde build.sh (usa INK, G, icon, alias_icon, label_path).
DIR=apps

# Gaming
LUTRIS_TEXT=$(label_path L 31.5 31 15 18)
icon lutris '#FF9F1C' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="16.5" fill="#fff"/>
    <path d="$LUTRIS_TEXT" fill="#E8590C" stroke="none"/>
  </g>
EOF
alias_icon lutris net.lutris.Lutris

icon heroic '#0EA5E9' <<EOF
  <g $G>
    <path fill="#fff" d="M31 13 L46 18.5 L46 30 Q46 42 31 49 Q16 42 16 30 L16 18.5 Z"/>
    <path fill="#0EA5E9" stroke-width="2.5" d="M23 25 L31 36 L39 25 L39 30 L31 41 L23 30 Z"/>
  </g>
EOF
alias_icon heroic com.heroicgameslauncher.hgl appimagekit-heroic heroic-games-launcher

icon com.usebottles.bottles '#3584E4' <<EOF
  <g $G>
    <path fill="#fff" d="M27 13 L35 13 L35 22 Q42 25 42 33 L42 45 Q42 48 39 48 L23 48 Q20 48 20 45 L20 33 Q20 25 27 22 Z"/>
    <path fill="#C0392B" d="M20.5 34 L41.5 34 L41.5 45 Q41.5 47.5 39 47.5 L23 47.5 Q20.5 47.5 20.5 45 Z" stroke="none"/>
    <path d="M20 34 L42 34" fill="none" stroke-width="2.5"/>
    <path d="M27 17 L35 17" fill="none" stroke-width="2.5"/>
  </g>
EOF
alias_icon com.usebottles.bottles bottles usebottles

icon protonup-qt '#8E44AD' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="16.5" fill="#fff"/>
    <path d="M31 41 L31 21 M23 28.5 L31 20.5 L39 28.5" fill="none" stroke="#8E44AD" stroke-width="4.5"/>
  </g>
EOF
alias_icon protonup-qt net.davidotek.pupgui2 protonplus com.vysp3r.ProtonPlus

icon org.prismlauncher.PrismLauncher '#5E35B1' <<EOF
  <g $G>
    <path fill="#8BD95C" d="M31 13 L31 33 L14 43 Z"/>
    <path fill="#4DA0E0" d="M31 13 L48 43 L31 33 Z"/>
    <path fill="#FFD166" d="M14 43 L31 33 L48 43 Z"/>
  </g>
EOF
alias_icon org.prismlauncher.PrismLauncher prismlauncher prism-launcher

# Invasor pixelado (11x8) para RetroArch.
INVADER=(
  "..X.....X.."
  "...X...X..."
  "..XXXXXXX.."
  ".XX.XXX.XX."
  "XXXXXXXXXXX"
  "X.XXXXXXX.X"
  "X.X.....X.X"
  "...XX.XX..."
)
invader_rects() {
  local row col line
  for row in "${!INVADER[@]}"; do
    line=${INVADER[$row]}
    for ((col = 0; col < ${#line}; col++)); do
      [[ ${line:col:1} == X ]] || continue
      echo "<rect x=\"$((14 + col * 3))\" y=\"$((19 + row * 3))\" width=\"3.2\" height=\"3.2\"/>"
    done
  done
}
icon retroarch '#E53935' <<EOF
  <g transform="translate(1.2 1.4)" fill="$INK">$(invader_rects)</g>
  <g fill="#fff">$(invader_rects)</g>
EOF
alias_icon retroarch org.libretro.RetroArch com.libretro.RetroArch appimagekit-retroarch

# Diseno
icon inkscape '#E9EDF2' <<EOF
  <g $G>
    <path fill="$INK" d="M31 13 L47 36 Q48 38 45.5 38 L38 38 Q36 38 36 40 L36 42 Q36 44 34 44 Q32 44 32 42 L32 41 Q32 39 30 39 L17 39 Q14 39 15.5 36.5 Z"/>
    <path fill="#fff" stroke="none" d="M31 18 L36.5 26 L33 25 L31 28 L28.5 25 L25.5 26 Z"/>
    <circle cx="26" cy="46" r="2.2" fill="$INK" stroke="none"/>
  </g>
EOF
alias_icon inkscape org.inkscape.Inkscape inkscape-logo

icon blender '#F5792A' <<EOF
  <g $G>
    <path fill="#fff" d="M13 30 L26 21 L19 21 L24 16 L33 16 Q46 17 47.5 30 Q48 44 34 46 Q22 47 19 36 Z"/>
    <circle cx="33.5" cy="31.5" r="8.5" fill="#F5792A"/>
    <circle cx="33.5" cy="31.5" r="4" fill="#265787" stroke-width="2.2"/>
  </g>
EOF
alias_icon blender Blender org.blender.Blender

icon figma '#3A3F4B' <<EOF
  <g $G>
    <path fill="#F24E1E" d="M31 14 L25.5 14 Q20.5 14 20.5 19.5 Q20.5 25 25.5 25 L31 25 Z"/>
    <path fill="#FF7262" d="M31 14 L36.5 14 Q41.5 14 41.5 19.5 Q41.5 25 36.5 25 L31 25 Z"/>
    <path fill="#A259FF" d="M31 25 L25.5 25 Q20.5 25 20.5 30.5 Q20.5 36 25.5 36 L31 36 Z"/>
    <circle cx="36.5" cy="30.5" r="5.5" fill="#1ABCFE"/>
    <path fill="#0ACF83" d="M31 36 L25.5 36 Q20.5 36 20.5 41.5 Q20.5 47 25.5 47 Q31 47 31 41.5 Z"/>
  </g>
EOF
alias_icon figma figma-linux io.github.Figma_Linux.figma_linux

icon darktable '#455A64' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="16.5" fill="#fff"/>
    <path d="M31 14.5 L35 26 M45.3 22.8 L36.5 31.5 M45.3 39.2 L33.5 36.5 M31 47.5 L27 36 M16.7 39.2 L25.5 30.5 M16.7 22.8 L28.5 25.5" fill="none" stroke-width="2.5"/>
    <circle cx="31" cy="31" r="6.5" fill="#455A64"/>
  </g>
EOF
alias_icon darktable org.darktable.Darktable

# Productividad
icon obsidian '#7C3AED' <<EOF
  <g $G>
    <path fill="#C4B5FD" d="M27 13 L40 19 L44 34 L33 48 L20 41 L18 26 Z"/>
    <path fill="#fff" stroke-width="2.2" d="M27 13 L18 26 L28 30 Z"/>
    <path fill="#8B5CF6" stroke-width="2.2" d="M28 30 L44 34 L33 48 Z"/>
  </g>
EOF
alias_icon obsidian md.obsidian.Obsidian appimagekit-obsidian

NOTION_TEXT=$(label_path N 31 31 15 18)
icon notion '#E9EDF2' <<EOF
  <g $G>
    <rect x="15" y="15" width="32" height="32" rx="4" fill="#fff"/>
    <path d="$NOTION_TEXT" fill="$INK" stroke="none"/>
  </g>
EOF
alias_icon notion Notion notion-app notion-app-enhanced

JOPLIN_TEXT=$(label_path J 31 31 15 18)
icon joplin '#1071D3' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="16.5" fill="#fff"/>
    <path d="$JOPLIN_TEXT" fill="#1071D3" stroke="none"/>
  </g>
EOF
alias_icon joplin joplin-desktop net.cozic.joplin_desktop org.joplinapp.joplin appimagekit-joplin

icon bitwarden '#175DDC' <<EOF
  <g $G>
    <path fill="#fff" d="M16 14 L46 14 L46 31 Q46 42 31 49 Q16 42 16 31 Z"/>
    <path fill="#175DDC" stroke="none" d="M31 18 L42 18 L42 31 Q42 39.5 31 45 Z"/>
  </g>
EOF
alias_icon bitwarden com.bitwarden.desktop appimagekit-bitwarden

icon proton-mail '#6D4AFF' <<EOF
  <g $G>
    <rect x="12" y="18" width="38" height="27" rx="4" fill="#fff"/>
    <path fill="#C4B5FD" d="M13 20 L31 34 L49 20 L49 26 L31 39 L13 26 Z" stroke-width="2.5"/>
  </g>
EOF
alias_icon proton-mail protonmail-desktop protonmail-desktop-unofficial ch.protonmail.protonmail-bridge \
  protonmail-bridge ProtonMail_Bridge appimagekit-protonmail-desktop-unofficial me.proton.Mail

icon protonvpn '#6D4AFF' <<EOF
  <g $G>
    <path fill="#fff" d="M14 18 L48 18 L31 46 Z"/>
    <path fill="#C4B5FD" stroke-width="2.5" d="M24 25 L38 25 L31 37 Z"/>
  </g>
EOF
alias_icon protonvpn com.protonvpn.www protonvpn-logo proton-vpn-logo protonvpn-app
