-- Tifosi : les dix requêtes de vérification du brief.
-- Les résultats indiqués correspondent au contrôle local des données Excel.
-- À exécuter sur MySQL 8 après les scripts de création et d’insertion.
USE `tifosi`;

-- Requête 1 : Afficher les noms des focaccias par ordre alphabétique croissant.
-- Résultat attendu : 8 noms, de Américaine à Tradizione.
-- Résultat obtenu au contrôle local : 8 noms, de Américaine à Tradizione.
-- Écart : aucun.
SELECT nom AS nom_focaccia
FROM focaccia
ORDER BY nom ASC;

-- Requête 2 : Afficher le nombre total d’ingrédients.
-- Résultat attendu : 25 ingrédients.
-- Résultat obtenu au contrôle local : 25 ingrédients.
-- Écart : aucun.
SELECT COUNT(*) AS nombre_total_ingredients
FROM ingredient;

-- Requête 3 : Afficher le prix moyen des focaccias.
-- Résultat attendu : 10,375 €.
-- Résultat obtenu au contrôle local : 10,375 €.
-- Écart : aucun.
SELECT AVG(prix) AS prix_moyen
FROM focaccia;

-- Requête 4 : Afficher les boissons avec leur marque, triées par nom de boisson.
-- Résultat attendu : 12 boissons avec leur marque.
-- Résultat obtenu au contrôle local : 12 boissons avec leur marque.
-- Écart : aucun.
SELECT b.nom AS nom_boisson, m.nom AS marque
FROM boisson AS b
INNER JOIN marque AS m ON m.id_marque = b.id_marque
ORDER BY b.nom ASC;

-- Requête 5 : Afficher les ingrédients de la Raclaccia avec leur quantité en grammes.
-- Résultat attendu : 7 ingrédients, avec leur quantité en grammes.
-- Résultat obtenu au contrôle local : 7 ingrédients, avec leur quantité en grammes.
-- Écart : aucun.
SELECT i.nom AS nom_ingredient, c.quantite AS quantite_grammes
FROM focaccia AS f
INNER JOIN comprend AS c ON c.id_focaccia = f.id_focaccia
INNER JOIN ingredient AS i ON i.id_ingredient = c.id_ingredient
WHERE f.nom = 'Raclaccia'
ORDER BY i.nom ASC;

-- Requête 6 : Afficher le nom et le nombre d’ingrédients de chaque focaccia.
-- Résultat attendu : 8 focaccias avec leur nombre d’ingrédients.
-- Résultat obtenu au contrôle local : 8 focaccias avec leur nombre d’ingrédients.
-- Écart : aucun.
SELECT f.nom AS nom_focaccia, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia AS f
LEFT JOIN comprend AS c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY f.nom ASC;

-- Requête 7 : Afficher la ou les focaccias qui ont le plus grand nombre d’ingrédients.
-- Résultat attendu : Paysanne, avec 12 ingrédients.
-- Résultat obtenu au contrôle local : Paysanne, avec 12 ingrédients.
-- Écart : aucun.
WITH nombre_par_focaccia AS (
    SELECT f.id_focaccia, f.nom, COUNT(c.id_ingredient) AS nombre_ingredients
    FROM focaccia AS f
    LEFT JOIN comprend AS c ON c.id_focaccia = f.id_focaccia
    GROUP BY f.id_focaccia, f.nom
)
SELECT nom AS nom_focaccia, nombre_ingredients
FROM nombre_par_focaccia
WHERE nombre_ingredients = (
    SELECT MAX(nombre_ingredients)
    FROM nombre_par_focaccia
)
ORDER BY nom ASC;

-- Requête 8 : Afficher les focaccias qui contiennent de l’ail.
-- Résultat attendu : 4 focaccias.
-- Résultat obtenu au contrôle local : 4 focaccias.
-- Écart : aucun.
SELECT f.nom AS nom_focaccia
FROM focaccia AS f
WHERE EXISTS (
    SELECT 1
    FROM comprend AS c
    INNER JOIN ingredient AS i ON i.id_ingredient = c.id_ingredient
    WHERE c.id_focaccia = f.id_focaccia
      AND i.nom = 'Ail'
)
ORDER BY f.nom ASC;

-- Requête 9 : Afficher les ingrédients inutilisés.
-- Résultat attendu : Salami et Tomate cerise.
-- Résultat obtenu au contrôle local : Salami et Tomate cerise.
-- Écart : aucun.
SELECT i.nom AS nom_ingredient
FROM ingredient AS i
LEFT JOIN comprend AS c ON c.id_ingredient = i.id_ingredient
WHERE c.id_ingredient IS NULL
ORDER BY i.nom ASC;

-- Requête 10 : Afficher les focaccias qui ne contiennent pas de champignons.
-- Résultat attendu : Américaine et Hawaienne.
-- Résultat obtenu au contrôle local : Américaine et Hawaienne.
-- Écart : aucun.
SELECT f.nom AS nom_focaccia
FROM focaccia AS f
WHERE NOT EXISTS (
    SELECT 1
    FROM comprend AS c
    INNER JOIN ingredient AS i ON i.id_ingredient = c.id_ingredient
    WHERE c.id_focaccia = f.id_focaccia
      AND i.nom = 'Champignon'
)
ORDER BY f.nom ASC;

