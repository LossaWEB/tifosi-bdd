-- ============================================================================
-- TIFOSI - Création de la base et de son schéma relationnel
-- Cible : MySQL 8.0.16+ (les contraintes CHECK sont effectivement appliquées)
-- Exécuter ce fichier avec un compte administrateur MySQL.
-- IMPORTANT : remplacer le mot de passe fictif avant toute exécution.
-- Ne jamais publier un vrai mot de passe dans le dépôt GitHub.
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `tifosi`
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- Compte local dédié : les privilèges sont limités à la base tifosi.
CREATE USER IF NOT EXISTS 'tifosi'@'localhost'
    IDENTIFIED BY 'REMPLACER_PAR_UN_MOT_DE_PASSE_FORT';
GRANT ALL PRIVILEGES ON `tifosi`.* TO 'tifosi'@'localhost';

USE `tifosi`;

-- ---------------------------------------------------------------------------
-- Tables principales
-- ---------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `ingredient` (
    `id_ingredient` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nom` VARCHAR(50) NOT NULL,
    PRIMARY KEY (`id_ingredient`),
    CONSTRAINT `uq_ingredient_nom` UNIQUE (`nom`),
    CONSTRAINT `chk_ingredient_nom_non_vide` CHECK (CHAR_LENGTH(TRIM(`nom`)) > 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `focaccia` (
    `id_focaccia` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nom` VARCHAR(50) NOT NULL,
    `prix` DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (`id_focaccia`),
    CONSTRAINT `uq_focaccia_nom` UNIQUE (`nom`),
    CONSTRAINT `chk_focaccia_nom_non_vide` CHECK (CHAR_LENGTH(TRIM(`nom`)) > 0),
    CONSTRAINT `chk_focaccia_prix_positif` CHECK (`prix` > 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `marque` (
    `id_marque` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nom` VARCHAR(50) NOT NULL,
    PRIMARY KEY (`id_marque`),
    CONSTRAINT `uq_marque_nom` UNIQUE (`nom`),
    CONSTRAINT `chk_marque_nom_non_vide` CHECK (CHAR_LENGTH(TRIM(`nom`)) > 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `client` (
    `id_client` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nom` VARCHAR(50) NOT NULL,
    `email` VARCHAR(50) NOT NULL,
    `code_postal` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id_client`),
    CONSTRAINT `uq_client_email` UNIQUE (`email`),
    CONSTRAINT `chk_client_nom_non_vide` CHECK (CHAR_LENGTH(TRIM(`nom`)) > 0),
    CONSTRAINT `chk_client_code_postal` CHECK (`code_postal` BETWEEN 0 AND 99999)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------------
-- Tables dépendantes et associations
-- ---------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `boisson` (
    `id_boisson` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nom` VARCHAR(50) NOT NULL,
    `id_marque` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id_boisson`),
    CONSTRAINT `uq_boisson_nom` UNIQUE (`nom`),
    CONSTRAINT `chk_boisson_nom_non_vide` CHECK (CHAR_LENGTH(TRIM(`nom`)) > 0),
    INDEX `idx_boisson_marque` (`id_marque`),
    CONSTRAINT `fk_boisson_marque`
        FOREIGN KEY (`id_marque`) REFERENCES `marque` (`id_marque`)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `menu` (
    `id_menu` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nom` VARCHAR(50) NOT NULL,
    `prix` DECIMAL(5,2) NOT NULL,
    `id_focaccia` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id_menu`),
    CONSTRAINT `chk_menu_nom_non_vide` CHECK (CHAR_LENGTH(TRIM(`nom`)) > 0),
    CONSTRAINT `chk_menu_prix_positif` CHECK (`prix` > 0),
    INDEX `idx_menu_focaccia` (`id_focaccia`),
    CONSTRAINT `fk_menu_focaccia`
        FOREIGN KEY (`id_focaccia`) REFERENCES `focaccia` (`id_focaccia`)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Association N:N : une focaccia comprend un ou plusieurs ingrédients.
-- La quantité est exprimée en grammes, conformément au fichier fourni.
CREATE TABLE IF NOT EXISTS `comprend` (
    `id_ingredient` INT UNSIGNED NOT NULL,
    `id_focaccia` INT UNSIGNED NOT NULL,
    `quantite` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id_ingredient`, `id_focaccia`),
    INDEX `idx_comprend_focaccia` (`id_focaccia`, `id_ingredient`),
    CONSTRAINT `chk_comprend_quantite_positive` CHECK (`quantite` > 0),
    CONSTRAINT `fk_comprend_ingredient`
        FOREIGN KEY (`id_ingredient`) REFERENCES `ingredient` (`id_ingredient`)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `fk_comprend_focaccia`
        FOREIGN KEY (`id_focaccia`) REFERENCES `focaccia` (`id_focaccia`)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Association N:N : un client peut acheter plusieurs menus, à plusieurs dates.
CREATE TABLE IF NOT EXISTS `achete` (
    `id_client` INT UNSIGNED NOT NULL,
    `id_menu` INT UNSIGNED NOT NULL,
    `date_achat` DATE NOT NULL,
    PRIMARY KEY (`id_client`, `id_menu`, `date_achat`),
    INDEX `idx_achete_menu` (`id_menu`),
    CONSTRAINT `fk_achete_client`
        FOREIGN KEY (`id_client`) REFERENCES `client` (`id_client`)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `fk_achete_menu`
        FOREIGN KEY (`id_menu`) REFERENCES `menu` (`id_menu`)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Association N:N : un menu contient au moins une boisson dans le modèle conceptuel.
CREATE TABLE IF NOT EXISTS `contient` (
    `id_menu` INT UNSIGNED NOT NULL,
    `id_boisson` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id_menu`, `id_boisson`),
    INDEX `idx_contient_boisson` (`id_boisson`),
    CONSTRAINT `fk_contient_menu`
        FOREIGN KEY (`id_menu`) REFERENCES `menu` (`id_menu`)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `fk_contient_boisson`
        FOREIGN KEY (`id_boisson`) REFERENCES `boisson` (`id_boisson`)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Remarque de modélisation : les clés étrangères garantissent l'intégrité
-- référentielle. Les cardinalités minimales 1,n du MCD (au moins un ingrédient
-- par focaccia et au moins une boisson par menu) doivent aussi être contrôlées
-- au niveau de la transaction ou de l'application lors de la création.
