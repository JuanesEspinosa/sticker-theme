"""Estilo sticker para cursores: piezas SVG comunes sobre un lienzo de 32x32 unidades.

Cada forma se describe con "partes": siluetas con relleno y contorno. La sombra solida se genera
repitiendo esas siluetas, desplazadas, debajo del dibujo. Los colores neutros (relleno, contorno,
sombra y trazos sobre el relleno) no estan fijos: las formas usan tokens (FILL, DETAIL) que `render`
resuelve con una Palette. Los acentos de color no cambian entre paletas.
"""
from dataclasses import dataclass, field, fields

CANVAS = 32
INK = "#1a1a1a"
WHITE = "#ffffff"
SKY = "#74BDF2"
YELLOW = "#FFD166"
GREEN = "#5DD879"
RED = "#E5484D"
OUTLINE_WIDTH = 2.0
SHADOW_DX = 1.4
SHADOW_DY = 1.6
TOKEN_PREFIX = "palette:"
FILL = TOKEN_PREFIX + "fill"  # color del relleno
DETAIL = TOKEN_PREFIX + "detail"  # trazos dibujados sobre el relleno
OUTLINE = TOKEN_PREFIX + "outline"
SHADOW = TOKEN_PREFIX + "shadow"


@dataclass(frozen=True)
class Palette:
    """Colores neutros de una variante. Cada campo reemplaza el token del mismo nombre."""

    fill: str
    outline: str
    shadow: str
    detail: str


WHITE_PALETTE = Palette(fill=WHITE, outline=INK, shadow=INK, detail=INK)
BLACK_PALETTE = Palette(fill=INK, outline=WHITE, shadow=INK, detail=WHITE)


@dataclass(frozen=True)
class Part:
    """Una pieza del dibujo. `kind` es 'fill' (silueta rellena) o 'stroke' (trazo con contorno)."""

    d: str
    fill: str = FILL
    kind: str = "fill"
    width: float = 2.0  # solo para 'stroke': grosor del color (el contorno suma 2*OUTLINE_WIDTH)
    transform: str = ""


@dataclass(frozen=True)
class Drawing:
    parts: tuple[Part, ...]
    details: tuple[str, ...] = field(default_factory=tuple)  # SVG suelto encima, sin sombra
    transform: str = ""  # se aplica a todo (sombra incluida va desplazada aparte)


def _attr_transform(transform: str) -> str:
    return f' transform="{transform}"' if transform else ""


def _part_svg(part: Part) -> str:
    tr = _attr_transform(part.transform)
    if part.kind == "stroke":
        ink_w = part.width + 2 * OUTLINE_WIDTH
        return (
            f'<path d="{part.d}" fill="none" stroke="{OUTLINE}" stroke-width="{ink_w}"{tr}/>'
            f'<path d="{part.d}" fill="none" stroke="{part.fill}" stroke-width="{part.width}"{tr}/>'
        )
    return f'<path d="{part.d}" fill="{part.fill}" stroke="{OUTLINE}" stroke-width="{OUTLINE_WIDTH}"{tr}/>'


def _shadow_svg(part: Part) -> str:
    tr = _attr_transform(part.transform)
    if part.kind == "stroke":
        width = part.width + 2 * OUTLINE_WIDTH
        return f'<path d="{part.d}" fill="none" stroke="{SHADOW}" stroke-width="{width}"{tr}/>'
    return f'<path d="{part.d}" fill="{SHADOW}" stroke="{SHADOW}" stroke-width="{OUTLINE_WIDTH}"{tr}/>'


def _resolve(svg: str, palette: Palette) -> str:
    """Cambia cada token de color por su valor en la paleta (devuelve un SVG nuevo)."""
    for f in fields(palette):
        svg = svg.replace(TOKEN_PREFIX + f.name, getattr(palette, f.name))
    if TOKEN_PREFIX in svg:
        raise ValueError(f"token de color sin resolver en el SVG: {svg[svg.index(TOKEN_PREFIX):][:40]!r}")
    return svg


def render(drawing: Drawing, palette: Palette) -> str:
    """Devuelve el SVG completo (32x32) de un dibujo con la paleta dada, con sombra solida."""
    shadow = "".join(_shadow_svg(p) for p in drawing.parts)
    body = "".join(_part_svg(p) for p in drawing.parts)
    details = "".join(drawing.details)
    outer = _attr_transform(drawing.transform)
    return _resolve(
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {CANVAS} {CANVAS}" '
        f'width="{CANVAS}" height="{CANVAS}">'
        f'<g stroke-linejoin="round" stroke-linecap="round"{outer}>'
        f'<g transform="translate({SHADOW_DX} {SHADOW_DY})">{shadow}</g>'
        f"{body}{details}</g></svg>",
        palette,
    )


def combine(*drawings: Drawing) -> Drawing:
    """Une varios dibujos en uno (las sombras de todos quedan debajo de todos los cuerpos)."""
    parts = tuple(p for d in drawings for p in d.parts)
    details = tuple(x for d in drawings for x in d.details)
    return Drawing(parts=parts, details=details)


def rotated(drawing: Drawing, degrees: float) -> Drawing:
    """Rota cada pieza alrededor del centro del lienzo (la sombra sigue cayendo abajo a la derecha)."""
    tr = f"rotate({degrees} {CANVAS / 2} {CANVAS / 2})"
    parts = tuple(Part(p.d, p.fill, p.kind, p.width, f"{tr} {p.transform}".strip()) for p in drawing.parts)
    details = tuple(f'<g transform="{tr}">{x}</g>' for x in drawing.details)
    return Drawing(parts=parts, details=details)
