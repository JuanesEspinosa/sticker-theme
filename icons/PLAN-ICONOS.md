# Tema Sticker — listado de iconos pendientes

Estado al 2026-11-29: **205 iconos dibujados + 702 alias** (907 nombres en total).

- ✅ Apps: Discord, Brave, Dolphin, VS Code, OBS, Configuración, Discover, kitty/terminal, Chrome, Steam,
  DBeaver, Minecraft, KeePassXC, VLC, Firefox, GIMP, ONLYOFFICE, LibreOffice x6, Spectacle, Okular,
  Gwenview, Konsole, Ark.
- ✅ Sección 4 — Carpetas P1 y P2 (azul cielo). Pendiente: P3 variantes de color.
- ✅ Sección 6 — Tipos de archivo P1, P1 (dev) y casi todo P2; alias masivos sobre los nombres de Papirus.
  Pendiente: `text-x-dockerfile`, `application-x-bittorrent`, `image-svg+xml` con etiqueta propia.
- ✅ Sección 1 — Todas tus apps instaladas (P1, P2 y P3: 20 iconos más).
- ✅ Sección 5 — Dispositivos P1 y P2 (21 iconos en `sections/devices.sh`, alias sobre los nombres de Papirus).
- ✅ Sección 2 — Apps de Plasma P1 y P2 (12 iconos en `sections/plasma-apps.sh`; ksysguard es alias del monitor). Pendiente: P3.
- ✅ Sección 7 — Categorías del menú (12 iconos en `sections/categories.sh`). Los `applications-*-symbolic` de Kickoff son alias a estos stickers (decisión 2026-11-29); Configuración y Ayuda siguen monocromos.
- ✅ Sección 3 — completa: P1 (16, `thirdparty-p1.sh`), P2 (33, `thirdparty-p2-dev.sh` + `thirdparty-p2-apps.sh`), P3 (10, `thirdparty-p3.sh`).

Cómo leer las prioridades:
- **P1** — lo ves a diario en tu escritorio, o sin eso el tema no se siente "completo" al publicarlo.
- **P2** — lo esperan los usuarios de un tema publicado.
- **P3** — relleno para un pack grande; se puede heredar de Breeze/Papirus.

---

## 1. Apps que tienes instaladas y aún no tienen icono

| Prioridad | App | Nombre de icono (`Icon=`) |
|---|---|---|
| P1 | Caffeine | `caffeine` |
| P1 | btop++ | `btop` |
| P1 | NVIDIA Settings | `nvidia-settings` |
| P1 | Kvantum Manager | `kvantum` |
| P2 | Htop | `htop` |
| P2 | KDE Partition Manager | `partitionmanager` |
| P2 | Konqueror | `konqueror` |
| P2 | Dragon Player | `dragonplayer` |
| P2 | JuK | `juk` |
| P2 | Akregator | `akregator` |
| P2 | Sweeper | `sweeper` |
| P2 | Vim | `gvim` |
| P3 | XTerm / UXTerm | `mini.xterm` |
| P3 | ImageMagick | `display-im7.q16` |
| P3 | KMail / Kontact / editores de temas | `kmail`, `kontact`, `kaddressbook`, `sieveeditor` |
| P3 | Visor de procesos caídos | `tools-report-bug` |
| P3 | Debian Reference | `debian-reference` |

## 2. Apps de Plasma que trae casi cualquier instalación de KDE

| Prioridad | App | Nombre de icono |
|---|---|---|
| P1 | Kate | `kate` |
| P1 | KWrite | `accessories-text-editor`, `kwrite` |
| P1 | Monitor del sistema | `utilities-system-monitor`, `org.kde.plasma-systemmonitor` |
| P1 | KCalc | `accessories-calculator`, `kcalc` |
| P1 | Centro de información | `hwinfo`, `kinfocenter` |
| P2 | Elisa (música) | `elisa` |
| P2 | Haruna (video) | `haruna` |
| P2 | KDE Connect | `kdeconnect` |
| P2 | KWalletManager | `kwalletmanager` |
| P2 | Filelight | `filelight` |
| P2 | KSysGuard (antiguo) | `ksysguard` |
| P2 | Kdenlive | `kdenlive` |
| P2 | Krita | `krita` |
| P3 | KMines / KPatience / juegos KDE | `kmines`, `kpat`, … |
| P3 | Plasma Welcome | `plasma-welcome` |

## 3. Apps populares de terceros (las que todo pack publicado incluye)

| Prioridad | Grupo | Apps |
|---|---|---|
| P1 | Comunicación | Telegram, WhatsApp (web/app), Signal, Slack, Zoom, Thunderbird |
| P1 | Música / video | Spotify, Audacity, Shotcut, HandBrake |
| P1 | Navegadores | Vivaldi, Edge, Opera, LibreWolf, Tor Browser, Zen |
| P2 | Desarrollo | Postman, Insomnia, GitHub Desktop, JetBrains (IntelliJ, PyCharm, WebStorm, DataGrip), Zed, Sublime Text, Neovim, pgAdmin, Docker Desktop |
| P2 | Terminales | Alacritty, WezTerm, Ghostty, Tilix, Yakuake |
| P2 | Gaming | Lutris, Heroic, Bottles, ProtonUp-Qt, PrismLauncher, RetroArch |
| P2 | Diseño | Inkscape, Blender, Figma (linux), Darktable |
| P2 | Productividad | Obsidian, Notion, Joplin, Bitwarden, Proton VPN/Mail |
| P3 | Sistema | Flatseal, Timeshift, GParted, VirtualBox, virt-manager, BleachBit, Stacer |
| P3 | Descargas | qBittorrent, Transmission, Motrix |

## 4. Carpetas y lugares (`places/`) — lo que más se nota en Dolphin

Imprescindible para publicar: hoy las carpetas dentro de Dolphin siguen siendo las de Papirus.

| Prioridad | Iconos |
|---|---|
| P1 | `folder`, `folder-open`, `user-home`, `user-desktop`, `folder-documents`, `folder-download`, `folder-music`, `folder-pictures`, `folder-videos`, `user-trash`, `user-trash-full` |
| P2 | `folder-templates`, `folder-publicshare`, `folder-remote`, `folder-cloud`, `folder-development`/`folder-projects`, `folder-git`, `folder-github`, `folder-games`, `folder-recent`, `folder-root`, `network-workgroup`, `bookmarks` |
| P3 | Variantes de color de carpeta (rojo, verde, morado, gris…) como Papirus |

## 5. Dispositivos (`devices/`) — panel lateral de Dolphin, notificaciones

| Prioridad | Iconos |
|---|---|
| P1 | `drive-harddisk`, `drive-harddisk-solidstate`, `drive-removable-media`, `drive-removable-media-usb`, `media-flash`, `computer`, `video-display` |
| P2 | `drive-optical`, `audio-headphones`, `audio-speakers`, `audio-input-microphone`, `input-keyboard`, `input-mouse`, `input-gaming`, `camera-web`, `camera-photo`, `phone`, `printer`, `network-wired`, `network-wireless`, `battery` |

## 6. Tipos de archivo (`mimetypes/`) — iconos de archivos en Dolphin y escritorio

| Prioridad | Iconos |
|---|---|
| P1 | `text-x-generic`, `text-plain`, `application-pdf`, `image-x-generic`, `video-x-generic`, `audio-x-generic`, `application-x-archive` / `application-zip`, `application-x-executable`, `unknown` |
| P1 (dev) | `text-x-python`, `application-javascript`, `text-x-typescript`, `text-html`, `text-css`, `application-json`, `text-markdown`, `text-x-script` (shell), `application-sql`, `text-x-rust`, `text-x-csrc`, `text-x-java`, `application-x-yaml`, `text-x-dockerfile` |
| P2 | `x-office-document`, `x-office-spreadsheet`, `x-office-presentation`, `application-x-deb`, `application-x-cd-image` (ISO), `font-x-generic`, `application-x-bittorrent`, `image-svg+xml`, `application-x-sharedlib` |

## 7. Categorías del menú (`categories/`) — el lanzador de aplicaciones

| Prioridad | Iconos |
|---|---|
| P2 | `applications-internet`, `applications-multimedia`, `applications-graphics`, `applications-office`, `applications-development`, `applications-games`, `applications-system`, `applications-utilities`, `applications-education`, `applications-science`, `preferences-desktop`, `applications-other` |

## 8. Lo que NO conviene dibujar en estilo sticker

`actions/` (botones de barras de herramientas: copiar, pegar, guardar… cientos de iconos), `status/`
(batería, red, volumen de la bandeja) y todos los `*-symbolic`. A 16 px y monocromos, el borde grueso y la
sombra se convierten en una mancha. Lo correcto es **heredarlos** de Breeze, como ya hacemos con Papirus.

---

## Para publicarlo en la KDE Store (más adelante)

- [x] `Inherits=breeze,hicolor` en el paquete (`package.sh`); la instalación local sigue sobre Papirus-Dark.
- [x] Cubrir al menos P1 de las secciones 2, 4, 5 y 6.
- [x] Alias con symlinks (Flatpak, AppImage, variantes de distro).
- [x] Legibilidad a 16 y 22 px revisada: se distinguen por color; sin variantes por ahora (documentado en README).
- [x] `LICENSE` CC BY-SA 4.0, `README.md` con capturas (`docs/`), `index.theme` con autor y versión.
- [x] Empaquetado: `./package.sh` → `dist/Sticker-1.0.0.tar.xz`.
- [ ] Subirlo a store.kde.org → *Icon Themes* (lo hace el autor con su cuenta).
- [x] Logos de marcas como reinterpretación; nota de marcas en README y LICENSE.

Tamaño estimado: secciones 1–7 completas ≈ 250–300 iconos; un primer lanzamiento razonable (todo P1) ≈ 90.
