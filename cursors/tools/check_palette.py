"""Valida los colores de cada variante: cada papel del dibujo (relleno, contorno, sombra, detalle) tiene
en los PNG compilados exactamente el color de la spec, en todos los cursores (frame 0, 48 px).

Cada cursor se dibuja con una paleta centinela (un color unico por papel). Un pixel opaco que sale
exactamente del color centinela es "puro" de ese papel; en el PNG compilado ese pixel tiene que tener
el color esperado. Los colores esperados son una tabla propia copiada de la spec (no se importan de
style.py), para que un cambio de paleta no pase sin que se note. Sale con codigo 1 si algo falla.

Uso: cursors/.venv/bin/python -I cursors/tools/check_palette.py   (corre build.py antes)
"""
import io
import sys
from pathlib import Path

import cairocffi
import cairosvg

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
from catalog import CATALOG, THEMES  # noqa: E402
from style import Palette, render  # noqa: E402

PNG_DIR = ROOT / "build" / "png"
SIZE = 48
OPAQUE = 255
INK = (0x1A, 0x1A, 0x1A)
WHITE = (0xFF, 0xFF, 0xFF)
EXPECTED = {  # de specs/cursor-black/spec.md
    "Sticker-cursors": {"fill": WHITE, "outline": INK, "shadow": INK, "detail": INK},
    "Sticker-cursors-black": {"fill": INK, "outline": WHITE, "shadow": INK, "detail": WHITE},
}
SENTINEL = Palette(fill="#ff0001", outline="#00ff02", shadow="#0003ff", detail="#ff04ff")
# Diferencia maxima por canal: el antialias de cairo puede redondear un nivel distinto entre la paleta
# centinela y la real (visto: 25 en vez de 26 en un pixel de crosshair). Un cambio de paleta real es mucho
# mayor (#3a3a3a frente a #1a1a1a ya son 32 niveles).
COLOR_TOLERANCE = 2
MIN_PIXELS = {"fill": 1000, "outline": 1000, "shadow": 500, "detail": 50}  # en los 32 cursores


def hex_rgb(color: str) -> tuple[int, int, int]:
    return tuple(int(color[i:i + 2], 16) for i in (1, 3, 5))  # type: ignore[return-value]


def read_pixels(png: bytes) -> list[tuple[int, int, int, int]]:
    """Pixeles RGBA de un PNG de SIZE x SIZE (cairo guarda ARGB32 premultiplicado, little-endian)."""
    surface = cairocffi.ImageSurface.create_from_png(io.BytesIO(png))
    if (surface.get_width(), surface.get_height()) != (SIZE, SIZE):
        raise ValueError(f"tamano {surface.get_width()}x{surface.get_height()} != {SIZE}x{SIZE}")
    data, stride = bytes(surface.get_data()), surface.get_stride()
    return [(data[o + 2], data[o + 1], data[o], data[o + 3])
            for y in range(SIZE) for o in range(y * stride, y * stride + SIZE * 4, 4)]


def sentinel_roles(frame) -> list[str | None]:
    """Papel de cada pixel del dibujo con la paleta centinela (None si no es un pixel puro)."""
    role_of = {hex_rgb(getattr(SENTINEL, role)): role for role in MIN_PIXELS}
    png = cairosvg.svg2png(bytestring=render(frame, SENTINEL).encode(), output_width=SIZE, output_height=SIZE)
    return [role_of.get((r, g, b)) if a == OPAQUE else None for r, g, b, a in read_pixels(png)]


def matches(pixel: tuple[int, int, int, int], expected: tuple[int, int, int]) -> bool:
    return pixel[3] == OPAQUE and all(abs(c - e) <= COLOR_TOLERANCE for c, e in zip(pixel[:3], expected))


def first_frame(cur):
    drawn = cur.draw()
    return drawn[0] if isinstance(drawn, list) else drawn


def check_theme(name: str, expected: dict[str, tuple[int, int, int]]) -> list[str]:
    counts = dict.fromkeys(MIN_PIXELS, 0)
    errors = []
    for cur in CATALOG:
        path = PNG_DIR / name / cur.name / f"{SIZE}_00.png"
        try:
            got = read_pixels(path.read_bytes())
        except (OSError, ValueError, cairocffi.CairoError) as err:
            errors.append(f"{cur.name}: no pude leer {path}: {err}")
            continue
        for i, role in enumerate(sentinel_roles(first_frame(cur))):
            if role is None:
                continue
            counts[role] += 1
            if not matches(got[i], expected[role]):
                errors.append(f"{cur.name}: {role} en ({i % SIZE},{i // SIZE}) es {got[i]}, esperado {expected[role]}")
    errors += [f"muestra insuficiente de {role}: {n} < {MIN_PIXELS[role]}"
               for role, n in counts.items() if n < MIN_PIXELS[role]]
    print(f"{name}: pixeles puros por papel {counts}, {len(errors)} errores")
    return errors


def main() -> int:
    errors = [f"variante sin colores esperados en check_palette.py: {t.name}"
              for t in THEMES if t.name not in EXPECTED]
    errors += [f"falta la variante en catalog.THEMES: {name}"
               for name in EXPECTED if name not in {t.name for t in THEMES}]
    for name, expected in EXPECTED.items():
        errors += check_theme(name, expected)
    for e in errors[:20]:
        print("FAIL", e)
    if len(errors) > 20:
        print(f"FAIL ... y {len(errors) - 20} mas")
    print("PASS" if not errors else f"FAIL ({len(errors)} errores)")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
