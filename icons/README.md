# Sticker icon theme

Sticker-style icons for KDE Plasma: a thick black outline, flat colors and a solid drop shadow,
like a sheet of vinyl stickers. 205 hand-built SVG icons, plus 702 aliases so they also match the
names used by Flatpak, AppImage and other distros.

![Sticker icons on a light background](docs/preview-light.png)
![Sticker icons on a dark background](docs/preview-dark.png)

## What's included

| Group | Icons |
|---|---|
| Apps | Plasma basics (Dolphin, Kate, Konsole, KCalc, Spectacle…) and popular apps: browsers, chat, music, dev tools (JetBrains, VS Code, Zed, Neovim, Docker), terminals, gaming (Steam, Lutris, Heroic, Bottles), design (GIMP, Krita, Blender, Inkscape), productivity (Obsidian, Bitwarden, LibreOffice) |
| Places | Folders (home, desktop, documents, downloads, music, pictures, videos, git, games…) and trash |
| Devices | Disks, SSD, USB drive, SD card, monitor, keyboard, mouse, gamepad, headphones, printer, network… |
| Mime types | Documents, images, audio, video, archives, and code files with a colored label (PY, JS, TS, RS, SQL…) |
| Categories | Every application-menu category, including the `-symbolic` names Kickoff uses in Plasma 6 |

Anything not drawn here (toolbar actions, tray status icons, `*-symbolic`) is inherited from **Breeze**,
which ships with Plasma, so there are no extra dependencies.

## Install

**From the KDE Store:** System Settings → Colors & Themes → Icons → *Get New…* → search for "Sticker".

**Manually:**

```sh
mkdir -p ~/.local/share/icons
tar -xJf Sticker-1.0.0.tar.xz -C ~/.local/share/icons
```

Then pick **Sticker** in System Settings → Colors & Themes → Icons. To refresh the panel and launcher
right away: `plasmashell --replace &` (or log out and back in).

## Build from source

Requirements: bash, Python 3 with `fontTools` (in `.venv/`), the JetBrains Mono Nerd Font (labels are
converted to outlines, so the theme itself needs no font), and optionally Google Chrome for screenshots.

```sh
./build.sh          # generate svg/
./package.sh        # build dist/Sticker-<version>.tar.xz (inherits from Breeze)
tools/preview.sh    # regenerate docs/preview-*.png
./install.sh        # author's local install (inherits from Papirus-Dark) and activate it
```

The drawings live in `build.sh` and `sections/*.sh`. Every icon is a short block of SVG; aliases are
relative symlinks.

## Known limitations

- Designed at 64 px and fully scalable. At 16 px the text labels on file types and the JetBrains
  initials are too small to read, so those icons are told apart by color.
- Only the `-symbolic` names of menu categories are overridden; other symbolic icons stay monochrome
  on purpose.

## Trademarks

Icons for third-party apps are original reinterpretations in the sticker style, not copies of the
official logos. The names and trademarks they evoke belong to their respective owners, and no
endorsement is implied. The theme name and its promotion do not use any of those marks.

## License

[CC BY-SA 4.0](../LICENSE) © 2026 JuanesEspinosa. You may use, share and adapt the icons as long as you
give credit and share your changes under the same license.

---

### Español

Tema de iconos estilo sticker para KDE Plasma: borde negro grueso, colores planos y sombra sólida.
Para instalarlo, extrae `Sticker-1.0.0.tar.xz` en `~/.local/share/icons` y elige **Sticker** en
Preferencias del sistema → Colores y temas → Iconos. Lo que el tema no dibuja se hereda de Breeze.
Licencia CC BY-SA 4.0.
