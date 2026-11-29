# shellcheck shell=bash
# Categorias del menu (seccion 7 del plan). Base cuadrada de `icon`, glifo blanco centrado en 31,31.
# Kickoff de Plasma 6 pide applications-*-symbolic (ver /usr/share/desktop-directories): esos nombres
# son alias de los stickers de color, por decision del usuario. help-about/preferences-system-symbolic
# no se tocan porque se usan en botones y menus de todo el sistema.
# Se carga desde build.sh (usa INK, G, icon, alias_icon).
DIR=categories

icon applications-internet '#3A86FF' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="16" fill="#fff"/>
    <ellipse cx="31" cy="31" rx="7" ry="16" fill="none" stroke-width="2.5"/>
    <path d="M15 31 L47 31 M17.5 22.5 L44.5 22.5 M17.5 39.5 L44.5 39.5" fill="none" stroke-width="2.5"/>
  </g>
EOF
alias_icon applications-internet applications-internet-symbolic applications-network \
  applications-network-symbolic applications-webbrowsers applications-webapps

icon applications-multimedia '#E63946' <<EOF
  <g $G>
    <rect x="13" y="16" width="36" height="30" rx="5" fill="#fff"/>
    <path fill="$INK" stroke-width="2" d="M19.5 24 L29 31 L19.5 38 Z"/>
    <circle cx="35.5" cy="38" r="3.3" fill="$INK" stroke="none"/>
    <path d="M38.3 38 L38.3 23.5 L43.5 25.5" fill="none" stroke-width="2.8"/>
  </g>
EOF
alias_icon applications-multimedia applications-multimedia-symbolic

icon applications-graphics '#F72585' <<EOF
  <g $G>
    <path fill="#fff" d="M31 14 Q48 14 48 29 Q48 37 41 37 L37 37 Q34 37 34 40 Q34 42 35 43.5 Q36 48 31 48 Q14 48 14 31 Q14 14 31 14 Z"/>
    <circle cx="23" cy="27" r="3" fill="#FFD166" stroke-width="2"/>
    <circle cx="31" cy="21.5" r="3" fill="#06D6A0" stroke-width="2"/>
    <circle cx="39.5" cy="25.5" r="3" fill="#3A86FF" stroke-width="2"/>
    <circle cx="23.5" cy="37" r="3" fill="#F72585" stroke-width="2"/>
  </g>
EOF
alias_icon applications-graphics applications-graphics-symbolic applications-interfacedesign

icon applications-office '#F4A261' <<EOF
  <g $G>
    <path d="M25 21 L25 17.5 Q25 15 27.5 15 L34.5 15 Q37 15 37 17.5 L37 21" fill="none"/>
    <rect x="13" y="21" width="36" height="25" rx="4" fill="#fff"/>
    <path d="M13.5 31 L48.5 31" fill="none" stroke-width="2.5"/>
    <rect x="27.5" y="28" width="7" height="6" rx="1.5" fill="#FFD166" stroke-width="2.5"/>
  </g>
EOF
alias_icon applications-office applications-office-symbolic

icon applications-development '#6C63FF' <<EOF
  <g $G>
    <path d="M23 21 L14.5 31 L23 41 M39 21 L47.5 31 L39 41 M34.5 18.5 L27.5 43.5" fill="none" stroke-width="9"/>
    <path d="M23 21 L14.5 31 L23 41 M39 21 L47.5 31 L39 41" fill="none" stroke="#fff" stroke-width="4"/>
    <path d="M34.5 18.5 L27.5 43.5" fill="none" stroke="#FFD166" stroke-width="4"/>
  </g>
EOF
alias_icon applications-development applications-development-symbolic \
  applications-development-web applications-development-web-symbolic \
  applications-development-translation applications-development-translation-symbolic \
  applications-engineering applications-java applications-haskell

PAD_D='M20 21 L42 21 Q49 21 50.5 30 L51.5 37 Q52.5 44 47 44 Q44 44 41.5 39.5 L40 37 L22 37 L20.5 39.5 Q18 44 15 44 Q9.5 44 10.5 37 L11.5 30 Q13 21 20 21 Z'
icon applications-games '#8AC926' <<EOF
  <g $G>
    <path fill="#fff" d="$PAD_D"/>
    <path d="M20 26.5 L20 33 M16.75 29.75 L23.25 29.75" fill="none" stroke-width="2.8"/>
    <circle cx="39" cy="27.5" r="2.2" fill="#E63946" stroke-width="2"/>
    <circle cx="43.5" cy="32" r="2.2" fill="#3A86FF" stroke-width="2"/>
  </g>
EOF
alias_icon applications-games applications-games-symbolic applications-toys applications-toys-symbolic
for sub in arcade board card children logic strategy; do
  alias_icon applications-games "applications-games-$sub" "applications-games-$sub-symbolic"
done

icon applications-system '#577590' <<EOF
  <g $G>
    <path d="M24 13 L24 17 M31 13 L31 17 M38 13 L38 17 M24 45 L24 49 M31 45 L31 49 M38 45 L38 49 M13 24 L17 24 M13 31 L17 31 M13 38 L17 38 M45 24 L49 24 M45 31 L49 31 M45 38 L49 38" fill="none" stroke-width="7"/>
    <path d="M24 13 L24 17 M31 13 L31 17 M38 13 L38 17 M24 45 L24 49 M31 45 L31 49 M38 45 L38 49 M13 24 L17 24 M13 31 L17 31 M13 38 L17 38 M45 24 L49 24 M45 31 L49 31 M45 38 L49 38" fill="none" stroke="#fff" stroke-width="3"/>
    <rect x="17" y="17" width="28" height="28" rx="4" fill="#fff"/>
    <rect x="24" y="24" width="14" height="14" rx="2" fill="#577590" stroke-width="2.5"/>
  </g>
EOF
alias_icon applications-system applications-system-symbolic

icon applications-utilities '#F9C74F' <<EOF
  <g $G>
    <path fill="#fff" d="M42.5 13.5 Q36 12 32.5 16.5 Q30 20 31.5 24 L15.5 40 Q13.5 42 15.5 44 L18 46.5 Q20 48.5 22 46.5 L38 30.5 Q42 32 45.5 29.5 Q50 26 48.5 19.5 L43 25 L38.5 24 L37.5 19.5 Z"/>
    <circle cx="19.5" cy="42.5" r="1.6" fill="$INK" stroke="none"/>
  </g>
EOF
alias_icon applications-utilities applications-utilities-symbolic applications-accessories

icon applications-education '#277DA1' <<EOF
  <g $G>
    <path fill="#fff" d="M31 15 L50 24 L31 33 L12 24 Z"/>
    <path fill="#fff" d="M20 28.5 L20 37 Q31 44 42 37 L42 28.5 L31 33 Z"/>
    <path d="M46 26 L46 37" fill="none" stroke="#FFD166" stroke-width="2.8"/>
    <circle cx="46" cy="39" r="2.6" fill="#FFD166" stroke-width="2"/>
  </g>
EOF
alias_icon applications-education applications-education-symbolic
for sub in language mathematics miscellaneous; do
  alias_icon applications-education "applications-education-$sub" "applications-education-$sub-symbolic"
done

icon applications-science '#43AA8B' <<EOF
  <g $G>
    <path fill="#fff" d="M26 14 L36 14 M27.5 14 L27.5 25 L16.5 42 Q14.5 46 19 46 L43 46 Q47.5 46 45.5 42 L34.5 25 L34.5 14"/>
    <path fill="#A3E635" d="M21.5 35 L40.5 35 L45.5 42 Q47.5 46 43 46 L19 46 Q14.5 46 16.5 42 Z"/>
    <circle cx="28" cy="40" r="1.8" fill="#fff" stroke="none"/>
    <circle cx="35" cy="41.5" r="1.3" fill="#fff" stroke="none"/>
  </g>
EOF
alias_icon applications-science applications-science-symbolic applications-electronics

icon preferences-desktop '#9B5DE5' <<EOF
  <g $G>
    <path d="M16 21 L46 21 M16 31 L46 31 M16 41 L46 41" fill="none" stroke-width="8"/>
    <path d="M16 21 L46 21 M16 31 L46 31 M16 41 L46 41" fill="none" stroke="#fff" stroke-width="3"/>
    <circle cx="36" cy="21" r="4" fill="#FFD166"/>
    <circle cx="23" cy="31" r="4" fill="#06D6A0"/>
    <circle cx="33" cy="41" r="4" fill="#F72585"/>
  </g>
EOF

icon applications-other '#90A4AE' <<EOF
  <g $G>
    <rect x="15" y="15" width="13" height="13" rx="3.5" fill="#fff"/>
    <rect x="34" y="15" width="13" height="13" rx="3.5" fill="#fff"/>
    <rect x="15" y="34" width="13" height="13" rx="3.5" fill="#fff"/>
    <rect x="34" y="34" width="13" height="13" rx="3.5" fill="#FFD166"/>
  </g>
EOF
alias_icon applications-other applications-other-symbolic applications-all
