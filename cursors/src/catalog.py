"""Catalogo del tema: las variantes (THEMES) y cada cursor con su nombre X11 principal, hotspot (en
unidades del lienzo de 32), el dibujo y los alias (nombres CSS, X11 clasicos y hashes que usan
Qt/GTK/Firefox)."""
from dataclasses import dataclass
from typing import Callable

import shapes as s
from style import BLACK_PALETTE, WHITE_PALETTE, Palette


@dataclass(frozen=True)
class Theme:
    name: str  # directorio del tema (nombre que usan Plasma y libXcursor)
    title: str  # Name= de index.theme
    comment: str
    palette: Palette


THEMES: tuple[Theme, ...] = (
    Theme("Sticker-cursors", "Sticker Cursors",
          "Sticker-style cursors: white fill, thick black outline, solid shadow", WHITE_PALETTE),
    Theme("Sticker-cursors-black", "Sticker Cursors Black",
          "Sticker-style cursors: black fill, thick white outline, solid shadow", BLACK_PALETTE),
)


@dataclass(frozen=True)
class Cursor:
    name: str
    hotspot: tuple[float, float]
    draw: Callable[[], object]  # Drawing o list[Drawing] (animado)
    aliases: tuple[str, ...] = ()
    delay_ms: int = 60  # solo animados


CATALOG: tuple[Cursor, ...] = (
    Cursor("left_ptr", (4, 3), s.arrow, ("default", "arrow", "top_left_arrow", "left_arrow")),
    Cursor("hand2", (12.5, 3), s.pointer, (
        "pointer", "hand", "hand1", "pointing_hand",
        "e29285e634086352946a0e7090d73106", "9d800788f1b08800ae810202380a0822")),
    Cursor("xterm", (16, 16), s.text_cursor, ("text", "ibeam")),
    Cursor("vertical-text", (16, 16), s.vertical_text),
    Cursor("watch", (16, 16), s.wait_frames, ("wait",)),
    Cursor("left_ptr_watch", (4, 3), s.progress_frames, (
        "progress", "half-busy", "00000000000000020006000e7e9ffc3f",
        "08e8e1c95fe2fc01f976f1e063a24ccd", "3ecb610c1bf2410f44200f48c40d3599")),
    Cursor("crosshair", (16, 16), s.crosshair, ("cross", "tcross", "cross_reverse", "diamond_cross")),
    Cursor("cell", (16, 16), s.cell, ("plus",)),
    Cursor("not-allowed", (16, 16), s.not_allowed, (
        "circle", "crossed_circle", "forbidden", "no-drop", "dnd-no-drop", "dnd-none",
        "03b6e0fcb3499374a867c041f52298f0")),
    Cursor("question_arrow", (4, 3), s.help_cursor, (
        "help", "whats_this", "left_ptr_help",
        "5c6cd98b3f3ebcb1f9c7f1c204630408", "d9ce0ab605698f320427677b458ad60b")),
    Cursor("context-menu", (4, 3), s.context_menu),
    Cursor("copy", (4, 3), s.copy_cursor, (
        "dnd-copy", "1081e37283d90000800003c07f3ef6bf", "6407b0e94181790501fd1e167b474872",
        "b66166c04f8c3109214a4fbd64a50fc8")),
    Cursor("alias", (4, 3), s.alias_cursor, (
        "link", "dnd-link", "3085a0e285430894940527032f8b26df", "640fb0e74195791501fd1ed57b41487f",
        "a2a266d0498c3104214a47bd64ab0fc8")),
    Cursor("fleur", (16, 16), s.move, (
        "move", "size_all", "all-scroll", "4498f0e0c1937ffe01fd06f973665830",
        "9081237383d90e509aa00f00170e968f")),
    Cursor("openhand", (16, 12), s.grab, (
        "grab", "5aca4d189052212118709018842178c0", "208530c400c041818281048008011002")),
    Cursor("closedhand", (16, 16), s.grabbing, ("grabbing", "dnd-move", "fcf21c00b30f7e3f83fe0dfd12e71cff")),
    Cursor("sb_h_double_arrow", (16, 16), lambda: s.double_arrow(0), (
        "ew-resize", "h_double_arrow", "size_hor", "e-resize", "w-resize", "left_side", "right_side",
        "028006030e0e7ebffc7f7070c0600140", "14fef782d02440884392942c11205230")),
    Cursor("sb_v_double_arrow", (16, 16), lambda: s.double_arrow(90), (
        "ns-resize", "v_double_arrow", "size_ver", "n-resize", "s-resize", "top_side", "bottom_side",
        "00008160000006810000408080010102", "2870a09082c103050810ffdffffe0204")),
    Cursor("fd_double_arrow", (16, 16), lambda: s.double_arrow(45), (
        "nwse-resize", "size_fdiag", "top_left_corner", "bottom_right_corner", "nw-resize", "se-resize",
        "c7088f0f3e6c8088236ef8e1e3e70000")),
    Cursor("bd_double_arrow", (16, 16), lambda: s.double_arrow(-45), (
        "nesw-resize", "size_bdiag", "top_right_corner", "bottom_left_corner", "ne-resize", "sw-resize",
        "fcf1c3c7cd4491d801f1e1c78f100000")),
    Cursor("col-resize", (16, 16), lambda: s.split(0), ("split_h",)),
    Cursor("row-resize", (16, 16), lambda: s.split(90), ("split_v",)),
    Cursor("sb_up_arrow", (16, 3), lambda: s.single_arrow(0), ("up_arrow",)),
    Cursor("sb_right_arrow", (29, 16), lambda: s.single_arrow(90), ("right_arrow",)),
    Cursor("sb_down_arrow", (16, 29), lambda: s.single_arrow(180), ("down_arrow",)),
    Cursor("sb_left_arrow", (3, 16), lambda: s.single_arrow(270)),
    Cursor("zoom-in", (13, 13), lambda: s.magnifier("+"), ("zoom_in",)),
    Cursor("zoom-out", (13, 13), lambda: s.magnifier("-"), ("zoom_out",)),
    Cursor("pencil", (4, 28), s.pencil, ("draft",)),
    Cursor("X_cursor", (16, 16), s.x_cursor, ("x-cursor", "pirate", "kill")),
    Cursor("right_ptr", (28, 3), s.right_arrow_ptr),
    Cursor("center_ptr", (16, 3), s.center_ptr),
)
