# shellcheck shell=bash
# Apps de terceros P2: desarrollo y terminales (seccion 3 del plan). Reinterpretaciones sticker,
# no copias del logo. Base cuadrada de `icon`, glifo centrado en 31,31.
# Se carga desde build.sh (usa INK, G, icon, alias_icon, label_path).
DIR=apps

# JetBrains: cuadro negro con siglas blancas y barra inferior, sobre el color del producto.
# jb_icon <nombre> <color> <SIGLAS>
jb_icon() {
  local d; d=$(label_path "$3" 29 27.5 8.5 20)
  icon "$1" "$2" <<EOF
  <g $G>
    <rect x="15" y="15" width="32" height="32" rx="2" fill="$INK"/>
    <path d="$d" fill="#fff" stroke="none"/>
    <path d="M20 41 L31 41" fill="none" stroke="#fff" stroke-width="3" stroke-linecap="butt"/>
  </g>
EOF
}

# Desarrollo
icon postman '#FF6C37' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="16.5" fill="#fff"/>
    <g transform="rotate(45 31 31)">
      <path fill="#FF6C37" d="M31 16 Q37 22 37 33 L37 39 L25 39 L25 33 Q25 22 31 16 Z"/>
      <circle cx="31" cy="28" r="3" fill="#fff" stroke-width="2.2"/>
      <path fill="#FFD166" stroke-width="2.2" d="M27 39 L31 46 L35 39 Z"/>
    </g>
  </g>
EOF
alias_icon postman com.getpostman.Postman Postman

icon insomnia '#4000BF' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="16.5" fill="#fff"/>
    <path fill="#7C4DFF" d="M33 20 Q25 22 25 31 Q25 40 34 42 Q27 45 21.5 40 Q17 35 18.5 28 Q21 20 33 20 Z"/>
    <circle cx="38" cy="25" r="1.8" fill="#7C4DFF" stroke="none"/>
    <circle cx="41" cy="33" r="1.3" fill="#7C4DFF" stroke="none"/>
  </g>
EOF
alias_icon insomnia rest.insomnia.Insomnia com.github.manexim.insomnia insomnia-designer

icon github-desktop '#6E40C9' <<EOF
  <g $G>
    <path d="M22 16 L22 46 M22 37 Q22 29 31 28 Q40 27 40 20" fill="none" stroke-width="7"/>
    <path d="M22 16 L22 46 M22 37 Q22 29 31 28 Q40 27 40 20" fill="none" stroke="#fff" stroke-width="2.5"/>
    <circle cx="22" cy="16" r="4.2" fill="#FFD166"/>
    <circle cx="22" cy="46" r="4.2" fill="#fff"/>
    <circle cx="40" cy="19" r="4.2" fill="#06D6A0"/>
  </g>
EOF
alias_icon github-desktop io.github.shiftey.Desktop appimagekit-github-desktop

jb_icon intellij-idea '#FE2857' IJ
alias_icon intellij-idea idea intellij intellij_idea com.jetbrains.IntelliJ-IDEA-Community \
  com.jetbrains.IntelliJ-IDEA-Ultimate intellij-idea-community intellij-idea-ultimate
jb_icon pycharm '#21D789' PC
alias_icon pycharm pycharm-community pycharm-professional pycharm-education pycharmedu \
  com.jetbrains.PyCharm-Community com.jetbrains.PyCharm-Professional
jb_icon webstorm '#07C3F2' WS
alias_icon webstorm com.jetbrains.WebStorm
jb_icon datagrip '#9775F8' DG
alias_icon datagrip com.jetbrains.DataGrip

icon zed '#084CCF' <<EOF
  <g $G>
    <rect x="15" y="15" width="32" height="32" rx="5" fill="#fff"/>
    <path d="M22 23 L40 23 L22 39 L40 39" fill="none" stroke="#084CCF" stroke-width="4"/>
  </g>
EOF
alias_icon zed dev.zed.Zed zed-preview

icon sublime-text '#FF9800' <<EOF
  <g $G fill="#fff">
    <path d="M17 22 L45 14 L45 22 L17 30 Z"/>
    <path d="M17 30 L45 38 L45 30 L17 22 Z" fill="#FFD9A0"/>
    <path d="M17 40 L45 32 L45 40 L17 48 Z"/>
  </g>
EOF
alias_icon sublime-text sublime_text sublime-text-3 sublime-text-2 com.sublimetext.three

icon nvim '#2E7D32' <<EOF
  <g $G>
    <path fill="#4DA0E0" d="M16 19 L22 14 L22 48 L16 43 Z"/>
    <path fill="#fff" d="M22 14 L40 42 L40 48 L22 20 Z"/>
    <path fill="#8BD95C" d="M40 14 L46 19 L46 43 L40 48 Z"/>
  </g>
EOF
alias_icon nvim neovim io.neovim.nvim nvim-qt nvim-gtk gnvim org.daa.NeovimGtk

icon pgadmin4 '#336791' <<EOF
  <g $G>
    <ellipse cx="19" cy="27" rx="6.5" ry="9" fill="#D7E3F0"/>
    <ellipse cx="43" cy="27" rx="6.5" ry="9" fill="#D7E3F0"/>
    <path fill="#fff" d="M31 15 Q42 15 42 27 Q42 34 37 37 L37 44 Q37 48 33 48 Q30 48 30 45 L30 38 Q20 36 20 27 Q20 15 31 15 Z"/>
    <circle cx="26.5" cy="26" r="2" fill="$INK" stroke="none"/>
    <circle cx="36" cy="26" r="2" fill="$INK" stroke="none"/>
  </g>
EOF
alias_icon pgadmin4 pgadmin pgAdmin4 pgadmin3 org.pgadmin.pgadmin4

icon docker-desktop '#1D63ED' <<EOF
  <g $G>
    <g fill="#fff" stroke-width="2.2">
      <rect x="16" y="24" width="6" height="6"/><rect x="23" y="24" width="6" height="6"/>
      <rect x="30" y="24" width="6" height="6"/><rect x="23" y="17" width="6" height="6"/>
      <rect x="30" y="17" width="6" height="6"/>
    </g>
    <path fill="#fff" d="M11 31 L45 31 Q47 27 51 28 Q49 32 46 32 Q42 45 27 45 Q14 45 11 31 Z"/>
    <circle cx="19" cy="37" r="1.6" fill="$INK" stroke="none"/>
  </g>
EOF
alias_icon docker-desktop docker com.docker.docker-desktop

# Terminales
icon Alacritty '#F1A33A' <<EOF
  <g $G>
    <path d="M18 47 L31 15 L44 47 M25 36 L37 36" fill="none" stroke-width="9"/>
    <path d="M18 47 L31 15 L44 47 M25 36 L37 36" fill="none" stroke="#fff" stroke-width="3.5"/>
  </g>
EOF
alias_icon Alacritty alacritty com.alacritty.Alacritty

WEZ_TEXT=$(label_path 'W' 31 32 13 20)
icon org.wezfurlong.wezterm '#4E49EE' <<EOF
  <g $G>
    <rect x="14" y="16" width="34" height="30" rx="4.5" fill="#2A2D3A"/>
    <path d="$WEZ_TEXT" fill="#C4B5FD" stroke="none"/>
  </g>
EOF
alias_icon org.wezfurlong.wezterm wezterm appimagekit-org.wezfurlong.wezterm

GHOST_D='M17 46 L17 28 Q17 14 31 14 Q45 14 45 28 L45 46 L40.5 42.5 L36 46 L31 42.5 L26 46 L21.5 42.5 Z'
icon com.mitchellh.ghostty '#3551F3' <<EOF
  <g $G>
    <path fill="#fff" d="$GHOST_D"/>
    <path d="M23.5 25 L28.5 29.5 L23.5 34 M31 34.5 L38 34.5" fill="none" stroke-width="3"/>
  </g>
EOF
alias_icon com.mitchellh.ghostty ghostty

icon tilix '#5C6BC0' <<EOF
  <g $G>
    <rect x="13" y="15" width="36" height="32" rx="4" fill="#2A2D3A"/>
    <path d="M31 15.5 L31 46.5 M31.5 31 L48.5 31" fill="none" stroke="#fff" stroke-width="2.5"/>
    <path d="M17 21 L20 24 L17 27 M36 21 L39 24 L36 27 M36 37 L39 40 L36 43" fill="none" stroke="#A3E635" stroke-width="2.2"/>
  </g>
EOF
alias_icon tilix com.gexperts.Tilix

icon yakuake '#2A9D8F' <<EOF
  <g $G>
    <path fill="#2A2D3A" d="M12 13 L50 13 L50 31 Q50 34 47 34 L15 34 Q12 34 12 31 Z"/>
    <path d="M17 19 L21 22.5 L17 26 M24 26.5 L30 26.5" fill="none" stroke="#fff" stroke-width="2.5"/>
    <path d="M31 38 L31 48 M26 43.5 L31 48.5 L36 43.5" fill="none" stroke="#fff" stroke-width="3.5"/>
  </g>
EOF
alias_icon yakuake org.kde.yakuake
