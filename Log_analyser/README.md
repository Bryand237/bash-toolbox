# 📊 Log Analyser

Produit un rapport concis à partir d'un fichier de log SSH. Le script compte les lignes contenant « failed password » et recherche les adresses IPv4 les plus fréquemment associées à ces échecs.

## Utilisation

```bash
./log_analyser.sh <fichier_de_log>
```

Le fichier doit exister, être lisible et être passé comme unique argument.

## Exemple

```text
$ ./log_analyser.sh auth.log
=== Rapport pour auth.log ===
Tentatives échouées : 2
Top 3 IP en échec :
1) 192.168.1.10 (2 tentatives)
```

Le rapport affiche :

- le nombre total de lignes correspondant à « failed password », indépendamment de la casse ;
- jusqu'à trois adresses IPv4 uniques ;
- le nombre d'occurrences pour chaque adresse ;
- les adresses triées de la plus fréquente à la moins fréquente.

## Format attendu

Le script convient notamment à un fichier de type `/var/log/auth.log` :

```text
Failed password for invalid user admin from 192.168.1.10 port 22 ssh2
Failed password for root from 192.168.1.10 port 22 ssh2
```

Toute autre ligne contenant « failed password » est également comptée. Pour le classement, les adresses IPv4 sont extraites comme des champs indépendants de la ligne.

## Prérequis

Bash, `awk`, `sort`, `uniq` et `head`. Aucun fichier temporaire n'est créé.
