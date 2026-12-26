"""Compara las decisiones exportadas por Lean con el visor de las derivaciones."""

from argparse import ArgumentParser
from itertools import product
from pathlib import Path


ROOT = Path(__file__).resolve().parent.parent
PAGE = ROOT / "docs/Prueba.html"
MODES = ("base", "denial", "reports", "inbox", "uniform")
FIELDS = "mode p q b modal dp dq dn p0 q0 n0 article joint pB nq0 coexist absence extra nA".split()
MARKER = '<script type="text/plain" id="answers">\n'


def check(data):
    header, *rows = [line.split("\t") for line in data.splitlines()]
    if header != FIELDS:
        raise SystemExit("Las cabeceras del visor difieren de Compare.lean")
    expected = list(product(MODES, "01", "01", "01"))
    if [tuple(row[:4]) for row in rows] != expected:
        raise SystemExit("Faltan cálculos o selecciones, o cambió su orden")
    if not all(len(row) == len(header) and set(row[1:]) <= {"0", "1"} for row in rows):
        raise SystemExit("Fila mal formada")
    print(f"{len(rows)} casos, 14 fórmulas por caso y modalidad de los cinco cálculos")


def main():
    opts = ArgumentParser(description=__doc__)
    opts.add_argument("--write", action="store_true")
    args = opts.parse_args()
    data = (ROOT / ".lake/calculos.tsv").read_text(encoding="utf-8")
    check(data)
    html = PAGE.read_text(encoding="utf-8")
    before, tail = html.split(MARKER)
    existing, after = tail.split("</script>", 1)
    tree = (ROOT / ".lake/arbol.txt").read_text(encoding="utf-8")
    opening = '<script type="text/plain" id="fulltree">\n'
    middle, rest = after.split(opening)
    shown, tail = rest.split("</script>", 1)
    if args.write:
        PAGE.write_text(before + MARKER + data + "</script>" + middle + opening +
                        tree + "</script>" + tail, encoding="utf-8")
    elif data != existing or shown != tree:
        raise SystemExit("Actualizar con python3 scripts/compare.py --write")


if __name__ == "__main__":
    main()
