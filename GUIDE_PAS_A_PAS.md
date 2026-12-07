# Guide pas à pas – publier et tester le projet Tifosi

Ce guide est destiné à la mise en place du projet sur un PC Windows.

## 1. Ce que contient le dossier

- `sql/01_creation_schema.sql` : crée la base `tifosi`, les tables et l'utilisateur MySQL `tifosi`.
- `sql/02_insertion_donnees.sql` : ajoute les données reprises des fichiers Excel.
- `sql/03_requetes_test.sql` : exécute les dix requêtes du sujet.
- `data/sources/` : les quatre fichiers Excel fournis avec le devoir.
- `docs/` : le modèle et les résultats des requêtes.

## 2. Installer MySQL et Workbench

1. Ouvrir la page officielle : https://dev.mysql.com/downloads/installer/.
2. Télécharger MySQL Installer 8.0.46 (version Web si le PC est connecté à Internet).
3. Lancer l'installateur et choisir **Developer Default** pour installer notamment MySQL Server et MySQL Workbench.
4. Pendant la configuration du serveur, garder le port proposé (3306) et choisir un mot de passe pour le compte `root`. Le noter dans un endroit sûr : il sera demandé par Workbench.
5. Terminer l'installation puis ouvrir **MySQL Workbench**.

## 3. Créer la base et charger les données

1. Dans Workbench, ouvrir la connexion locale au serveur MySQL avec le compte `root` et son mot de passe.
2. Dans le menu **File > Open SQL Script**, ouvrir `sql/01_creation_schema.sql`.
3. Dans le fichier, remplacer `REMPLACER_PAR_UN_MOT_DE_PASSE_FORT` par un mot de passe choisi pour l'utilisateur local `tifosi`.
4. Cliquer sur l'icône éclair (**Execute**) pour lancer le script. Il crée la base, les tables et l'utilisateur `tifosi`.
5. Ouvrir `sql/02_insertion_donnees.sql` avec **File > Open SQL Script**, puis cliquer sur l'éclair. Les données Excel sont alors insérées.
6. Ouvrir `sql/03_requetes_test.sql`, puis cliquer sur l'éclair. Les résultats des dix requêtes apparaissent dans les grilles de résultats en bas de Workbench.

Pour ce premier test, il est possible de garder la même connexion `root` ouverte pour exécuter les trois fichiers : les scripts sélectionnent eux-mêmes la base `tifosi`.

**Important :** exécuter le script d'insertion `02_insertion_donnees.sql` une seule fois sur une base vide. Le relancer sans vider/recréer les tables provoquera des erreurs de doublons.

## 4. Mettre à jour le dépôt GitHub existant avec GitHub Desktop

1. Installer GitHub Desktop depuis https://desktop.github.com/ puis se connecter au compte GitHub qui possède `LossaWEB/tifosi-bdd`.
2. Dans GitHub Desktop, choisir **File > Clone repository**, ouvrir l'onglet **URL**, coller `https://github.com/LossaWEB/tifosi-bdd.git`, choisir un emplacement sur le PC, puis cliquer sur **Clone**.
3. Décompresser l'archive du projet Tifosi téléchargée. Elle contient un dossier `tifosi-bdd`.
4. Dans GitHub Desktop, choisir **Repository > Show in Explorer** pour ouvrir la copie locale du dépôt.
5. Copier le contenu du dossier `tifosi-bdd` décompressé dans le dossier du dépôt cloné. Accepter le remplacement des fichiers. Supprimer les anciens fichiers du devoir qui ne sont plus utilisés, mais **ne jamais supprimer le dossier caché `.git`**.
6. Revenir dans GitHub Desktop. Les changements doivent apparaître dans l'onglet **Changes**.
7. Écrire un résumé, par exemple `Mise à jour du projet Tifosi`, cliquer sur **Commit to main**, puis sur **Push origin**.
8. Ouvrir https://github.com/LossaWEB/tifosi-bdd et vérifier que les nouveaux dossiers `sql`, `data` et `docs` sont visibles.

## 5. Mot de passe et dépôt public

Le script de création contient un texte de remplacement pour le mot de passe de l'utilisateur local `tifosi`. Ne publie jamais un vrai mot de passe sur GitHub. Après le test MySQL, remets le texte `REMPLACER_PAR_UN_MOT_DE_PASSE_FORT` dans le fichier avant de faire le commit, si tu l'avais remplacé.

## 6. En cas d'erreur

Ne relance pas plusieurs fois le script d'insertion. Prends une capture d'écran du message d'erreur et garde-la : elle permettra d'identifier précisément le problème avant de recommencer.
