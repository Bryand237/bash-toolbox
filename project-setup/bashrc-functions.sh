#!/bin/bash

newproject() {
    local out setup_dir
    setup_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    if ! out="$("$setup_dir/setup.sh" "$@")"; then
        return 1
    fi
    cd "$out" || return 1
    echo "Project créé et prêt : $out"
}