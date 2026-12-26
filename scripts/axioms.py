"""Genera o comprueba las consultas de Lean y el índice de resultados."""

import argparse
from itertools import groupby
from pathlib import Path
import re
from typing import NamedTuple


ROOT = Path(__file__).resolve().parent.parent
CODES = {"propext": "P", "Classical.choice": "C", "Quot.sound": "Q"}


class Entry(NamedTuple):
    path: str
    line: int
    name: str


def entries():
    """Sigue los espacios de nombres y el estilo declarativo de la biblioteca."""
    files = [ROOT / 'Audit.lean', *sorted((ROOT / 'Audit').rglob('*.lean'))]
    for path in files:
        scope = []
        for line_no, line in enumerate(path.read_text(encoding='utf-8').splitlines(), 1):
            if match := re.match(r'^namespace\s+(\S+)', line):
                scope.append(match[1])
            if re.match(r'^section\b', line):
                scope.append('')
            if re.match(r'^end\b', line):
                scope.pop()
            if match := re.match(r'^(?:@\[[^]]*\]\s*)?(?:theorem|lemma)\s+([^\s({\[]+)', line):
                name = '.'.join(filter(None, [*scope, match[1]]))
                yield Entry(path.relative_to(ROOT).as_posix(), line_no, name)
        if scope:
            raise RuntimeError(f'Queda un ámbito sin cerrar en {path}')


def inventory(records):
    yield 'import Audit'
    yield ''
    yield '-- Generado por python3 scripts/axioms.py --write'
    for path, block in groupby(records, key=lambda r: r.path):
        yield ''
        yield '-- ' + path
        for rec in block:
            yield '#print axioms ' + rec.name


def dependencies(records):
    lines = (ROOT / 'docs/axiomas.txt').read_text(encoding='utf-8').splitlines()
    if len(lines) != len(records):
        raise SystemExit('El informe de Lean tiene una cantidad inesperada de líneas')
    for i, (rec, line) in enumerate(zip(records, lines), 1):
        head = f"'{rec.name}'"
        if line == head + ' does not depend on any axioms':
            yield i, rec, '∅'
            continue
        match = re.fullmatch(re.escape(head) + r' depends on axioms: \[(.+)\]', line)
        if not match:
            raise SystemExit(f'Informe inesperado en la línea {i} de docs/axiomas.txt')
        yield i, rec, ' '.join(CODES[a] for a in match[1].split(', '))


def signature_target(rec):
    """Carpeta de las fuentes y ancla de su encabezado en Markdown."""
    path = Path(rec.path)
    group = path.parts[1] if len(path.parts) > 2 else 'General'
    slug = rec.name.replace('.', '').lower()
    return f'firmas/{group}.md#{slug}'


def index(records):
    yield '# Índice de teoremas'
    yield ''
    yield (f'Cada uno de los {len(records)} nombres enlaza con su declaración. '
           'Las columnas siguientes llevan al tipo con sus dependencias y al informe de axiomas.')
    yield ''
    yield ' | '.join(f'**{code}** equivale a `{name}`'
                     for name, code in CODES.items()) + ' | **∅** indica que no usa axiomas.'
    yield ''
    yield ('[Reducción principal](../Audit/Reduction/Main.lean) · [Dependencias](Dependencias.md) · '
           '[Dictamen](../Audit/Verdict.lean) · [Auditoría](Auditoria.md) · '
           '[Reproducción](Verificacion.md) · [Consultas de Lean](../Axioms.lean)')
    for path, block in groupby(dependencies(records), key=lambda r: r[1].path):
        yield ''
        yield f'## [{path}](../{path})'
        yield ''
        yield '| Teorema | Alcance | Axiomas |'
        yield '| --- | --- | --- |'
        for number, rec, codes in block:
            label = f'`{rec.name}`'
            yield (f'| [{label}](../{rec.path}#L{rec.line}) | [Firma]({signature_target(rec)}) '
                   f'| [{codes}](axiomas.txt#L{number}) |')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--write', action='store_true')
    parser.add_argument('--index', action='store_true', help='Procesa docs/Indice.md')
    args = parser.parse_args()
    records = list(entries())
    if not records or len(records) != len({r.name for r in records}):
        raise SystemExit('El inventario está vacío o contiene nombres repetidos')
    target = ROOT / ('docs/Indice.md' if args.index else 'Axioms.lean')
    rows = index(records) if args.index else inventory(records)
    content = '\n'.join(rows) + '\n'
    if args.write:
        target.write_text(content, encoding='utf-8')
    elif target.read_text(encoding='utf-8') != content:
        flags = '--index ' if args.index else ''
        raise SystemExit(f'Actualizar {target.name} con python3 scripts/axioms.py {flags}--write')
    print(f'{len(records)} teoremas en {target.name}')


if __name__ == '__main__':
    main()
