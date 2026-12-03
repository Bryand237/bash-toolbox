#!/bin/bash

BOOKMARKS_FILE="${BASH_BOOKMARKS_FILE:-$HOME/.bash_bookmarks}"

usage_bookmarks() {
    echo "Usage: mark NOM | goto NOM | marks | unmark NOM" >&2
}

_load_bookmark() {
    local name="$1"
    [ -f "$BOOKMARKS_FILE" ] || return 1
    awk -F= -v name="$name" '$1 == name { print substr($0, index($0,"=")+1); found=1; exit } END { if (!found) exit 1 }' "$BOOKMARKS_FILE"
}

mark() {
    [ "$#" -eq 1 ] || { usage_bookmarks; return 1; }
    [[ "$1" =~ ^[[:alnum:]_.-]+$ ]] || { echo "Nom de marque-page invalide." >&2; return 1; }

    local name="$1"
    local path
    path="$(pwd -P)"
    mkdir -p "$(dirname "$BOOKMARKS_FILE")"
    touch "$BOOKMARKS_FILE"
    awk -F= -v name="$name" '$1 != name' "$BOOKMARKS_FILE" > "${BOOKMARKS_FILE}.tmp"
    printf '%s=%s\n' "$name" "$path" >> "${BOOKMARKS_FILE}.tmp"
    mv "${BOOKMARKS_FILE}.tmp" "$BOOKMARKS_FILE"
}

goto() {
    [ "$#" -eq 1 ] || { usage_bookmarks; return 1; }
    local path
    if ! path="$(_load_bookmark "$1")"; then
        echo "Marque-page inconnu : $1" >&2
        return 1
    fi
    [ -d "$path" ] || { echo "Répertoire introuvable : $path" >&2; return 1; }
    cd "$path" || return 1
}

marks() {
    [ "$#" -eq 0 ] || { usage_bookmarks; return 1; }
    [ -f "$BOOKMARKS_FILE" ] || return 0
    awk -F= '{ printf "%-20s %s\n", $1, substr($0, index($0,"=")+1) }' "$BOOKMARKS_FILE"
}

unmark() {
    [ "$#" -eq 1 ] || { usage_bookmarks; return 1; }
    [ -f "$BOOKMARKS_FILE" ] || return 0
    awk -F= -v name="$1" '$1 != name' "$BOOKMARKS_FILE" > "${BOOKMARKS_FILE}.tmp"
    mv "${BOOKMARKS_FILE}.tmp" "$BOOKMARKS_FILE"
}