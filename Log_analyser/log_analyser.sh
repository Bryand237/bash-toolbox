#!/bin/bash
set -euo pipefail

usage() {
    echo "Usage : $(basename "$0") <fichier_de_log>" >&2
    exit 1
}

[ "$#" -eq 1 ] || usage
file="$1"
filename="$(basename "$file")"

if [ ! -f "$file" ]; then
    echo "Le fichier $file n'existe pas." >&2
    exit 1
fi
if [ ! -r "$file" ]; then
    echo "Le fichier $file n'est pas lisible." >&2
    exit 1
fi

compter_echecs() {
    awk 'tolower($0) ~ /failed password/ { count++ } END { print count+0 }' "$file"
}

top_ip() {
    local i=0
    awk 'tolower($0) ~ /failed password/ {
        for (i=1; i<=NF; i++) {
            if ($i ~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/) print $i
        }
    }' "$file" |
        sort |
        uniq -c |
        sort -rn |
        head -3 |
        while read -r count ip; do
            i=$((i + 1))
            printf '%d) %s (%d tentatives)\n' "$i" "$ip" "$count"
        done
}

affichage_rapport() {
    local nbr_echec
    nbr_echec="$(compter_echecs)"
    echo "=== Rapport pour $filename ==="
    echo "Tentatives échouées : $nbr_echec"
    echo "Top 3 IP en échec :"
    top_ip
}

affichage_rapport
