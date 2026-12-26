"""Comprueba o actualiza los datos generados por scripts/Models.lean."""

from argparse import ArgumentParser
from pathlib import Path
import re


ROOT = Path(__file__).resolve().parent.parent
PAGE = ROOT / "docs/Explorador.html"
MARKER = '<script type="text/plain" id="modelos">\n'
END = '</script>'


def check(rows):
    if len(rows) != 4**6 or not all(re.fullmatch("[0-3]{34}", row) for row in rows):
        raise SystemExit("Se esperaban 4096 filas de 34 valores de cuatro estados")
    # Dos comprobaciones de orden. Las primeras tres columnas son las premisas
    # y la sexta es la conjunción de las dos metas en cada una de las lecturas.
    def designated(digit):
        return digit in '23'

    for n, row in enumerate(rows):
        if row[3:5] != f"{n % 4}{n // 4 % 4}" or row[:3] != row[17:20]:
            raise SystemExit(f"Orden inesperado de columnas en la fila {n}")
    models = [r for r in rows if all(map(designated, r[:3]))]
    local = sum(not designated(r[5]) for r in models)
    reports = sum(not designated(r[22]) for r in models)
    if (len(models), local, reports) != (512, 384, 0):
        raise SystemExit("Los conteos del marco de tres puntos no coinciden")
    print(f"{len(rows)} valuaciones, {len(models)} con las premisas designadas, "
          f"{local} contraejemplos locales y {reports} en recepción")


def main():
    opts = ArgumentParser(description=__doc__)
    opts.add_argument("--write", action="store_true")
    args = opts.parse_args()
    data = (ROOT / ".lake/modelos.txt").read_text(encoding="utf-8")
    check(data.splitlines())
    html = PAGE.read_text(encoding="utf-8")
    before, tail = html.split(MARKER)
    existing, after = tail.split(END, 1)
    if args.write:
        PAGE.write_text(before + MARKER + data + END + after, encoding="utf-8")
    elif existing != data:
        raise SystemExit("Regenerar la tabla con python3 scripts/table.py --write")


if __name__ == "__main__":
    main()
