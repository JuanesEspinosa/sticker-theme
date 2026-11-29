"""Genera el tema de cursor: SVG -> PNG (cairosvg) -> Xcursor (xcursorgen) + alias + index.theme.

Uso: cursors/.venv/bin/python -I cursors/build.py
Salida: cursors/build/Sticker-cursors/ (tema listo para ~/.local/share/icons) y build/png/ (frames).
"""
import shutil
import subprocess
import sys
from pathlib import Path

import cairosvg

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "src"))

from catalog import CATALOG, Cursor  # noqa: E402
from style import CANVAS, render  # noqa: E402

THEME_NAME = "Sticker-cursors"
THEME_VERSION = "1.0.0"
SIZES = (24, 32, 48, 64, 96)
BUILD = ROOT / "build"
PNG_DIR = BUILD / "png"
THEME_DIR = BUILD / THEME_NAME


def validate_catalog(catalog: tuple[Cursor, ...]) -> None:
    """Falla si un nombre o alias se repite (dos cursores pelearian por el mismo archivo)."""
    seen: dict[str, str] = {}
    for cur in catalog:
        for name in (cur.name, *cur.aliases):
            if name in seen:
                raise SystemExit(f"Nombre repetido: {name!r} en {cur.name} y {seen[name]}")
            seen[name] = cur.name
        x, y = cur.hotspot
        if not (0 <= x < CANVAS and 0 <= y < CANVAS):
            raise SystemExit(f"Hotspot fuera del lienzo en {cur.name}: {cur.hotspot}")


def frames_of(cur: Cursor) -> list:
    drawn = cur.draw()
    return drawn if isinstance(drawn, list) else [drawn]


def scaled_hotspot(hotspot: tuple[float, float], size: int) -> tuple[int, int]:
    return tuple(min(size - 1, round(v * size / CANVAS)) for v in hotspot)  # type: ignore[return-value]


def rasterize(cur: Cursor) -> list[str]:
    """Escribe los PNG de un cursor y devuelve las lineas de configuracion de xcursorgen."""
    out = PNG_DIR / cur.name
    out.mkdir(parents=True, exist_ok=True)
    frames = frames_of(cur)
    lines = []
    for size in SIZES:
        xhot, yhot = scaled_hotspot(cur.hotspot, size)
        for i, frame in enumerate(frames):
            png = out / f"{size}_{i:02d}.png"
            cairosvg.svg2png(bytestring=render(frame).encode(), write_to=str(png),
                             output_width=size, output_height=size)
            delay = f" {cur.delay_ms}" if len(frames) > 1 else ""
            lines.append(f"{size} {xhot} {yhot} {png}{delay}")
    return lines


def build_cursor(cur: Cursor, cursors_dir: Path) -> None:
    config = PNG_DIR / cur.name / "xcursor.cfg"
    lines = rasterize(cur)
    config.write_text("\n".join(lines) + "\n")
    subprocess.run(["xcursorgen", str(config), str(cursors_dir / cur.name)], check=True)
    for alias in cur.aliases:
        (cursors_dir / alias).symlink_to(cur.name)


def write_index_theme() -> None:
    (THEME_DIR / "index.theme").write_text(
        f"# {THEME_NAME} {THEME_VERSION} by JuanesEspinosa — CC BY-SA 4.0\n"
        "[Icon Theme]\n"
        "Name=Sticker Cursors\n"
        "Comment=Sticker-style cursors: white fill, thick black outline, solid shadow\n"
        "Inherits=breeze_cursors\n"
    )


def main() -> None:
    if shutil.which("xcursorgen") is None:
        raise SystemExit("Falta xcursorgen (paquete x11-apps)")
    validate_catalog(CATALOG)
    shutil.rmtree(BUILD, ignore_errors=True)
    cursors_dir = THEME_DIR / "cursors"
    cursors_dir.mkdir(parents=True)
    for cur in CATALOG:
        build_cursor(cur, cursors_dir)
    write_index_theme()
    aliases = sum(len(c.aliases) for c in CATALOG)
    print(f"{THEME_NAME}: {len(CATALOG)} cursores + {aliases} alias en {THEME_DIR}")


if __name__ == "__main__":
    main()
