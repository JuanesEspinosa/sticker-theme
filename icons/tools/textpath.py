"""Convierte un texto corto en el atributo `d` de un <path> SVG, centrado en una caja.

Uso: textpath.py <texto> <cx> <cy> <alto_mayusculas> <ancho_max>
El texto se escala para que las mayusculas midan <alto_mayusculas>; si el ancho
resultante supera <ancho_max>, se reduce hasta caber. Coordenadas en el viewBox 64x64.
"""
import sys
from pathlib import Path

from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.pens.transformPen import TransformPen
from fontTools.ttLib import TTFont

FONT_PATH = Path.home() / ".local/share/fonts/JetBrainsMonoNerd/JetBrainsMonoNerdFontMono-ExtraBold.ttf"


def text_to_path(text: str, cx: float, cy: float, cap_height: float, max_width: float) -> str:
    font = TTFont(str(FONT_PATH))
    glyph_set = font.getGlyphSet()
    cmap = font.getBestCmap()
    font_cap = font["OS/2"].sCapHeight or font["head"].unitsPerEm * 0.7

    names = []
    for ch in text:
        if ord(ch) not in cmap:
            raise SystemExit(f"La fuente no tiene el caracter {ch!r}")
        names.append(cmap[ord(ch)])
    advance = sum(glyph_set[n].width for n in names)

    scale = cap_height / font_cap
    if advance * scale > max_width:
        scale = max_width / advance

    pen = SVGPathPen(glyph_set)
    x = cx - advance * scale / 2
    baseline = cy + font_cap * scale / 2
    for name in names:
        # Escala y voltea el eje Y (las fuentes crecen hacia arriba, SVG hacia abajo).
        glyph_set[name].draw(TransformPen(pen, (scale, 0, 0, -scale, x, baseline)))
        x += glyph_set[name].width * scale
    return pen.getCommands()


def main() -> None:
    if len(sys.argv) != 6:
        raise SystemExit(__doc__)
    text = sys.argv[1]
    cx, cy, cap, max_w = (float(v) for v in sys.argv[2:])
    print(text_to_path(text, cx, cy, cap, max_w))


if __name__ == "__main__":
    main()
