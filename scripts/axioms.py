"""Genera o comprueba las consultas de Lean y el índice de resultados."""

import argparse
import json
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
    kind: str = "explicit"


def source_entries():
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


def checked_entries():
    """Cruza la lista explícita con los nombres y las líneas exportados por Lean."""
    graph = ROOT / '.lake/alcance.jsonl'
    if not graph.is_file():
        raise SystemExit('Ejecuta lake env lean scripts/Scope.lean después de lake build')
    located = {}
    for raw in graph.read_text(encoding='utf-8').splitlines():
        row = json.loads(raw)
        if bool(row['statement']) != (row['isTheorem'] and row['sourceLine'] > 0):
            raise SystemExit(f"Firma o posición incoherente en {row['name']}")
        if not row['statement']:
            continue
        rec = Entry(row['module'].replace('.', '/') + '.lean', row['sourceLine'], row['name'],
                    'projection' if row['projection'] else 'other')
        if rec.name in located:
            raise SystemExit(f'Declaración repetida en el entorno de Lean, {rec.name}')
        located[rec.name] = rec
    for rec in source_entries():
        found = located.pop(rec.name, None)
        if not found or found.kind == 'projection' or rec[:3] != found[:3]:
            raise SystemExit(f'El entorno de Lean no confirma la declaración {rec}')
        yield rec
    # Se conserva el orden de los teoremas escritos con theorem o lemma.
    # La segunda parte incluye todas las demás firmas con ubicación propia.
    yield from sorted(located.values())


def addendum(rec):
    """Keep the original axiom report's line numbers stable."""
    return rec.path.startswith('Audit/Arbitrary/')


# Keep old line numbers stable when a research module is added.
REFINEMENTS = ['Probes', 'PolicyMap', 'Realizers', 'Regularity',
               'Codes', 'Filters', 'Counts',
               'Questions', 'Lower', 'Search',
               'Panel', 'Letters',
               'ModalLimits', 'ModalModels', 'ModalClassification',
               'ModalJoint', 'Projection', 'ModalTests',
               'TwoConclusions', 'NamedTriviality', 'FourSigns',
               'SourceRules', 'Selection']


OBSERVATIONS = ['Terms', 'OneMarker', 'NoMarker', 'Reports',
                'Identities', 'Quotient', 'Reduction', 'Replacement',
                'Names', 'Networks', 'Backward',
                'SilentNetworks', 'FiniteNetworks']


EXTENSIONS = ['Patterns', 'Retraction', 'ModalLift', 'Complete',
                'FiniteTables', 'NormalForms', 'FiniteQuotient',
                'Teams', 'Least', 'PolicyConstraints']


def report_order(rec):
    if rec.path.startswith('Audit/Arbitrary/Extension/'):
        name = Path(rec.path).stem
        return 2000 + (EXTENSIONS.index(name) if name in EXTENSIONS else len(EXTENSIONS))
    if rec.path.startswith('Audit/Arbitrary/Observation/'):
        name = Path(rec.path).stem
        return 1000 + (OBSERVATIONS.index(name) if name in OBSERVATIONS else len(OBSERVATIONS))
    if rec.path.startswith('Audit/Arbitrary/Refinement/'):
        name = Path(rec.path).stem
        return 2 + (REFINEMENTS.index(name) if name in REFINEMENTS else len(REFINEMENTS))
    return int(addendum(rec))


def entries():
    yield from sorted(checked_entries(), key=report_order)


def inventory(records):
    yield 'import Audit'
    yield ''
    yield '-- Generado por python3 scripts/axioms.py --write'
    for main, section in groupby(records, key=lambda r: r.kind == 'explicit'):
        if not main:
            yield ''
            yield '-- Otras declaraciones de teorema con ubicación propia en Lean'
        for path, block in groupby(section, key=lambda r: r.path):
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
    if rec.path.startswith('Audit/Arbitrary/Refinement/'):
        group = 'Refinement'
    if rec.path.startswith('Audit/Arbitrary/Observation/'):
        group = 'Observation'
    if rec.path.startswith('Audit/Arbitrary/Extension/'):
        group = 'Extension'
    if rec.kind != 'explicit' and not addendum(rec):
        group = 'Complementos'
    slug = rec.name.replace('.', '').lower()
    return f'firmas/{group}.md#{slug}'


def index(records):
    yield '# Índice de teoremas'
    yield ''
    yield (f'Cada uno de los {len(records)} nombres enlaza con su declaración. '
           'Las columnas siguientes llevan al tipo con sus dependencias y al informe de axiomas.')
    yield ''
    yield ('Las primeras entradas corresponden a los enunciados con `theorem` o `lemma`. '
           'Las [declaraciones complementarias](firmas/Complementos.md) incluyen las proyecciones '
           'de prueba y los resultados locales que Lean registra con ubicación propia.')
    yield ''
    yield ' | '.join(f'**{code}** equivale a `{name}`'
                     for name, code in CODES.items()) + ' | **∅** indica que no usa axiomas.'
    yield ''
    yield ('[Reducción principal](../Audit/Reduction/Main.lean) · [Dependencias](Dependencias.md) · '
           '[Dictamen](../Audit/Verdict.lean) · [Auditoría](Auditoria.md) · '
           '[Reproducción](Verificacion.md) · [Consultas de Lean](../Axioms.lean)')
    for (main, path), block in groupby(dependencies(records),
                                       key=lambda r: (r[1].kind == 'explicit', r[1].path)):
        yield ''
        english = path.startswith('Audit/Arbitrary/')
        extra = 'Additional declarations in ' if english else 'Declaraciones complementarias de '
        prefix = '' if main else extra
        yield f'## {prefix}[{path}](../{path})'
        yield ''
        yield '| Theorem | Scope | Axioms |' if english else '| Teorema | Alcance | Axiomas |'
        title = 'Signature' if english else 'Firma'
        yield '| --- | --- | --- |'
        for number, rec, codes in block:
            label = f'`{rec.name}`'
            yield (f'| [{label}](../{rec.path}#L{rec.line}) | [{title}]({signature_target(rec)}) '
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
    print(f'{len(records)} declaraciones con ubicación propia en {target.name}')


if __name__ == '__main__':
    main()
