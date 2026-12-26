#!/usr/bin/env bash
# Ejecutar desde una copia de trabajo con la versión de lean-toolchain.
set -euo pipefail
cd "$(dirname "$0")/.."
lean --version
lake build
python3 scripts/axioms.py
lake env lean Axioms.lean > .lake/axiomas.txt
diff --unified docs/axiomas.txt .lake/axiomas.txt
python3 scripts/axioms.py --index
lake env lean scripts/Check.lean
lake env lean scripts/Scope.lean
python3 scripts/scope.py
lake env lean scripts/Statements.lean > .lake/enunciados.txt
diff --unified docs/enunciados.txt .lake/enunciados.txt
lake env lean --run scripts/Demo.lean > .lake/ejemplos.txt
diff --unified docs/ejemplos.txt .lake/ejemplos.txt
lake env lean --run scripts/Proof.lean > .lake/arbol.txt
diff --unified docs/arbol.txt .lake/arbol.txt
python3 - <<'PY'
from pathlib import Path
if Path('.lake/arbol.txt').read_text(encoding='utf-8') not in Path('docs/Derivacion.md').read_text(encoding='utf-8'):
    raise SystemExit("El árbol de la guía no coincide con la derivación de Lean.")
PY
lake env lean --run scripts/Compare.lean > .lake/calculos.tsv
diff --unified docs/calculos.tsv .lake/calculos.tsv
python3 scripts/compare.py
lake env lean --run scripts/Models.lean > .lake/modelos.txt
python3 scripts/table.py
lake env leanchecker --verbose Audit
printf '%s\n' 'Biblioteca, axiomas, dependencias, enunciados, ejemplos y kernel verificados.'
