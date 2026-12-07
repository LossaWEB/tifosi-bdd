# Tifosi – Base de données MySQL

Ce projet répond au brief « Concevoir une base de données avec MySQL ».

## Fichiers

- `sql/01_creation_schema.sql` : création de la base `tifosi`, de l'utilisateur et des tables.
- `sql/02_insertion_donnees.sql` : import des données des quatre fichiers Excel.
- `sql/03_requetes_test.sql` : les dix requêtes demandées dans le brief.
- `docs/resultats_requetes.md` : résultats des requêtes et remarques.
- `data/sources/` : fichiers Excel d'origine.

## Guide de démarrage

Pour les étapes détaillées d’installation de MySQL, d’exécution des scripts dans Workbench et de mise à jour du dépôt GitHub, consulter `GUIDE_PAS_A_PAS.md`.

## Mise en place

Il faut MySQL 8.0.16 ou une version plus récente, ainsi qu'un compte administrateur.

1. Dans `01_creation_schema.sql`, remplacer `REMPLACER_PAR_UN_MOT_DE_PASSE_FORT` par un mot de passe personnel.
2. Exécuter `01_creation_schema.sql` avec le compte administrateur MySQL.
3. Se connecter avec l'utilisateur `tifosi` et exécuter `02_insertion_donnees.sql`.
4. Exécuter `03_requetes_test.sql` pour lancer les dix requêtes.

Depuis un terminal, les commandes sont :

```bash
mysql -u root -p < sql/01_creation_schema.sql
mysql -u tifosi -p < sql/02_insertion_donnees.sql
mysql -u tifosi -p < sql/03_requetes_test.sql
```

Le script d'insertion est à lancer une seule fois sur une base vide. Pour refaire un import, il faut d'abord vider ou recréer les tables.

## Données importées

| Table | Lignes |
|---|---:|
| `marque` | 4 |
| `boisson` | 12 |
| `ingredient` | 25 |
| `focaccia` | 8 |
| `comprend` | 70 |

Les tables `client`, `menu`, `achete` et `contient` sont bien créées à partir du modèle, mais restent vides : aucun fichier client, menu ou achat n'était fourni.

## Modèle

Les associations plusieurs-à-plusieurs sont représentées par les tables `comprend`, `achete` et `contient`. Les liens marque/boisson et focaccia/menu sont faits avec des clés étrangères. Les champs obligatoires, clés primaires, valeurs uniques et contraintes de contrôle sont définis dans le script de création.

## Vérification

Les sorties présentées dans `docs/resultats_requetes.md` ont été contrôlées localement à partir des données Excel. Le dernier contrôle à faire est de rejouer les scripts sur MySQL 8.
