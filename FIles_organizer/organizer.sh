#!/bin/bash
set -euo pipefail

# Fonction d'usage
usage() {
    echo "Usage: $(basename "$0") <chemin_du_dossier> [--dry-run]" >&2
    exit 1
}

# Vérification et récupération des arguments
simulation=false
position=()
for arg in "$@"; do
    case "$arg" in
        --dry-run)
            simulation=true
            ;;
        -*)
            echo "Option inconnue : $arg" >&2
            usage
            ;;
        *)
            position+=("$arg")
            ;;
    esac
done

[ "${#position[@]}" -eq 1 ] || usage
folder="${position[0]}"
[ -d "$folder" ] || { echo "Erreur : dossier introuvable : $folder" >&2; exit 1; }
folder="$(cd "$folder" && pwd -P)"

# Récupération des fichiers dans le tableau files[]
mapfile -d '' -t files < <(
    find "$folder" -maxdepth 1 -type f -print0
)

# Déclaration des extention et des dossiers correspondants
declare -A extensions=(
    # Images
    [jpg]="Images" [jpeg]="Images" [png]="Images" [webp]="Images" 
    # PDFs
    [pdf]="PDFs"
    # Word Documents
    [docx]="Documents" [txt]="Documents"
    # PowerPoint Presentations
    [pptx]="Presentations" [xlsx]="Presentations"
    # Archives
    [zip]="Archives" [rar]="Archives" [tar]="Archives" [gz]="Archives" [crdownload]="Archives" [deb]="Archives" [7z]="Archives" [tgz]="Archives"
    # Marckdown
    [md]="Markdown" [markdown]="Markdown"
    # Apps
    [appImage]="Apps" [sh]="Apps" [run]="Apps" [exe]="Apps"
    # Systems
    [iso]="OS" [img]="OS" [dmg]="OS" [vmdk]="OS" [vdi]="OS" [vhdx]="OS" [vhd]="OS"
    # Web
    [html]="Web" [css]="Web" [js]="Web" [php]="Web" [json]="Web" [xml]="Web"
    # Python
    [py]="Python" [ipynb]="Python"
    # Patch
    [patch]="Patch" [diff]="Patch"
)

# Repartition par fichier
for f in "${files[@]}"; do
    # Récupérer le nom du fichier
    filename="$(basename "$f")"

    # Récupérer les extensions
    ext="${filename##*.}"
    ext="${ext,,}"

    # Définir la destination
    dest="${extensions[$ext]:-Autres}"

    # Gestion de la simulation ou de l'application des modifications
    if $simulation; then
        printf '%s -> %s\n' "$f" "$folder/$dest/$filename"
    else
        mkdir -p "$folder/$dest"
        mv -t "$folder/$dest" "$f"
    fi
done

