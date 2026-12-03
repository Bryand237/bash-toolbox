# 🖥️ sysmonitor

Surveille en continu l'utilisation CPU, RAM et disque, avec un intervalle et un seuil disque configurables.

## Utilisation

```bash
./sysmonitor.sh [-i|--interval N] [-d|--disk-threshold N] [-h|--help]
```

Valeurs par défaut : intervalle de 2 secondes, seuil disque de 90 %.

### Exemple

```bash
./sysmonitor.sh --interval 5 --disk-threshold 80
```
Affiche une ligne par relevé sur la sortie d'erreur standard :
```
[14:32:05] CPU: 23.1% RAM: 61% Disque(/): 47%
```
Arrêt propre avec `Ctrl+C` (message de confirmation avant de quitter).

## Fonctionnement interne

- Les options longues (`--interval`) et courtes (`-i`) sont supportées via `getopt` (util-linux).
- L'utilisation CPU est calculée à partir du taux d'inactivité fourni par `top -bn1`.
- Une alerte est affichée lorsque l'utilisation du disque atteint ou dépasse le seuil configuré.

## Prérequis

`getopt` version util-linux, `top`, `free`, `df`, `awk` et Bash 4+.

## Limites

- Seul le disque système `/` est surveillé.
- Aucun seuil CPU ou RAM n'est configuré.
