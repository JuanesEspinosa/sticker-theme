# Sticker cursors

X11 cursor theme in the Sticker style, in two variants:

- **Sticker Cursors** (`Sticker-cursors`): white fill, thick black outline and a solid drop shadow.
- **Sticker Cursors Black** (`Sticker-cursors-black`): near-black fill, thick white outline and a solid
  dark shadow, so it stands out on both light and dark backgrounds.

Both have color accents for states (busy, link, copy, help, not allowed), 32 cursors in 5 sizes
(24, 32, 48, 64, 96 px) and 98 aliases for CSS, X11 and toolkit hash names. "Wait" and "progress"
are animated.

![Sticker cursors on light and dark backgrounds](docs/preview.png)

![Sticker cursors black on light and dark backgrounds](docs/preview-black.png)

## Install

Download `Sticker-cursors-<version>.tar.xz` (white) or `Sticker-cursors-black-<version>.tar.xz`
(black) from the [Releases](https://github.com/JuanesEspinosa/sticker-theme/releases) page, then:

```sh
mkdir -p ~/.icons
tar -xJf Sticker-cursors-black-1.1.0.tar.xz -C ~/.icons
plasma-apply-cursortheme Sticker-cursors-black   # or System Settings → Colors & Themes → Cursors
```

`~/.icons` rather than `~/.local/share/icons`: on some distros (Debian 13, for one) libXcursor only
searches `~/.icons`, `/usr/share/icons` and `/usr/share/pixmaps`, and Plasma lists cursors the same way.
Missing shapes fall back to Breeze (`breeze_cursors`).

Apps that do not read Plasma's settings use the libXcursor `default` theme. If you don't have
`~/.icons/default/index.theme`, those apps fall back to Adwaita. To fix that, create it with:

```ini
[Icon Theme]
Inherits=Sticker-cursors-black
Hidden=true
```

`Hidden=true` keeps it out of Plasma's cursor list. `install.sh` (below) does all of this for you.
Picking a cursor in System Settings does not update this file, so switch variants with
`./install.sh white` or `./install.sh black` to keep every app in sync.

## Build from source

Requirements: Python 3, `xcursorgen` (package `x11-apps`) and `cairosvg` in a local venv.

```sh
python3 -m venv .venv && .venv/bin/pip install cairosvg
.venv/bin/python -I build.py   # build/Sticker-cursors/, build/Sticker-cursors-black/ + build/png/<theme>/
python3 -I tools/check.py      # validates every Xcursor file and alias of both variants
.venv/bin/python -I tools/check_palette.py   # fill/outline/shadow/detail colors match the spec
./install.sh [white|black] [--size N]   # build, check, install both into ~/.icons and apply one
./install.sh --revert          # back to Breeze
./package.sh                   # dist/Sticker-cursors-<version>.tar.xz + Sticker-cursors-black-<version>.tar.xz
tools/preview.sh               # regenerate docs/preview.png and docs/preview-black.png (needs Chrome)
```

`install.sh` applies the white variant at size 32 by default; `--size` takes 24, 32, 48, 64 or 96. It
also writes `~/.icons/default/index.theme` pointing at the chosen variant, and `--revert` removes it
(only if `install.sh` wrote it). Apps that were already open (kitty, for example) pick up the new
cursor once you reopen them.

Drawings are in `src/shapes.py` (32×32 canvas), the shared style and both color palettes in
`src/style.py`, and the variants, names, hotspots and aliases in `src/catalog.py`.

## License

[CC BY-SA 4.0](../LICENSE) © 2026 JuanesEspinosa.
