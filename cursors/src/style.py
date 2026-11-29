"""Estilo sticker para cursores: piezas SVG comunes sobre un lienzo de 32x32 unidades.

Cada forma se describe con "partes": siluetas con relleno y contorno negro. La sombra solida se
genera repitiendo esas siluetas en negro, desplazadas, debajo del dibujo.
"""
from dataclasses import dataclass, field

CANVAS = 32
INK = "#1a1a1a"
WHITE = "#ffffff"
SKY = "#74BDF2"
YELLOW = "#FFD166"
GREEN = "#5DD879"
RED = "#E5484D"
OUTLINE = 2.0
SHADOW_DX = 1.4
SHADOW_DY = 1.6


@dataclass(frozen=True)
class Part:
    """Una pieza del dibujo. `kind` es 'fill' (silueta rellena) o 'stroke' (trazo con contorno)."""

    d: str
    fill: str = WHITE
    kind: str = "fill"
    width: float = 2.0  # solo para 'stroke': grosor del color (el contorno negro suma 2*OUTLINE)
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
        ink_w = part.width + 2 * OUTLINE
        return (
            f'<path d="{part.d}" fill="none" stroke="{INK}" stroke-width="{ink_w}"{tr}/>'
            f'<path d="{part.d}" fill="none" stroke="{part.fill}" stroke-width="{part.width}"{tr}/>'
        )
    return f'<path d="{part.d}" fill="{part.fill}" stroke="{INK}" stroke-width="{OUTLINE}"{tr}/>'


def _shadow_svg(part: Part) -> str:
    tr = _attr_transform(part.transform)
    if part.kind == "stroke":
        return f'<path d="{part.d}" fill="none" stroke="{INK}" stroke-width="{part.width + 2 * OUTLINE}"{tr}/>'
    return f'<path d="{part.d}" fill="{INK}" stroke="{INK}" stroke-width="{OUTLINE}"{tr}/>'


def render(drawing: Drawing) -> str:
    """Devuelve el SVG completo (32x32) de un dibujo, con sombra solida."""
    shadow = "".join(_shadow_svg(p) for p in drawing.parts)
    body = "".join(_part_svg(p) for p in drawing.parts)
    details = "".join(drawing.details)
    outer = _attr_transform(drawing.transform)
    return (
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {CANVAS} {CANVAS}" '
        f'width="{CANVAS}" height="{CANVAS}">'
        f'<g stroke-linejoin="round" stroke-linecap="round"{outer}>'
        f'<g transform="translate({SHADOW_DX} {SHADOW_DY})">{shadow}</g>'
        f"{body}{details}</g></svg>"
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
