#!/usr/bin/env bash
# Ejecutar desde una copia de trabajo con la versión de lean-toolchain.
set -euo pipefail
cd "$(dirname "$0")/.."
lean --version
lake build
lake env lean scripts/Scope.lean
python3 scripts/axioms.py
lake env lean Axioms.lean > .lake/axiomas.txt
diff --unified docs/axiomas.txt .lake/axiomas.txt
python3 scripts/axioms.py --index
lake env lean scripts/Check.lean
python3 scripts/scope.py
lake env lean scripts/Statements.lean > .lake/enunciados.txt
diff --unified docs/enunciados.txt .lake/enunciados.txt
lake env lean --run scripts/Demo.lean > .lake/ejemplos.txt
diff --unified docs/ejemplos.txt .lake/ejemplos.txt
lake env lean --run scripts/Proof.lean > .lake/arbol.txt
diff --unified docs/arbol.txt .lake/arbol.txt
lake env lean --run scripts/Patterns.lean > .lake/Patterns.md
diff --unified docs/Patterns.md .lake/Patterns.md
lake env lean --run scripts/Policies.lean > .lake/PolicyTable.md
diff --unified docs/PolicyTable.md .lake/PolicyTable.md
lake env lean --run scripts/Policies.lean --tsv > .lake/PolicyMaps.tsv
diff --unified docs/PolicyMaps.tsv .lake/PolicyMaps.tsv
lake env lean --run scripts/Policies.lean --networks > .lake/Networks.tsv
diff --unified docs/Networks.tsv .lake/Networks.tsv
python3 scripts/links.py
lake env lean .lake/Readme.lean > .lake/readme.txt
lake env lean --run scripts/Compare.lean > .lake/calculos.tsv
diff --unified docs/calculos.tsv .lake/calculos.tsv
python3 scripts/compare.py
lake env lean --run scripts/Models.lean > .lake/modelos.txt
python3 scripts/table.py
lake env leanchecker --verbose Audit
printf '%s\n' 'Biblioteca, axiomas, dependencias, enunciados, ejemplos y kernel verificados.'
