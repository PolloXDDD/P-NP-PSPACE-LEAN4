#!/usr/bin/env bash
# Ejecutar desde una copia de trabajo con la versión de lean-toolchain.
set -euo pipefail
cd "$(dirname "$0")/.."
lean --version
lake build
python3 scripts/axioms.py
lake env lean Axioms.lean | tee .lake/axiomas.txt
diff --unified docs/axiomas.txt .lake/axiomas.txt
lake env lean scripts/Check.lean
lake env leanchecker --verbose Audit
