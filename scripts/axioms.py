"""Genera o verifica los #print axioms de los teoremas públicos escritos a mano."""
from pathlib import Path
import argparse
import re

ROOT = Path(__file__).resolve().parent.parent


def inventory():
    yield 'import Audit'
    yield ''
    yield '-- Generado por python3 scripts/axioms.py --write'
    for path in sorted((ROOT / 'Audit').rglob('*.lean')):
        scope = []
        header = False
        for line in path.read_text(encoding='utf-8').splitlines():
            if match := re.match(r'^namespace\s+(\S+)', line):
                scope.append(match[1])
            if re.match(r'^section\b', line):
                scope.append('')
            if re.match(r'^end\b', line):
                scope.pop()
            if match := re.match(r'^(?:@\[[^]]*\]\s*)?(?:theorem|lemma)\s+([^\s({\[]+)', line):
                if not header:
                    yield ''
                    yield '-- ' + path.relative_to(ROOT).as_posix()
                    header = True
                yield '#print axioms ' + '.'.join(filter(None, [*scope, match[1]]))
        if scope:
            raise RuntimeError(f'Queda un ámbito sin cerrar en {path}')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--write', action='store_true')
    args = parser.parse_args()
    target = ROOT / 'Axioms.lean'
    content = '\n'.join(inventory()) + '\n'
    if args.write:
        target.write_text(content, encoding='utf-8')
    elif target.read_text(encoding='utf-8') != content:
        raise SystemExit('Actualizar Axioms.lean con python3 scripts/axioms.py --write')
    print(f"{content.count('#print axioms ')} teoremas en Axioms.lean")
