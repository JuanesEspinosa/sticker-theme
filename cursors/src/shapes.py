"""Dibujos de cada forma de cursor (lienzo 32x32). Cada funcion devuelve un Drawing o, si es
animada, una lista de Drawing (frames).

Colores: FILL y DETAIL (relleno y trazos sobre el relleno) los resuelve la paleta de cada variante.
Los glifos dentro de una insignia de color o sobre el lapiz usan INK/WHITE fijos: su contraste es con
ese color, que no cambia entre variantes."""
from style import DETAIL, GREEN, INK, OUTLINE, RED, SKY, WHITE, YELLOW, Drawing, Part, combine, rotated

SPINNER_FRAMES = 12


def circle(cx: float, cy: float, r: float) -> str:
    return f"M{cx - r} {cy} a{r} {r} 0 1 0 {2 * r} 0 a{r} {r} 0 1 0 {-2 * r} 0 Z"


def line(d: str, color: str, width: float = 1.6) -> str:
    return f'<path d="{d}" fill="none" stroke="{color}" stroke-width="{width}" stroke-linecap="round"/>'


# Flechas
ARROW_D = "M4 3 L4 24 L9 19.5 L12.5 27.5 L16 26 L12.6 18.2 L19 18 Z"


def arrow() -> Drawing:
    return Drawing(parts=(Part(ARROW_D),))


def right_arrow_ptr() -> Drawing:
    return Drawing(parts=(Part(ARROW_D, transform="translate(32 0) scale(-1 1)"),))


def center_ptr() -> Drawing:
    return Drawing(parts=(Part("M16 3 L25 25 L16 20.5 L7 25 Z"),))


SINGLE_ARROW_D = "M16 3 L25.5 13 L19.5 13 L19.5 28 L12.5 28 L12.5 13 L6.5 13 Z"


def single_arrow(degrees: float) -> Drawing:
    return rotated(Drawing(parts=(Part(SINGLE_ARROW_D),)), degrees)


# Insignias (flecha + circulo de estado abajo a la derecha)
BADGE_X, BADGE_Y, BADGE_R = 24.2, 24.6, 6.0


def badge(color: str, *glyph: str) -> Drawing:
    return Drawing(parts=(Part(circle(BADGE_X, BADGE_Y, BADGE_R), color),), details=glyph)


def with_badge(color: str, *glyph: str) -> Drawing:
    return combine(arrow(), badge(color, *glyph))


def help_cursor() -> Drawing:
    q = line("M22.2 23 Q22.2 20.8 24.2 20.8 Q26.3 20.8 26.3 22.6 Q26.3 24 24.3 24.7 L24.3 25.6", WHITE, 1.8)
    dot = f'<circle cx="24.3" cy="27.7" r="1.05" fill="{WHITE}"/>'
    return with_badge(SKY, q, dot)


def context_menu() -> Drawing:
    lines = line("M21.4 22.4 L27 22.4 M21.4 24.6 L27 24.6 M21.4 26.8 L27 26.8", INK, 1.3)
    return with_badge(YELLOW, lines)


def copy_cursor() -> Drawing:
    return with_badge(GREEN, line("M24.2 21.4 L24.2 27.8 M21 24.6 L27.4 24.6", INK, 1.8))


def alias_cursor() -> Drawing:
    glyph = line("M21.5 27 Q21.5 22.4 26 22.4 M24.2 20.6 L26.2 22.4 L24.2 24.2", INK, 1.6)
    return with_badge(SKY, glyph)


# Esperas animadas
def spinner(cx: float, cy: float, r: float, frame: int) -> Drawing:
    angle = frame * 360 / SPINNER_FRAMES
    arc_r = r * 0.62
    arc = (
        f'<path d="M{cx} {cy - arc_r} A{arc_r} {arc_r} 0 0 1 {cx + arc_r} {cy}" fill="none" '
        f'stroke="{SKY}" stroke-width="{r * 0.42}" stroke-linecap="round" '
        f'transform="rotate({angle} {cx} {cy})"/>'
    )
    hub = f'<circle cx="{cx}" cy="{cy}" r="{r * 0.18}" fill="{DETAIL}"/>'
    return Drawing(parts=(Part(circle(cx, cy, r)),), details=(arc, hub))


def wait_frames() -> list[Drawing]:
    return [spinner(16, 16, 11, i) for i in range(SPINNER_FRAMES)]


def progress_frames() -> list[Drawing]:
    return [combine(arrow(), spinner(BADGE_X, BADGE_Y, BADGE_R, i)) for i in range(SPINNER_FRAMES)]


# Texto y precision
IBEAM_D = "M12 5 L20 5 M16 5 L16 27 M12 27 L20 27"


def text_cursor() -> Drawing:
    return Drawing(parts=(Part(IBEAM_D, kind="stroke", width=2.0),))


def vertical_text() -> Drawing:
    return rotated(text_cursor(), 90)


def crosshair() -> Drawing:
    d = "M16 3 L16 12 M16 20 L16 29 M3 16 L12 16 M20 16 L29 16"
    return Drawing(parts=(Part(d, kind="stroke", width=2.0), Part(circle(16, 16, 1.6))))


CELL_D = "M13 4 L19 4 L19 13 L28 13 L28 19 L19 19 L19 28 L13 28 L13 19 L4 19 L4 13 L13 13 Z"


def cell() -> Drawing:
    return Drawing(parts=(Part(CELL_D),))


def x_cursor() -> Drawing:
    return Drawing(parts=(Part("M7.5 7.5 L24.5 24.5 M24.5 7.5 L7.5 24.5", kind="stroke", width=4.0),))


def not_allowed() -> Drawing:
    ring = (
        f'<circle cx="16" cy="16" r="8" fill="none" stroke="{RED}" stroke-width="4.4"/>'
        f'<path d="M10.5 21.5 L21.5 10.5" stroke="{RED}" stroke-width="4.4"/>'
    )
    inner = f'<circle cx="16" cy="16" r="5.6" fill="none" stroke="{DETAIL}" stroke-width="1"/>'
    return Drawing(parts=(Part(circle(16, 16, 12)),), details=(ring, inner))


# Mover y agarrar
MOVE_D = (
    "M16 3 L21 8.5 L18 8.5 L18 14 L23.5 14 L23.5 11 L29 16 L23.5 21 L23.5 18 L18 18 L18 23.5 "
    "L21 23.5 L16 29 L11 23.5 L14 23.5 L14 18 L8.5 18 L8.5 21 L3 16 L8.5 11 L8.5 14 L14 14 "
    "L14 8.5 L11 8.5 Z"
)


def move() -> Drawing:
    return Drawing(parts=(Part(MOVE_D),))


PALM_D = "M8 15.5 L25 15.5 L25 21 Q25 28 18 28.5 L15 28.5 Q9 28 8 22 Z"
THUMB = Part("M3.5 15 Q3.5 13 5.5 13 Q7.5 13 7.5 15 L7.5 22 L3.5 22 Z", transform="rotate(-35 5.5 19)")


def finger(x: float, top: float, bottom: float = 18.0) -> Part:
    return Part(f"M{x} {top + 2} Q{x} {top} {x + 2} {top} Q{x + 4} {top} {x + 4} {top + 2} L{x + 4} {bottom} L{x} {bottom} Z")


def grab() -> Drawing:
    fingers = (finger(8.5, 6.5), finger(12.5, 4), finger(16.5, 4.8), finger(20.5, 7.5))
    return Drawing(parts=(THUMB, *fingers, Part(PALM_D)))


def grabbing() -> Drawing:
    fingers = (finger(8.5, 12), finger(12.5, 11), finger(16.5, 11.3), finger(20.5, 12.4))
    return Drawing(parts=(*fingers, Part(PALM_D)))


HAND_D = (
    "M10.5 5 Q10.5 3 12.5 3 Q14.5 3 14.5 5 L14.5 13 Q16.5 12 18 13.5 Q20 12.5 21.5 14 "
    "Q23.5 13.5 24.5 15.5 L24.5 21 Q24.5 27 18.5 28.5 L14 28.5 Q10 28.5 8 25 L5.5 20.5 "
    "Q4.8 18.8 6.5 18 Q8 17.5 9 19 L10.5 21 Z"
)


def pointer() -> Drawing:
    knuckles = line("M18 13.8 L18 17.2 M21.5 14.2 L21.5 17.6", DETAIL, 1.4)
    return Drawing(parts=(Part(HAND_D),), details=(knuckles,))


# Redimensionar
DOUBLE_D = "M3 16 L9 10 L9 14 L23 14 L23 10 L29 16 L23 22 L23 18 L9 18 L9 22 Z"
SPLIT_BAR = Part("M14.3 4.5 L17.7 4.5 L17.7 27.5 L14.3 27.5 Z")


def double_arrow(degrees: float) -> Drawing:
    return rotated(Drawing(parts=(Part(DOUBLE_D),)), degrees)


def split(degrees: float) -> Drawing:
    return rotated(Drawing(parts=(Part(DOUBLE_D), SPLIT_BAR)), degrees)


# Herramientas
def magnifier(sign: str) -> Drawing:
    glyph = "M9.5 13 L16.5 13" + (" M13 9.5 L13 16.5" if sign == "+" else "")
    return Drawing(
        parts=(Part("M19 19 L27 27", kind="stroke", width=3.6, fill=OUTLINE), Part(circle(13, 13, 8.5))),
        details=(line(glyph, DETAIL, 2.0),),
    )


def pencil() -> Drawing:
    body = Part("M6 21 L22 5 Q24 3 26 5 L27 6 Q29 8 27 10 L11 26 Z", YELLOW)
    tip = Part("M4 28 L6 21 L11 26 Z", "#F2D3A2")
    lead = f'<path d="M4 28 L4.9 24.9 L7.1 27.1 Z" fill="{INK}"/>'
    band = line("M19.6 7.4 L24.6 12.4", INK, 1.6)
    return Drawing(parts=(body, tip), details=(lead, band))
