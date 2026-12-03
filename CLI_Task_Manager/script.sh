#!/bin/bash
set -euo pipefail

# Fichier de conservation des taches
TASKS_FILE="taches.txt"

# Fonction d'usage
usage() {
    echo "Usage: $0 {add DESCRIPTION|list|done ID|rm ID}" >&2
    exit 1
}

require_id() {
    [[ "${1:-}" =~ ^[0-9]+$ ]] || usage
}

# Fonction d'ajout
add() {
    [ "$#" -ge 1 ] || usage

    local description="$*"
    local prochain_id=0
    local id ligne

    while IFS= read -r ligne || [ -n "$ligne" ]; do
        if [[ "$ligne" =~ ^\[.\][[:space:]]+([0-9]+)[[:space:]] ]]; then
            id="${BASH_REMATCH[1]}"
            if (( id >= prochain_id )); then
                prochain_id=$((id + 1))
            fi
        fi
    done < "$TASKS_FILE"

    echo "[ ] $prochain_id $description" >> "$TASKS_FILE"
}

# Fonction de lecture
list() {
    [ -f "$TASKS_FILE" ] || return 0

    while IFS= read -r ligne || [ -n "$ligne" ]; do
        printf '%s\n' "$ligne"
    done < "$TASKS_FILE"
}

# Fonction de validation
mark_done() {
    [ "$#" -eq 1 ] || usage
    require_id "$1"

    [ -f "$TASKS_FILE" ] || return 0
    local tmp
    tmp="$(mktemp)"
    awk -v id="$1" '
        $0 ~ "^\\[ \\][[:space:]]+" id "([[:space:]]|$)" {
            sub(/^\[ \][[:space:]]*/, "[x] ")
            found=1
        }
        { print }
        END { if (!found) exit 1 }
    ' "$TASKS_FILE" > "$tmp"
    mv "$tmp" "$TASKS_FILE"
}

# Fonction d'elevement
remove() {
    [ "$#" -eq 1 ] || usage
    require_id "$1"

    [ -f "$TASKS_FILE" ] || return 0
    local tmp
    tmp="$(mktemp)"
    awk -v id="$1" '
        $0 ~ "^\\[[ x]\\][[:space:]]+" id "([[:space:]]|$)" {
            found=1
            next
        }
        { print }
        END { if (!found) exit 1 }
    ' "$TASKS_FILE" > "$tmp"
    mv "$tmp" "$TASKS_FILE"
}

[ "$#" -ge 1 ] || usage
touch "$TASKS_FILE"

case "$1" in
    add) shift; add "$@" ;;
    list) list ;;
    done) shift; mark_done "$@" ;;
    rm) shift; remove "$@" ;;
    *) usage ;;
esac
