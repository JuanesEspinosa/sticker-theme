# Sticker cursors

X11 cursor theme in the Sticker style: white fill, thick black outline and a solid drop shadow, with
color accents for states (busy, link, copy, help, not allowed). 32 cursors in 5 sizes
(24, 32, 48, 64, 96 px) plus 98 aliases for CSS, X11 and toolkit hash names. "Wait" and "progress"
are animated.

![Sticker cursors on light and dark backgrounds](docs/preview.png)

## Install

Download `Sticker-cursors-<version>.tar.xz` from the [Releases](https://github.com/JuanesEspinosa/sticker-theme/releases) page, then:

```sh
mkdir -p ~/.icons
tar -xJf Sticker-cursors-1.0.0.tar.xz -C ~/.icons
plasma-apply-cursortheme Sticker-cursors   # or System Settings → Colors & Themes → Cursors
```

`~/.icons` rather than `~/.local/share/icons`: on some distros (Debian 13, for one) libXcursor only
searches `~/.icons`, `/usr/share/icons` and `/usr/share/pixmaps`, and Plasma lists cursors the same way.
Missing shapes fall back to Breeze (`breeze_cursors`).

## Build from source

Requirements: Python 3, `xcursorgen` (package `x11-apps`) and `cairosvg` in a local venv.

```sh
python3 -m venv .venv && .venv/bin/pip install cairosvg
.venv/bin/python -I build.py   # build/Sticker-cursors/ + build/png/
python3 -I tools/check.py      # validates every Xcursor file and alias against the catalog
./install.sh                   # build, check, install into ~/.icons and apply (--revert: back to Breeze)
./package.sh                   # dist/Sticker-cursors-<version>.tar.xz
tools/preview.sh               # regenerate docs/preview.png (needs Chrome)
```

Drawings are in `src/shapes.py` (32×32 canvas), the shared style in `src/style.py`, and names,
hotspots and aliases in `src/catalog.py`.

## License

[CC BY-SA 4.0](../LICENSE) © 2026 JuanesEspinosa.
