#!/bin/bash
set -euo pipefail

usage() {
    echo "Usage : $(basename "$0") [-i|--interval N] [-d|--disk-threshold N] [-h|--help]" >&2
    exit 1
}

interval=2
disk_threshold=90

if ! PARSED="$(getopt --options=i:d:h --longoptions=interval:,disk-threshold:,help --name "$(basename "$0")" -- "$@")"; then
    usage
fi
eval set -- "$PARSED"

while true; do
    case "$1" in
        -i|--interval)
            interval="$2"
            shift 2
            ;;
        -d|--disk-threshold)
            disk_threshold="$2"
            shift 2
            ;;
        -h|--help)
            usage
            ;;
        --)
            shift
            break
            ;;
        *)
            echo "Erreur interne" >&2
            exit 1
            ;;
    esac
done

[[ "$interval" =~ ^[1-9][0-9]*$ ]] || {
    echo "Erreur : l'intervalle doit être un entier positif." >&2
    exit 1
}
if [[ ! "$disk_threshold" =~ ^[0-9]+$ ]] || (( disk_threshold > 100 )); then
    echo "Erreur : le seuil disque doit être compris entre 0 et 100." >&2
    exit 1
fi

disk_usage() {
    df -P / | awk 'NR==2 { gsub("%", "", $5); print $5 }'
}

ram_usage() {
    free | awk '/^Mem:/ { printf "%.0f", $3/$2*100 }'
}

cpu_usage() {
    local idle
    idle="$(top -bn1 | awk '/^%Cpu/ { for (i=1; i<=NF; i++) if ($i == "id," || $i ~ /id$/) { gsub(/[^0-9.]/, "", $(i-1)); print $(i-1); exit } }')"
    idle="${idle:-100}"
    awk -v idle="$idle" 'BEGIN { printf "%.1f", 100 - idle }'
}

trap 'echo; echo "Arret du moniteur."; exit 0' INT

while true; do
    cpu="$(cpu_usage)"
    ram="$(ram_usage)"
    disk="$(disk_usage)"

    printf '[%s] CPU: %s%% RAM: %s%% Disque(/): %s%%\n' \
        "$(date +%H:%M:%S)" "$cpu" "$ram" "$disk" >&2
    if [ "$disk" -ge "$disk_threshold" ]; then
        echo $'\u26A0 ALERTE Disque'
    fi

    sleep "$interval"
done