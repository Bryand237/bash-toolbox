# ✅ CLI Task Manager

Gestionnaire de tâches minimal en ligne de commande. Les tâches sont conservées dans un fichier texte simple, avec un identifiant numérique, leur état et leur description.

## Utilisation

```bash
./script.sh add "Ma première tâche"
./script.sh list
./script.sh done 0
./script.sh rm 0
```

| Commande | Effet |
|---|---|
| `./script.sh add DESCRIPTION` | Ajoute une tâche non terminée |
| `./script.sh list` | Affiche toutes les tâches |
| `./script.sh done ID` | Marque une tâche comme terminée |
| `./script.sh rm ID` | Supprime une tâche |

## Format des tâches

Les tâches sont enregistrées dans `taches.txt`, situé dans le répertoire depuis lequel le script est exécuté.

```text
[ ] 0 Acheter du pain
[x] 1 Ecrire les tests
```

- `[ ]` : tâche en attente
- `[x]` : tâche terminée
- `ID` : identifiant numérique utilisé par les commandes `done` et `rm`

Une nouvelle tâche reçoit un identifiant supérieur à ceux déjà présents dans le fichier.

## Exemple

```bash
cd ~/mes-projets
~/dev-tools/bash-toolbox/CLI_Task_Manager/script.sh add "Préparer la réunion"
~/dev-tools/bash-toolbox/CLI_Task_Manager/script.sh list
~/dev-tools/bash-toolbox/CLI_Task_Manager/script.sh done 0
```

Cet exemple crée `~/mes-projets/taches.txt`, indépendamment de l'emplacement réel du script.

## Installation

```bash
git clone <url-du-depot>
cd bash-toolbox/CLI_Task_Manager
chmod +x script.sh
```

Vous pouvez également définir l'alias suivant dans `~/.bashrc` :

```bash
alias tasks='/chemin/vers/bash-toolbox/CLI_Task_Manager/script.sh'
```

Puis utilisez `tasks add "Une tâche"`, `tasks list`, `tasks done 0` ou `tasks rm 0`.

## Prérequis

Bash 4+ ainsi que les outils courants `awk`, `mktemp` et `mv`.
