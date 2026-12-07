# Modèle de données

Le schéma reprend les six entités du modèle fourni : `ingredient`, `focaccia`, `client`, `marque`, `menu` et `boisson`.

Les associations sont traduites de la façon suivante :

| Association | Traduction dans la base |
|---|---|
| `comprend` | Table de liaison entre `ingredient` et `focaccia`, avec la quantité en grammes. |
| `achete` | Table de liaison entre `client` et `menu`, avec la date d'achat. |
| `appartient` | Clé étrangère `id_marque` dans `boisson`. |
| `est constituée` | Clé étrangère `id_focaccia` dans `menu`. |
| `contient` | Table de liaison entre `menu` et `boisson`. |

Les tables ont une clé primaire. Les associations plusieurs-à-plusieurs ont une clé primaire composée. Les clés étrangères empêchent d'enregistrer des références inexistantes. Les champs nécessaires sont obligatoires et les noms/prix/quantités sont contrôlés par des contraintes adaptées.

Les fichiers transmis contiennent les marques, boissons, ingrédients et focaccias, mais pas les clients, menus ou achats. Les tables correspondantes sont donc créées sans ajouter de données fictives.

Pour le peuplement, les quantités par défaut indiquées dans `focaccia.xlsx` sont utilisées. Les quantités précisées entre parenthèses dans ce fichier sont conservées : champignons et olives de la Tradizione, ainsi que pomme de terre de l'Américaine. Les espaces en trop dans certains noms sont retirés et `œuf` est rapproché de l'entrée `Oeuf` du fichier ingrédients.
