#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
[[ -d "$HOME/.elan/bin" ]] && export PATH="$HOME/.elan/bin:$PATH"
unset LEAN_PATH
if grep -rnE '\b(sorry|axiom|native_decide)\b' GmCovers/ --exclude='Audit.lean'; then
  echo "ERROR: Forbidden keyword found!" >&2; exit 1
fi
lake build GmCovers GmCovers.Audit
lake env lean -DautoImplicit=false -DwarningAsError=true GmCovers/Covers.lean
lake env lean -DautoImplicit=false -DwarningAsError=true GmCovers/Abhyankar.lean
lake env lean -DautoImplicit=false -DwarningAsError=true GmCovers/Audit.lean
echo "LEAN-GM-COVERS CHECKS PASSED."
