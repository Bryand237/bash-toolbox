# 🧹 file-organizer

Range automatiquement les fichiers d'un dossier fourre-tout (typiquement `~/Téléchargements`) dans des sous-dossiers par catégorie, d'après leur extension.

## Utilisation

```bash
./organizer.sh <dossier> [--dry-run]
```

- `--dry-run` : simule le rangement sans rien déplacer, pour prévisualiser le résultat.

### Exemple

```bash
./organizer.sh ~/Téléchargements --dry-run   # prévisualisation
./organizer.sh ~/Téléchargements             # application réelle
```

Avant :
```
Téléchargements/rapport.pdf
Téléchargements/photo.jpg
Téléchargements/archive.zip
```
Après :
```
Téléchargements/Documents/rapport.pdf
Téléchargements/Images/photo.jpg
Téléchargements/Archives/archive.zip
```

## Catégories par défaut

| Extensions | Dossier |
|---|---|
| jpg, jpeg, png, webp | Images |
| txt, docx | Documents |
| pdf | PDFs |
| pptx, xlsx | Presentations |
| zip, tar, gz, rar, crdownload, deb, 7z, tgz | Archives |
| md, markdown | Markdown |
| appImage, sh, run, exe | Apps |
| iso, img, vdi, dmg, vmdk, vhdx, vhd | OS |
| html, css, js, php, json, xml | Web |
| py, ipynb | Python |
| patch, diff | Patch |
| (tout le reste) | Autres |

Les extensions sont reconnues indépendamment de la casse (`.JPG` et `.jpg` sont traités pareil). Modifiable directement dans le tableau associatif `extensions` en tête de script.

## Prérequis

Bash 4+ (tableaux associatifs).

## Limites connues

Les fichiers cachés (commençant par un point) ne sont pas exclus explicitement : un fichier comme `.bashrc` sera classé dans "Autres" plutôt qu'ignoré.
