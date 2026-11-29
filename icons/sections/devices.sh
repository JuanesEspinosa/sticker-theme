# shellcheck shell=bash
# DEVICES: dispositivos (panel lateral de Dolphin, notificaciones).
# Sin base cuadrada: la silueta del objeto lleva el borde negro y la
# sombra solida desplazada (3, 3.5), igual que places/ y mimetypes/.
# Se carga desde build.sh (usa INK, G, DIR, alias_icon, label_path).
DIR=devices

METAL='#CFD8E3'
METAL_LIGHT='#E8EEF5'
SKY='#74BDF2'
SKY_DARK='#3E8ED0'
SCREEN='#2E3A4F'
LED='#7BE07B'
SHINE='stroke="#fff" stroke-opacity=".6" stroke-width="2.5" fill="none"'

# dev_icon <nombre> <siluetas-para-la-sombra> ; dibujo por stdin
dev_icon() {
  cat > "$DIR/$1.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">
  <g transform="translate(3 3.5)" fill="$INK" stroke="$INK" stroke-width="3" stroke-linejoin="round">$2</g>
  <g $G>
$(cat)
  </g>
</svg>
EOF
}

# Trazo con contorno (banda de auriculares, ondas wifi...): trazo negro ancho + color encima.
# outlined <d> <color> <ancho-color>
outlined() {
  local w2; w2=$(LC_ALL=C awk -v w="$3" 'BEGIN{print w + 6}')
  echo "    <path d=\"$1\" fill=\"none\" stroke-width=\"$w2\"/>"
  echo "    <path d=\"$1\" fill=\"none\" stroke=\"$2\" stroke-width=\"$3\"/>"
}
outlined_shadow() { # outlined_shadow <d> <ancho-color>
  local w2; w2=$(LC_ALL=C awk -v w="$2" 'BEGIN{print w + 6}')
  echo "<path d=\"$1\" fill=\"none\" stroke-width=\"$w2\" stroke-linecap=\"round\"/>"
}

# P1
HDD='x="7" y="12" width="48" height="40" rx="6"'
dev_icon drive-harddisk "<rect $HDD/>" <<EOF
    <rect $HDD fill="$METAL"/>
    <path d="M12.5 22 Q12.5 17 17.5 17" $SHINE/>
    <circle cx="27" cy="32" r="13" fill="$METAL_LIGHT"/>
    <circle cx="27" cy="32" r="4" fill="#fff" stroke-width="2.5"/>
    <path d="M47 18 L47 25 L32.5 35.5" fill="none" stroke-width="3.5"/>
    <circle cx="47" cy="18.5" r="2.6" fill="$INK" stroke="none"/>
    <circle cx="48.5" cy="46" r="2" fill="$LED" stroke-width="2"/>
EOF
alias_icon drive-harddisk harddrive drive-harddisk-system drive-harddisk-root \
  drive-harddisk-ieee1394 gnome-dev-harddisk gnome-dev-harddisk-1394 blockdevice drive-multidisk

SSD_TEXT=$(label_path SSD 31 37 9 28)
dev_icon drive-harddisk-solidstate "<rect $HDD/>" <<EOF
    <rect $HDD fill="#4A5468"/>
    <path d="M12.5 22 Q12.5 17 17.5 17" stroke="#fff" stroke-opacity=".35" stroke-width="2.5" fill="none"/>
    <rect x="14" y="27" width="34" height="20" rx="3" fill="$SKY" stroke-width="2.5"/>
    <path d="$SSD_TEXT" fill="$INK" stroke="none"/>
    <path d="M15 19 L21 19 M24.5 19 L30.5 19" fill="none" stroke="#fff" stroke-opacity=".7" stroke-width="2.5"/>
    <circle cx="47" cy="19" r="2" fill="$LED" stroke-width="2"/>
EOF
alias_icon drive-harddisk-solidstate drive-solidstate

EXT='x="8" y="17" width="46" height="30" rx="7"'
dev_icon drive-removable-media "<rect $EXT/><rect x=\"23\" y=\"47\" width=\"16\" height=\"9\" rx=\"2\"/>" <<EOF
    <rect x="23" y="45" width="16" height="11" rx="2" fill="$METAL"/>
    <rect $EXT fill="#F2A541"/>
    <path d="M13.5 27 Q13.5 22 18.5 22" $SHINE/>
    <rect x="14" y="33" width="26" height="6" rx="3" fill="#C97A1E" stroke-width="2.5"/>
    <circle cx="46.5" cy="36" r="2.2" fill="$LED" stroke-width="2"/>
EOF
alias_icon drive-removable-media removable-media media-removable gnome-dev-removable \
  gnome-dev-removable-1394 drive-harddisk-usb gnome-dev-harddisk-usb drive-virtual

USB_BODY='x="20" y="23" width="24" height="34" rx="6"'
dev_icon drive-removable-media-usb "<rect $USB_BODY/><rect x=\"24\" y=\"6\" width=\"16\" height=\"18\" rx=\"1.5\"/>" <<EOF
    <rect x="24" y="6" width="16" height="19" rx="1.5" fill="$METAL_LIGHT"/>
    <rect x="27.5" y="11" width="3" height="3.5" fill="$INK" stroke="none"/>
    <rect x="33.5" y="11" width="3" height="3.5" fill="$INK" stroke="none"/>
    <rect $USB_BODY fill="#E05A5A"/>
    <path d="M25 32 Q25 28 29 28" $SHINE/>
    <circle cx="32" cy="49" r="3" fill="#fff" stroke-width="2.5"/>
EOF
alias_icon drive-removable-media-usb drive-removable-media-usb-pendrive gnome-dev-removable-usb \
  device_usb bus-usb

SD_D='M17 8 L38 8 L47 17 L47 53 Q47 56 44 56 L17 56 Q14 56 14 53 L14 11 Q14 8 17 8 Z'
SD_TEXT=$(label_path SD 30.5 44 9 20)
dev_icon media-flash "<path d=\"$SD_D\"/>" <<EOF
    <path fill="$SKY_DARK" d="$SD_D"/>
    <path d="M19.5 13.5 L19.5 21 M25 13.5 L25 21 M30.5 13.5 L30.5 21 M36 13.5 L36 21" fill="none" stroke="#F5C542" stroke-width="3.5" stroke-linecap="butt"/>
    <rect x="19" y="34" width="23" height="17" rx="2.5" fill="#fff" stroke-width="2.5"/>
    <path d="$SD_TEXT" fill="$INK" stroke="none"/>
EOF
alias_icon media-flash media-flash-sd-mmc media-memory-sd media-flash-memory-stick \
  media-flash-smart-media gnome-dev-media-sdmmc gnome-dev-media-cf gnome-dev-media-ms gnome-dev-media-sm

TOWER='x="17" y="6" width="30" height="48" rx="5"'
dev_icon computer "<rect $TOWER/><rect x=\"20\" y=\"52\" width=\"24\" height=\"5\" rx=\"2\"/>" <<EOF
    <rect x="20" y="51" width="24" height="6" rx="2" fill="$INK"/>
    <rect $TOWER fill="$METAL"/>
    <path d="M22 15 Q22 11 26 11" $SHINE/>
    <rect x="22.5" y="16" width="19" height="6" rx="1.5" fill="$METAL_LIGHT" stroke-width="2.5"/>
    <rect x="22.5" y="25.5" width="19" height="6" rx="1.5" fill="$METAL_LIGHT" stroke-width="2.5"/>
    <circle cx="32" cy="43" r="4.2" fill="$SKY" stroke-width="2.5"/>
    <path d="M32 40.8 L32 43" fill="none" stroke-width="2"/>
EOF
alias_icon computer system gnome-dev-computer blueman-desktop

SCREEN_RECT='x="5" y="9" width="54" height="35" rx="5"'
dev_icon video-display "<rect $SCREEN_RECT/><path d=\"M18 55 L46 55 L46 51 Q46 49 44 49 L20 49 Q18 49 18 51 Z\"/>" <<EOF
    <path fill="$METAL" d="M27 43 L37 43 L38.5 50 L25.5 50 Z"/>
    <path fill="$METAL" d="M18 55 L46 55 L46 51.5 Q46 49.5 44 49.5 L20 49.5 Q18 49.5 18 51.5 Z"/>
    <rect $SCREEN_RECT fill="$SCREEN"/>
    <rect x="10" y="14" width="44" height="25" rx="2" fill="$SKY" stroke-width="2.5"/>
    <path d="M14.5 24 Q14.5 18.5 20 18.5" stroke="#fff" stroke-opacity=".8" stroke-width="2.5" fill="none"/>
EOF
alias_icon video-display display monitor osd-shutd-screen

# P2
dev_icon drive-optical "<circle cx=\"32\" cy=\"27\" r=\"19\"/><rect x=\"6\" y=\"32\" width=\"52\" height=\"20\" rx=\"5\"/>" <<EOF
    <circle cx="32" cy="27" r="19" fill="#E6E0F8"/>
    <path d="M19 22 A14 14 0 0 1 28 14" fill="none" stroke="#B49CF0" stroke-width="3"/>
    <path d="M45 22 A14 14 0 0 0 38 14.5" fill="none" stroke="$SKY" stroke-width="3"/>
    <circle cx="32" cy="27" r="5.5" fill="#fff" stroke-width="2.5"/>
    <rect x="6" y="32" width="52" height="20" rx="5" fill="$METAL"/>
    <path d="M12 42.5 L38 42.5" fill="none" stroke-width="3"/>
    <circle cx="49" cy="42.5" r="2.4" fill="$LED" stroke-width="2"/>
EOF
alias_icon drive-optical media-optical media-optical-data media-optical-audio media-optical-dvd \
  media-optical-dvd-video media-optical-blu-ray media-optical-recordable media-optical-video \
  media-optical-mixed-cd media-cdrom gnome-dev-cdrom gnome-dev-dvd gnome-dev-cdrom-audio

BAND_D='M15 38 L15 31 Q15 13 32 13 Q49 13 49 31 L49 38'
CUP_L='x="8" y="33" width="14" height="22" rx="6"'
CUP_R='x="42" y="33" width="14" height="22" rx="6"'
dev_icon audio-headphones "$(outlined_shadow "$BAND_D" 4)<rect $CUP_L/><rect $CUP_R/>" <<EOF
$(outlined "$BAND_D" '#9B7BEA' 4)
    <rect $CUP_L fill="#9B7BEA"/>
    <rect $CUP_R fill="#9B7BEA"/>
    <path d="M12.5 40 L12.5 47" $SHINE/>
    <path d="M46.5 40 L46.5 47" $SHINE/>
EOF
alias_icon audio-headphones headphones audio-headset blueman-headset blueman-handsfree

SPK='x="15" y="6" width="34" height="51" rx="6"'
dev_icon audio-speakers "<rect $SPK/>" <<EOF
    <rect $SPK fill="#F2A541"/>
    <path d="M20 15 Q20 11 24 11" $SHINE/>
    <circle cx="32" cy="19" r="5.5" fill="$METAL_LIGHT" stroke-width="2.5"/>
    <circle cx="32" cy="39.5" r="11" fill="$METAL_LIGHT"/>
    <circle cx="32" cy="39.5" r="4" fill="$INK" stroke="none"/>
EOF
alias_icon audio-speakers hifi blueman-loudspeaker audio-card soundcard

MIC_D='M17.5 30 Q17.5 44 32 44 Q46.5 44 46.5 30'
dev_icon audio-input-microphone "<rect x=\"23\" y=\"5\" width=\"18\" height=\"31\" rx=\"9\"/>$(outlined_shadow "$MIC_D" 3.5)$(outlined_shadow 'M32 44 L32 53' 3.5)<rect x=\"21\" y=\"51\" width=\"22\" height=\"6\" rx=\"3\"/>" <<EOF
$(outlined "$MIC_D" "$METAL" 3.5)
$(outlined 'M32 44 L32 52' "$METAL" 3.5)
    <rect x="21" y="51" width="22" height="6" rx="3" fill="$METAL"/>
    <rect x="23" y="5" width="18" height="31" rx="9" fill="#E05A5A"/>
    <path d="M27.5 14 L36.5 14 M27.5 19.5 L36.5 19.5 M27.5 25 L36.5 25" fill="none" stroke-width="2.5"/>
EOF

KB='x="5" y="17" width="53" height="30" rx="5"'
dev_icon input-keyboard "<rect $KB/>" <<EOF
    <rect $KB fill="$METAL"/>
$(for y in 22.5 29.5; do for x in 10 18 26 34 42 50; do
    echo "    <rect x=\"$x\" y=\"$y\" width=\"5\" height=\"4.5\" rx=\"1\" fill=\"#fff\" stroke-width=\"2\"/>"
  done; done)
    <rect x="18" y="36.5" width="27" height="5" rx="1.2" fill="#fff" stroke-width="2"/>
    <rect x="10" y="36.5" width="5" height="5" rx="1" fill="#fff" stroke-width="2"/>
    <rect x="48" y="36.5" width="7" height="5" rx="1" fill="#fff" stroke-width="2"/>
EOF
alias_icon input-keyboard keyboard gnome-dev-keyboard blueman-keyboard input-dialpad

MOUSE='x="18" y="7" width="27" height="48" rx="13.5"'
dev_icon input-mouse "<rect $MOUSE/>" <<EOF
    <rect $MOUSE fill="$METAL_LIGHT"/>
    <path d="M18.5 26 L44.5 26 M31.5 7.5 L31.5 26" fill="none" stroke-width="2.5"/>
    <rect x="29" y="12" width="5" height="9" rx="2.5" fill="$SKY_DARK" stroke-width="2.2"/>
    <path d="M23 38 L23 46" stroke="#9AA6B5" stroke-width="2.5" fill="none"/>
EOF
alias_icon input-mouse gnome-dev-mouse-optical gnome-dev-mouse-ball blueman-mouse blueman-pointing \
  input-touchpad

PAD_D='M18 18 L46 18 Q56 18 58 31 L59.5 42 Q61 52 53 52 Q49 52 45 45 L42 40 L22 40 L19 45 Q15 52 11 52 Q3 52 4.5 42 L6 31 Q8 18 18 18 Z'
dev_icon input-gaming "<path d=\"$PAD_D\"/>" <<EOF
    <path fill="#9B7BEA" d="$PAD_D"/>
    <path fill="#fff" stroke-width="2.2" d="M16 24.5 L20 24.5 L20 28.5 L24 28.5 L24 32.5 L20 32.5 L20 36.5 L16 36.5 L16 32.5 L12 32.5 L12 28.5 L16 28.5 Z"/>
    <circle cx="44" cy="25.5" r="2.7" fill="$LED" stroke-width="2"/>
    <circle cx="50" cy="31" r="2.7" fill="#E05A5A" stroke-width="2"/>
    <circle cx="38" cy="31" r="2.7" fill="$SKY" stroke-width="2"/>
    <circle cx="44" cy="36.5" r="2.7" fill="#F5C542" stroke-width="2"/>
EOF
alias_icon input-gaming joystick wiimotedev

dev_icon camera-web "<circle cx=\"32\" cy=\"26\" r=\"19\"/><path d=\"M18 56 L46 56 Q46 50 40 50 L24 50 Q18 50 18 56 Z\"/>" <<EOF
    <path fill="$METAL" d="M28 43 L36 43 L37 51 L27 51 Z"/>
    <path fill="$METAL" d="M18 56 L46 56 Q46 50 40 50 L24 50 Q18 50 18 56 Z"/>
    <circle cx="32" cy="26" r="19" fill="$METAL_LIGHT"/>
    <circle cx="32" cy="26" r="10" fill="$SCREEN"/>
    <circle cx="32" cy="26" r="5" fill="$SKY" stroke-width="2.5"/>
    <circle cx="29.8" cy="23.8" r="1.6" fill="#fff" stroke="none"/>
    <circle cx="43" cy="13.5" r="1.8" fill="#E05A5A" stroke-width="1.8"/>
EOF
alias_icon camera-web camera-video camera blueman-camera

CAM_D='M11 20 L21 20 L25 13 L39 13 L43 20 L53 20 Q58 20 58 25 L58 48 Q58 53 53 53 L11 53 Q6 53 6 48 L6 25 Q6 20 11 20 Z'
dev_icon camera-photo "<path d=\"$CAM_D\"/>" <<EOF
    <path fill="$METAL" d="$CAM_D"/>
    <path d="M6.5 30 L57.5 30" fill="none" stroke-width="2.5"/>
    <circle cx="32" cy="36" r="12.5" fill="$SCREEN"/>
    <circle cx="32" cy="36" r="6.5" fill="$SKY" stroke-width="2.5"/>
    <circle cx="29.5" cy="33.5" r="1.8" fill="#fff" stroke="none"/>
    <rect x="47" y="23" width="6" height="3.5" rx="1" fill="#F5C542" stroke-width="2"/>
EOF

PHONE='x="17" y="5" width="30" height="52" rx="7"'
dev_icon phone "<rect $PHONE/>" <<EOF
    <rect $PHONE fill="$SCREEN"/>
    <rect x="21" y="11" width="22" height="40" rx="3" fill="$SKY" stroke-width="2.5"/>
    <path d="M28.5 8 L35.5 8" fill="none" stroke="#fff" stroke-opacity=".7" stroke-width="2"/>
    <path d="M25 18 Q25 15 28 15" stroke="#fff" stroke-opacity=".85" stroke-width="2.5" fill="none"/>
    <path d="M28 46.5 L36 46.5" fill="none" stroke-width="2.5"/>
EOF
alias_icon phone smartphone stock_cell-phone blueman-smart-phone gnome-phone-manager pda \
  blueman-handheld multimedia-player

dev_icon printer "<rect x=\"17\" y=\"6\" width=\"30\" height=\"20\" rx=\"2\"/><rect x=\"5\" y=\"21\" width=\"54\" height=\"24\" rx=\"6\"/><rect x=\"16\" y=\"38\" width=\"32\" height=\"18\" rx=\"2\"/>" <<EOF
    <rect x="17" y="6" width="30" height="20" rx="2" fill="#fff"/>
    <rect x="5" y="21" width="54" height="24" rx="6" fill="$METAL"/>
    <path d="M10.5 31 Q10.5 26.5 15 26.5" $SHINE/>
    <circle cx="50" cy="29" r="2.4" fill="$LED" stroke-width="2"/>
    <rect x="16" y="38" width="32" height="18" rx="2" fill="#fff"/>
    <path d="M21.5 44 L42.5 44 M21.5 49.5 L36 49.5" fill="none" stroke="#9AA6B5" stroke-width="2.5"/>
EOF
alias_icon printer printer-network i-network-printer gnome-dev-printer gnome-dev-printer-new scanner

RJ='M21 8 L43 8 Q46 8 46 11 L46 34 L18 34 L18 11 Q18 8 21 8 Z'
dev_icon network-wired "<path d=\"$RJ\"/><rect x=\"22\" y=\"32\" width=\"20\" height=\"9\" rx=\"2\"/>$(outlined_shadow 'M32 41 L32 56' 6)" <<EOF
$(outlined 'M32 40 L32 56' "$SKY_DARK" 6)
    <rect x="22" y="32" width="20" height="9" rx="2" fill="$SKY_DARK"/>
    <path fill="#CDEBFF" d="$RJ"/>
    <path d="M23.5 13 L23.5 20 M27.5 13 L27.5 20 M31.5 13 L31.5 20 M35.5 13 L35.5 20 M39.5 13 L39.5 20" fill="none" stroke="#E0A526" stroke-width="2.4" stroke-linecap="butt"/>
    <rect x="26" y="26" width="12" height="8" rx="1" fill="#fff" stroke-width="2.5"/>
EOF
alias_icon network-wired network-card lan-segment gnome-dev-ethernet modem network-modem

WIFI_1='M8 25 Q32 2 56 25'
WIFI_2='M16.5 35 Q32 19 47.5 35'
WIFI_3='M24 44.5 Q32 36 40 44.5'
dev_icon network-wireless "$(outlined_shadow "$WIFI_1" 4.5)$(outlined_shadow "$WIFI_2" 4.5)$(outlined_shadow "$WIFI_3" 4.5)<circle cx=\"32\" cy=\"54\" r=\"3.8\"/>" <<EOF
$(outlined "$WIFI_1" "$SKY" 4.5)
$(outlined "$WIFI_2" "$SKY" 4.5)
$(outlined "$WIFI_3" "$SKY" 4.5)
    <circle cx="32" cy="54" r="3.8" fill="$SKY"/>
EOF
alias_icon network-wireless gnome-dev-wavelan

BAT='x="5" y="19" width="47" height="27" rx="5"'
dev_icon battery "<rect $BAT/><rect x=\"51\" y=\"27\" width=\"6\" height=\"11\" rx=\"2\"/>" <<EOF
    <rect x="51" y="27" width="6" height="11" rx="2" fill="$METAL"/>
    <rect $BAT fill="#fff"/>
    <rect x="10" y="24" width="9" height="17" rx="1.5" fill="$LED" stroke-width="2.2"/>
    <rect x="22" y="24" width="9" height="17" rx="1.5" fill="$LED" stroke-width="2.2"/>
    <rect x="34" y="24" width="9" height="17" rx="1.5" fill="$LED" stroke-width="2.2"/>
EOF
alias_icon battery gnome-dev-battery uninterruptible-power-supply
