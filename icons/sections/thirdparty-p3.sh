# shellcheck shell=bash
# Apps de terceros P3: sistema y descargas (seccion 3 del plan). Reinterpretaciones sticker,
# no copias del logo. Base cuadrada de `icon`, glifo centrado en 31,31.
# Se carga desde build.sh (usa INK, G, icon, alias_icon, label_path).
DIR=apps

# Sistema
icon com.github.tchx84.Flatseal '#4A86CF' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="16.5" fill="#fff"/>
    <circle cx="31" cy="31" r="11.5" fill="none" stroke="#4A86CF" stroke-width="2" stroke-dasharray="3 2.5" stroke-linecap="butt"/>
    <path d="M24.5 31 L29.5 36 L38 26.5" fill="none" stroke-width="4"/>
  </g>
EOF
alias_icon com.github.tchx84.Flatseal flatseal

icon timeshift '#26A269' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="12.5" fill="#fff"/>
    <path d="M31 23.5 L31 31 L36.5 34" fill="none" stroke-width="3"/>
    <path d="M14.5 27 Q17 15.5 29 14.5 Q41 14 46 24" fill="none" stroke-width="8"/>
    <path d="M14.5 27 Q17 15.5 29 14.5 Q41 14 46 24" fill="none" stroke="#fff" stroke-width="3.2"/>
    <path fill="#fff" stroke-width="2.2" d="M41.5 23 L48 25.5 L48.5 18.5 Z"/>
  </g>
EOF
alias_icon timeshift timeshift-gtk

icon gparted '#E5A50A' <<EOF
  <g $G>
    <path fill="#F66151" d="M31 31 L31 16 A15 15 0 0 1 38.5 44 Z"/>
    <path fill="#62A0EA" d="M31 31 L38.5 44 A15 15 0 0 1 16.23 33.6 Z"/>
    <path fill="#fff" d="M31 31 L16.23 33.6 A15 15 0 0 1 31 16 Z"/>
    <circle cx="31" cy="31" r="3" fill="$INK" stroke="none"/>
  </g>
EOF
alias_icon gparted org.gnome.gparted

icon virtualbox '#183A61' <<EOF
  <g $G>
    <path fill="#DCEBFA" d="M31 13.5 L47 22 L31 30.5 L15 22 Z"/>
    <path fill="#fff" d="M15 22 L31 30.5 L31 48 L15 39.5 Z"/>
    <path fill="#7AB8E8" d="M31 30.5 L47 22 L47 39.5 L31 48 Z"/>
  </g>
EOF
alias_icon virtualbox VBox virtualbox-ose multisystem-vbox org.virtualbox.VirtualBox

icon virt-manager '#D35400' <<EOF
  <g $G>
    <rect x="11" y="14" width="27" height="20" rx="3" fill="#fff"/>
    <rect x="14.5" y="17.5" width="20" height="13" rx="1.5" fill="#2A2D3A" stroke-width="2"/>
    <rect x="24" y="26" width="27" height="20" rx="3" fill="#fff"/>
    <rect x="27.5" y="29.5" width="20" height="13" rx="1.5" fill="#62A0EA" stroke-width="2"/>
  </g>
EOF
alias_icon virt-manager org.virt_manager.virt-manager org.virt_manager.virt-viewer virt-viewer

icon bleachbit '#33A3DC' <<EOF
  <g $G>
    <rect x="25" y="12" width="9" height="6" rx="1.5" fill="#E01B24"/>
    <path fill="#fff" d="M24 18 L35 18 L35 21 Q46 24 46 33 L46 45 Q46 48 43 48 L21 48 Q18 48 18 45 L18 27 Q18 21 24 21 Z"/>
    <path d="M38 27 Q44 28.5 44 34" fill="none" stroke-width="2.5"/>
    <path fill="#33A3DC" stroke-width="2.2" d="M28 29 Q32 35 32 38.5 Q32 42 28 42 Q24 42 24 38.5 Q24 35 28 29 Z"/>
  </g>
EOF
alias_icon bleachbit org.bleachbit.BleachBit

icon stacer '#00B4D8' <<EOF
  <g $G>
    <rect x="14" y="14" width="34" height="34" rx="5" fill="#fff"/>
    <rect x="19" y="33" width="6" height="10" rx="1.5" fill="#06D6A0" stroke-width="2.2"/>
    <rect x="28" y="26" width="6" height="17" rx="1.5" fill="#FFD166" stroke-width="2.2"/>
    <rect x="37" y="19" width="6" height="24" rx="1.5" fill="#F66151" stroke-width="2.2"/>
  </g>
EOF
alias_icon stacer Stacer appimagekit-stacer

# Descargas
QB_TEXT=$(label_path qb 31 31 13 22)
icon qbittorrent '#2F67BA' <<EOF
  <g $G>
    <circle cx="31" cy="31" r="16.5" fill="#fff"/>
    <path d="$QB_TEXT" fill="#2F67BA" stroke="none"/>
  </g>
EOF
alias_icon qbittorrent org.qbittorrent.qBittorrent qbittorrent-nox

icon transmission '#DA3B3B' <<EOF
  <g $G>
    <rect x="14" y="14" width="34" height="34" rx="7" fill="#fff"/>
    <path d="M31 19 L31 36 M24 29.5 L31 36.5 L38 29.5" fill="none" stroke="#DA3B3B" stroke-width="4.5"/>
    <path d="M21 42 L41 42" fill="none" stroke-width="3.5"/>
  </g>
EOF
alias_icon transmission transmission-gtk transmission-qt com.transmissionbt.Transmission \
  transmission-remote-gtk io.github.TransmissionRemoteGtk

icon motrix '#FF6B6B' <<EOF
  <g $G>
    <path d="M18 44 L18 19 L31 35 L44 19 L44 44" fill="none" stroke-width="9"/>
    <path d="M18 44 L18 19 L31 35 L44 19 L44 44" fill="none" stroke="#fff" stroke-width="3.5"/>
  </g>
EOF
alias_icon motrix net.agalwood.Motrix appimagekit-motrix
