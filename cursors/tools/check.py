"""Valida el tema generado: cada Xcursor bien formado, con todos los tamanos, hotspots dentro de la
imagen y frames > 1 en los animados; alias sin romper. Sale con codigo 1 si algo falla.

Uso: python3 -I cursors/tools/check.py [ruta/al/tema]
Formato Xcursor: cabecera "Xcur" + tabla de contenido (TOC) + chunks de imagen.
"""
import struct
import sys
from collections import Counter
from pathlib import Path

IMAGE_TYPE = 0xFFFD0002
EXPECTED_SIZES = {24, 32, 48, 64, 96}
ANIMATED = {"watch", "left_ptr_watch"}


def read_images(path: Path) -> list[dict]:
    data = path.read_bytes()
    if data[:4] != b"Xcur":
        raise ValueError("no empieza con 'Xcur'")
    _header, _version, ntoc = struct.unpack_from("<III", data, 4)
    images = []
    for i in range(ntoc):
        kind, nominal, pos = struct.unpack_from("<III", data, 16 + i * 12)
        if kind != IMAGE_TYPE:
            continue
        _hdr, ctype, csize, _ver, width, height, xhot, yhot, delay = struct.unpack_from("<9I", data, pos)
        if ctype != IMAGE_TYPE or csize != nominal:
            raise ValueError(f"chunk {i} no coincide con la TOC")
        if pos + 36 + width * height * 4 > len(data):
            raise ValueError(f"chunk {i} truncado")
        images.append({"nominal": nominal, "w": width, "h": height, "xhot": xhot, "yhot": yhot, "delay": delay})
    return images


def check_cursor(path: Path) -> list[str]:
    try:
        images = read_images(path)
    except (ValueError, struct.error) as err:
        return [f"{path.name}: {err}"]
    errors = []
    sizes = Counter(img["nominal"] for img in images)
    if set(sizes) != EXPECTED_SIZES:
        errors.append(f"{path.name}: tamaños {sorted(sizes)} != {sorted(EXPECTED_SIZES)}")
    for img in images:
        if not (img["xhot"] < img["w"] and img["yhot"] < img["h"]):
            errors.append(f"{path.name}: hotspot ({img['xhot']},{img['yhot']}) fuera de {img['w']}x{img['h']}")
    if path.name in ANIMATED and min(sizes.values(), default=0) < 2:
        errors.append(f"{path.name}: animado pero con 1 frame por tamaño")
    return errors


def main() -> int:
    theme = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parents[1] / "build/Sticker-cursors")
    cursors = theme / "cursors"
    if not cursors.is_dir():
        print(f"No existe {cursors}; corre build.py primero")
        return 1
    files = sorted(p for p in cursors.iterdir() if not p.is_symlink())
    links = sorted(p for p in cursors.iterdir() if p.is_symlink())
    errors = [e for f in files for e in check_cursor(f)]
    errors += [f"alias roto: {link.name}" for link in links if not link.exists()]
    for e in errors:
        print("FAIL", e)
    print(f"{len(files)} cursores, {len(links)} alias, {len(errors)} errores")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
