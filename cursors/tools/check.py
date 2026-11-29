"""Valida el tema generado contra el catalogo: cada cursor del catalogo presente y bien formado, con
todos los tamanos, hotspots dentro de la imagen, pixeles visibles y frames > 1 en los animados; cada
alias apuntando a su cursor; nada sobrante; index.theme presente. Sale con codigo 1 si algo falla.

Uso: python3 -I cursors/tools/check.py [ruta/al/tema]   (sin ruta: todas las variantes de build/)
Formato Xcursor: cabecera "Xcur" + tabla de contenido (TOC) + chunks de imagen.
"""
import struct
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
from catalog import CATALOG, THEMES  # noqa: E402

IMAGE_TYPE = 0xFFFD0002
EXPECTED_SIZES = {24, 32, 48, 64, 96}
ANIMATED = {cur.name for cur in CATALOG if isinstance(cur.draw(), list)}
BUILD = Path(__file__).resolve().parents[1] / "build"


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
        end = pos + 36 + width * height * 4
        if end > len(data):
            raise ValueError(f"chunk {i} truncado")
        visible = any(data[pos + 36 + 3:end:4])  # canal alfa de los pixeles ARGB (little-endian)
        images.append({"nominal": nominal, "w": width, "h": height, "xhot": xhot, "yhot": yhot,
                       "delay": delay, "visible": visible})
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
        if not img["visible"]:
            errors.append(f"{path.name}: imagen {img['nominal']}px totalmente transparente")
    if path.name in ANIMATED and min(sizes.values(), default=0) < 2:
        errors.append(f"{path.name}: animado pero con 1 frame por tamaño")
    return errors


def check_against_catalog(files: list[Path], links: list[Path]) -> list[str]:
    """Compara lo que hay en disco con el catalogo: cursores y alias que faltan, alias con destino
    equivocado y archivos que el catalogo no declara."""
    expected_links = {alias: cur.name for cur in CATALOG for alias in cur.aliases}
    on_disk_files = {f.name for f in files}
    on_disk_links = {link.name: str(link.readlink()) for link in links}
    errors = [f"falta cursor: {cur.name}" for cur in CATALOG if cur.name not in on_disk_files]
    for alias, target in expected_links.items():
        if alias not in on_disk_links:
            errors.append(f"falta alias: {alias} -> {target}")
        elif on_disk_links[alias] != target:
            errors.append(f"alias {alias} -> {on_disk_links[alias]}, esperado {target}")
    declared = {cur.name for cur in CATALOG} | expected_links.keys()
    errors += [f"sobrante (no esta en el catalogo): {name}"
               for name in sorted((on_disk_files | on_disk_links.keys()) - declared)]
    return errors


def check_theme(theme: Path) -> int:
    """Valida un tema; imprime cada error y devuelve cuantos hubo."""
    cursors = theme / "cursors"
    if not cursors.is_dir():
        print(f"FAIL no existe {cursors}; corre build.py primero")
        return 1
    files = sorted(p for p in cursors.iterdir() if not p.is_symlink())
    links = sorted(p for p in cursors.iterdir() if p.is_symlink())
    errors = [e for f in files for e in check_cursor(f)]
    errors += [f"alias roto: {link.name}" for link in links if not link.exists()]
    errors += check_against_catalog(files, links)
    if not (theme / "index.theme").is_file():
        errors.append("falta index.theme")
    for e in errors:
        print("FAIL", e)
    print(f"{theme.name}: {len(files)} cursores, {len(links)} alias, {len(errors)} errores")
    return len(errors)


def main() -> int:
    themes = [Path(sys.argv[1])] if len(sys.argv) > 1 else [BUILD / t.name for t in THEMES]
    errors = sum(check_theme(theme) for theme in themes)
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
