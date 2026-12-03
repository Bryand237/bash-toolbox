#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

cd "$tmp_dir"
"$SCRIPT_DIR/script.sh" add "Acheter du pain"
"$SCRIPT_DIR/script.sh" add "Ecrire les tests"
"$SCRIPT_DIR/script.sh" "done" 0

grep -Fx '[x] 0 Acheter du pain' taches.txt >/dev/null
grep -Fx '[ ] 1 Ecrire les tests' taches.txt >/dev/null

"$SCRIPT_DIR/script.sh" rm 1
if grep -Fx '[ ] 1 Ecrire les tests' taches.txt >/dev/null; then
    echo "La suppression de la tâche a échoué." >&2
    exit 1
fi

echo "Tests CLI Task Manager: OK"


