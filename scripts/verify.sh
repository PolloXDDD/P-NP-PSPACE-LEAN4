#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
lake build
python3 scripts/axioms.py
lake env lean Axioms.lean
lake env lean scripts/Check.lean
lake env leanchecker --verbose Audit
