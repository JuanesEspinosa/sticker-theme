# shellcheck shell=bash
# Apps populares de terceros, tanda P1 (seccion 3 del plan). Reinterpretaciones sticker de cada
# marca, no copias del logo. Base cuadrada de `icon`, glifo centrado en 31,31.
# Se carga desde build.sh (usa INK, G, icon, alias_icon).
DIR=apps

# Comunicacion
icon telegram '#2AABEE' <<EOF
  <g $G>
    <path fill="#fff" d="M13 30 L47 16.5 L40.5 46 L31 38.5 L26 44 L25 35 Z"/>
    <path d="M25 35 L42 22 M31 38.5 L26 44" fill="none" stroke-width="2.5"/>
  </g>
EOF
alias_icon telegram org.telegram.desktop telegram-desktop telegram-desktop-bin snap.telegram-desktop. \
  telegramdesktop

icon whatsapp '#25D366' <<EOF
  <g $G>
    <path fill="#fff" d="M17 46 L19.5 38.5 Q15.5 33 16.5 26.5 Q19 15 31 14.5 Q44.5 15 46.5 28 Q47.5 41 34.5 45.5 Q28 47.5 22.5 44 Z"/>
    <path fill="#25D366" stroke-width="2.2" d="M24.5 23.5 L27.5 22.5 L30 27.5 L28 29.5 Q30 34 34.5 36 L36.5 34 L41.5 36.5 L40.5 39.5 Q38 41 34 40 Q26 37 23.5 29 Q23 25.5 24.5 23.5 Z"/>
  </g>
EOF
alias_icon whatsapp whatsapp-desktop whatsapp-for-linux whatsapp-nativefier \
  com.github.eneshecan.WhatsAppForLinux io.github.mimbrero.WhatsAppDesktop

icon signal-desktop '#3A76F0' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="17" fill="none" stroke="#fff" stroke-width="3" stroke-dasharray="5 3.4" stroke-linecap="butt"/>
    <path fill="#fff" d="M21 42 L22.5 36.5 Q19.5 32 20.5 27 Q22.5 19 31 19 Q42 19.5 42.5 30.5 Q42 41 31 42 Q27 42.3 24.5 40.5 Z"/>
  </g>
EOF
alias_icon signal-desktop org.signal.Signal signal-desktop-beta signal

icon slack '#4A154B' <<EOF
  <g $G><g stroke-width="2.5">
    <rect x="20" y="13" width="7" height="27" rx="3.5" fill="#36C5F0"/>
    <rect x="13" y="21" width="27" height="7" rx="3.5" fill="#ECB22E"/>
    <rect x="35" y="22" width="7" height="27" rx="3.5" fill="#2EB67D"/>
    <rect x="22" y="35" width="27" height="7" rx="3.5" fill="#E01E5A"/>
  </g></g>
EOF
alias_icon slack com.slack.Slack

icon Zoom '#2D8CFF' <<EOF
  <g $G>
    <rect x="12" y="20" width="26" height="22" rx="5" fill="#fff"/>
    <path fill="#fff" d="M40 27 L49.5 21 L49.5 41 L40 35 Z"/>
  </g>
EOF
alias_icon Zoom zoom us.zoom.Zoom zoom-desktop zoom-icon

icon thunderbird '#0A84FF' <<EOF
  <g $G>
    <rect x="12" y="19" width="38" height="27" rx="4" fill="#fff"/>
    <path d="M13 21 L31 34 L49 21" fill="none"/>
    <path fill="#FFB23E" d="M12 30 Q10 16 22 12 Q20 18 25 21 Q17 23 16.5 31 Z"/>
  </g>
EOF
alias_icon thunderbird org.mozilla.Thunderbird org.mozilla.thunderbird org.mozilla.thunderbird_esr \
  thunderbird-esr thunderbird-bin thunderbird-beta thunderbird-icon

# Musica / video
icon spotify-client '#1DB954' <<EOF
  <g $G fill="none">
    <path d="M14.5 24.5 Q31 18 47.5 26" stroke-width="5"/>
    <path d="M17 32.5 Q31 27.5 44.5 34" stroke-width="4.2"/>
    <path d="M19.5 40 Q31 36.5 42 41.5" stroke-width="3.5"/>
  </g>
EOF
alias_icon spotify-client spotify com.spotify.Client spotify-qt solstice-spotify-spotify

icon audacity '#3F51B5' <<EOF
  <g $G><g stroke-width="2.5">
$(i=0; for h in 8 16 26 18 30 14 22 10; do
    x=$((13 + i * 5)); y=$(LC_ALL=C awk -v h="$h" 'BEGIN{print 31 - h / 2}')
    echo "    <rect x=\"$x\" y=\"$y\" width=\"3.5\" height=\"$h\" rx=\"1.75\" fill=\"#FFB23E\"/>"
    i=$((i + 1))
  done)
  </g></g>
EOF
alias_icon audacity org.audacityteam.Audacity

icon shotcut '#115C77' <<EOF
  <g $G>
    <path d="M24 13 L38.5 37 M38 13 L23.5 37" fill="none" stroke="#fff" stroke-width="3.5"/>
    <path d="M24 13 L38.5 37 M38 13 L23.5 37" fill="none" stroke-width="1.2"/>
    <circle cx="21.5" cy="41.5" r="6" fill="#4FC3F7"/>
    <circle cx="40.5" cy="41.5" r="6" fill="#4FC3F7"/>
    <circle cx="31" cy="25" r="1.8" fill="$INK" stroke="none"/>
  </g>
EOF
alias_icon shotcut org.shotcut.Shotcut

icon fr.handbrake.ghb '#C0392B' <<EOF
  <g $G>
    <path fill="#5DB346" d="M31 25 L24 13 L30 18 L31 11 L33 18 L39 13 Z"/>
    <ellipse cx="31" cy="36" rx="12" ry="13" fill="#FFD166"/>
    <path d="M22 30 L37 46 M27 25 L41 40 M40 30 L25 46 M35 25 L21 40" fill="none" stroke="#C98B1E" stroke-width="2"/>
  </g>
EOF
alias_icon fr.handbrake.ghb handbrake ghb

# Navegadores
icon vivaldi '#EF3939' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="17" fill="#fff"/>
    <path d="M21.5 22.5 L31 40 L40.5 22.5" fill="none" stroke-width="9"/>
    <path d="M21.5 22.5 L31 40 L40.5 22.5" fill="none" stroke="#EF3939" stroke-width="4"/>
  </g>
EOF
alias_icon vivaldi vivaldi-stable vivaldi-beta vivaldi-snapshot com.vivaldi.Vivaldi

icon microsoft-edge '#0F6CBD' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="17" fill="#3CCB7F"/>
    <path fill="#4FC3F7" d="M14 31 Q16 15 32 14.5 Q46.5 15 48 29.5 L28.5 29.5 Q28.5 40 39 41.5 Q44 42 47.5 39.5 Q42.5 48 31 48 Q14 47 14 31 Z"/>
  </g>
EOF
alias_icon microsoft-edge com.microsoft.Edge microsoft-edge-stable microsoft-edge-beta microsoft-edge-dev

icon opera '#FF1B2D' <<EOF
  <g $G>
    <ellipse cx="31" cy="31" rx="15.5" ry="17" fill="#fff"/>
    <ellipse cx="31" cy="31" rx="6.5" ry="12" fill="#FF1B2D"/>
  </g>
EOF
alias_icon opera com.opera.Opera opera-beta opera-developer opera-stable

icon librewolf '#00ACFF' <<EOF
  <g $G>
    <path fill="#fff" d="M17 14 L26 23 L36 23 L45 14 L46 31 Q46 45 31 48 Q16 45 16 31 Z"/>
    <circle cx="25" cy="31" r="2.2" fill="$INK" stroke="none"/>
    <circle cx="37" cy="31" r="2.2" fill="$INK" stroke="none"/>
    <path fill="$INK" stroke-width="1.5" d="M28 38 L34 38 L31 41.5 Z"/>
  </g>
EOF
alias_icon librewolf io.gitlab.librewolf-community io.gitlab.LibreWolf appimagekit-librewolf

icon torbrowser '#7D4698' <<EOF
  <g $G>
    <path fill="#fff" d="M31 13 Q34 20 40 25 Q48 31 46 39 Q43 48 31 48 Q19 48 16 39 Q14 31 22 25 Q28 20 31 13 Z"/>
    <path d="M31 22 Q37 29 38 38 Q37 43 31 43 Q25 43 24 38 Q25 29 31 22 Z" fill="#C9A8E0" stroke-width="2.5"/>
    <path d="M31 31 Q33.5 35 33.5 38.5 Q33 40 31 40 Q29 40 28.5 38.5 Q28.5 35 31 31 Z" fill="#7D4698" stroke-width="2"/>
  </g>
EOF
alias_icon torbrowser tor-browser tor-browser-en tor-browser-alpha tor-browser-nightly tor-browser-ru \
  com.github.micahflee.torbrowser-launcher org.torproject.torbrowser-launcher torbrowser-launcher

icon zen-browser '#F76F53' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="17" fill="#fff"/>
    <circle cx="31" cy="31" r="11.5" fill="#F76F53"/>
    <circle cx="31" cy="31" r="6" fill="#fff"/>
  </g>
EOF
alias_icon zen-browser app.zen_browser.zen io.github.zen_browser.zen zen
