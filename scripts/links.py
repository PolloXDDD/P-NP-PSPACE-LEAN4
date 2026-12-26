"""Comprueba los enlaces relativos, las anclas de las fichas y el ejemplo del README."""

from functools import lru_cache
from pathlib import Path
import re


ROOT = Path(__file__).resolve().parent.parent
DOCS = ROOT / 'docs'
LINK = re.compile(r'\[([^\n\]]+)\]\(([^)\n]+)\)')


@lru_cache(None)
def content(path):
    return path.read_text(encoding='utf-8')


@lru_cache(None)
def lines(path):
    return content(path).splitlines()


@lru_cache(None)
def theorem_anchors(path):
    headings = re.findall(r'^### `(Audit\.[\w.]+)`$', content(path), re.MULTILINE)
    return {name.lower().replace('.', '') for name in headings}


def check_link(page, label, link):
    name, _, anchor = link.partition('#')
    target = (page.parent / name).resolve() if name else page
    if ROOT not in target.parents or not target.is_file():
        return False
    if not anchor:
        return True
    if re.fullmatch('L[0-9]+', anchor):
        line = int(anchor[1:]) - 1
        if not 0 <= line < len(lines(target)):
            return False
        if label.startswith('`') and ' ' not in label:
            return label.strip('`').split('.')[-1] in lines(target)[line]
        return True
    return anchor in theorem_anchors(target)


def main():
    count = 0
    for page in [ROOT / 'README.md', *sorted(DOCS.rglob('*.md'))]:
        if content(page).count('```') % 2:
            raise SystemExit(f'Bloque de código sin cerrar en {page}')
        for label, link in LINK.findall(content(page)):
            if link.startswith(('https://', 'http://')):
                continue
            if not check_link(page, label, link):
                raise SystemExit(f'Enlace inválido en {page.name} hacia {link}')
            count += 1
    tree = content(ROOT / '.lake/arbol.txt')
    if '```text\n' + tree + '```' not in content(DOCS / 'Derivacion.md'):
        raise SystemExit('La guía difiere del árbol generado por Lean')
    example = re.findall(r'^```lean\n(.*?)^```$', content(ROOT / 'README.md'),
                         flags=re.DOTALL | re.MULTILINE)
    if len(example) != 1 or not example[0].startswith('import Audit\n'):
        raise SystemExit('No se encontró el ejemplo principal del README')
    (ROOT / '.lake/Readme.lean').write_text(example[0], encoding='utf-8')
    print(f'{count} enlaces relativos comprobados, árbol y ejemplo del README extraídos')


if __name__ == '__main__':
    main()
