-- ============================================================
-- PROJET : AFRICA BUSINESS SARL
-- Fichier : africa_business.sql
-- Description : Création de la base, des tables, des données,
--               des requêtes de gestion et de l'administration
-- SGBD : MySQL 8.0+ / MariaDB 10.5+
-- Auteur : Eric AGUE
-- ============================================================

-- ============================================================
-- 0. PRÉPARATION
-- ============================================================
DROP DATABASE IF EXISTS africa_business;
CREATE DATABASE africa_business
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE africa_business;

SET FOREIGN_KEY_CHECKS = 0;

-- ============================================================
-- 1. CRÉATION DES TABLES (MPD)
-- ============================================================

-- Table Service
CREATE TABLE service (
    idService       INT AUTO_INCREMENT PRIMARY KEY,
    libelle         VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Table Employe
CREATE TABLE employe (
    idEmploye       INT AUTO_INCREMENT PRIMARY KEY,
    nom             VARCHAR(50)  NOT NULL,
    prenoms         VARCHAR(100) NOT NULL,
    adresse         VARCHAR(150),
    telephone       VARCHAR(20),
    fonction        VARCHAR(50),
    idService       INT NOT NULL,
    CONSTRAINT fk_employe_service
        FOREIGN KEY (idService) REFERENCES service(idService)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Table Utilisateur
CREATE TABLE utilisateur (
    idUtilisateur   INT AUTO_INCREMENT PRIMARY KEY,
    login           VARCHAR(50)  NOT NULL UNIQUE,
    motDePasse      VARCHAR(255) NOT NULL,
    role            VARCHAR(30)  NOT NULL,
    idEmploye       INT NOT NULL UNIQUE,
    CONSTRAINT fk_utilisateur_employe
        FOREIGN KEY (idEmploye) REFERENCES employe(idEmploye)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

-- Table Client
CREATE TABLE client (
    idClient        INT AUTO_INCREMENT PRIMARY KEY,
    nom             VARCHAR(50)  NOT NULL,
    prenoms         VARCHAR(100) NOT NULL,
    adresse         VARCHAR(150),
    telephone       VARCHAR(20),
    email           VARCHAR(100)
) ENGINE=InnoDB;

-- Table Fournisseur
CREATE TABLE fournisseur (
    idFournisseur   INT AUTO_INCREMENT PRIMARY KEY,
    nom             VARCHAR(100) NOT NULL,
    adresse         VARCHAR(150),
    telephone       VARCHAR(20),
    contact         VARCHAR(100)
) ENGINE=InnoDB;

-- Table Produit
CREATE TABLE produit (
    idProduit       INT AUTO_INCREMENT PRIMARY KEY,
    reference       VARCHAR(50)  NOT NULL UNIQUE,
    designation     VARCHAR(100) NOT NULL,
    prixAchat       DECIMAL(10,2) NOT NULL DEFAULT 0,
    prixVente       DECIMAL(10,2) NOT NULL DEFAULT 0,
    quantiteStock   INT NOT NULL DEFAULT 0,
    seuilAlerte     INT NOT NULL DEFAULT 5
) ENGINE=InnoDB;

-- Table Vente
CREATE TABLE vente (
    idVente         INT AUTO_INCREMENT PRIMARY KEY,
    dateVente       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    montantTotal    DECIMAL(12,2) NOT NULL DEFAULT 0,
    idClient        INT NOT NULL,
    idEmploye       INT NOT NULL,
    CONSTRAINT fk_vente_client
        FOREIGN KEY (idClient) REFERENCES client(idClient)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_vente_employe
        FOREIGN KEY (idEmploye) REFERENCES employe(idEmploye)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Table LigneVente
CREATE TABLE ligne_vente (
    idLigne         INT AUTO_INCREMENT PRIMARY KEY,
    quantite        INT NOT NULL,
    prixUnitaire    DECIMAL(10,2) NOT NULL,
    idVente         INT NOT NULL,
    idProduit       INT NOT NULL,
    CONSTRAINT fk_ligne_vente_vente
        FOREIGN KEY (idVente) REFERENCES vente(idVente)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_ligne_vente_produit
        FOREIGN KEY (idProduit) REFERENCES produit(idProduit)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Table Facture
CREATE TABLE facture (
    idFacture       INT AUTO_INCREMENT PRIMARY KEY,
    numero          VARCHAR(30) NOT NULL UNIQUE,
    dateFacture     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    montantTotal    DECIMAL(12,2) NOT NULL,
    statut          ENUM('payee','partielle','impayee') NOT NULL DEFAULT 'impayee',
    idVente         INT NOT NULL UNIQUE,
    CONSTRAINT fk_facture_vente
        FOREIGN KEY (idVente) REFERENCES vente(idVente)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

-- Table Paiement
CREATE TABLE paiement (
    idPaiement      INT AUTO_INCREMENT PRIMARY KEY,
    datePaiement    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    montant         DECIMAL(12,2) NOT NULL,
    modePaiement    VARCHAR(30) NOT NULL,
    idFacture       INT NOT NULL,
    CONSTRAINT fk_paiement_facture
        FOREIGN KEY (idFacture) REFERENCES facture(idFacture)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Table CommandeFournisseur
CREATE TABLE commande_fournisseur (
    idCommande      INT AUTO_INCREMENT PRIMARY KEY,
    dateCommande    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    statut          VARCHAR(30) NOT NULL DEFAULT 'en cours',
    idFournisseur   INT NOT NULL,
    CONSTRAINT fk_commande_fournisseur
        FOREIGN KEY (idFournisseur) REFERENCES fournisseur(idFournisseur)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Table LigneCommande
CREATE TABLE ligne_commande (
    idLigneCommande INT AUTO_INCREMENT PRIMARY KEY,
    quantite        INT NOT NULL,
    prixUnitaire    DECIMAL(10,2) NOT NULL,
    idCommande      INT NOT NULL,
    idProduit       INT NOT NULL,
    CONSTRAINT fk_ligne_commande_commande
        FOREIGN KEY (idCommande) REFERENCES commande_fournisseur(idCommande)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_ligne_commande_produit
        FOREIGN KEY (idProduit) REFERENCES produit(idProduit)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- 2. INDEX POUR OPTIMISER LES REQUÊTES
-- ============================================================
CREATE INDEX idx_vente_date        ON vente(dateVente);
CREATE INDEX idx_vente_client      ON vente(idClient);
CREATE INDEX idx_vente_employe     ON vente(idEmploye);
CREATE INDEX idx_facture_statut    ON facture(statut);
CREATE INDEX idx_paiement_facture  ON paiement(idFacture);
CREATE INDEX idx_produit_stock     ON produit(quantiteStock);

-- ============================================================
-- 3. INSERTION DES DONNÉES D'EXEMPLE
-- ============================================================

INSERT INTO service (libelle) VALUES
('Direction Generale'),
('Commercial'),
('Achats'),
('Magasin'),
('Comptabilite'),
('Ressources Humaines');

INSERT INTO employe (nom, prenoms, adresse, telephone, fonction, idService) VALUES
('AGUE',   'Eric',   'Cotonou',  '97000001', 'Directeur General', 1),
('DOSSOU', 'Alice',  'Cotonou',  '97000002', 'Commercial',        2),
('KPADE',  'Bruno',  'Porto-Novo','97000003','Commercial',        2),
('HOUNSA', 'Celine', 'Abomey',   '97000004', 'Responsable Achats',3),
('ADJOVI', 'David',  'Cotonou',  '97000005', 'Responsable Magasin',4),
('SOSSOU', 'Estelle','Parakou',  '97000006', 'Comptable',         5),
('GBAGUIDI','Felix', 'Cotonou',  '97000007', 'Responsable RH',    6);

INSERT INTO utilisateur (login, motDePasse, role, idEmploye) VALUES
('eric.ague',    SHA2('pass1234',256), 'admin',       1),
('alice.dossou', SHA2('pass1234',256), 'commercial',  2),
('bruno.kpade',  SHA2('pass1234',256), 'commercial',  3),
('celine.hounsa',SHA2('pass1234',256), 'achats',      4),
('david.adjovi', SHA2('pass1234',256), 'magasin',     5),
('estelle.sossou',SHA2('pass1234',256),'comptable',   6),
('felix.gbaguidi',SHA2('pass1234',256),'rh',          7);

INSERT INTO client (nom, prenoms, adresse, telephone, email) VALUES
('TOSSOU',  'Georges', 'Cotonou',    '96000001', 'georges.tossou@mail.com'),
('AKPLOGAN','Hortense','Calavi',     '96000002', 'hortense.akplogan@mail.com'),
('ZINSOU',  'Irene',   'Cotonou',    '96000003', 'irene.zinsou@mail.com'),
('DANSOU',  'Jacques', 'Porto-Novo', '96000004', 'jacques.dansou@mail.com'),
('AGOSSOU', 'Karine',  'Abomey',     '96000005', 'karine.agossou@mail.com');

INSERT INTO fournisseur (nom, adresse, telephone, contact) VALUES
('TECH DISTRIB', 'Cotonou', '95000001', 'M. Alassane'),
('BUREAU PLUS',  'Cotonou', '95000002', 'Mme Bello'),
('INFO GROSS',   'Lome',    '95000003', 'M. Koffi');

INSERT INTO produit (reference, designation, prixAchat, prixVente, quantiteStock, seuilAlerte) VALUES
('PC-001', 'Ordinateur portable HP',  250000, 320000, 15, 5),
('PC-002', 'Ordinateur portable Dell',280000, 350000, 10, 5),
('SOU-01', 'Souris optique Logitech',  5000,   8000, 50, 10),
('CLA-01', 'Clavier mecanique',        8000,  12000, 40, 10),
('IMP-01', 'Imprimante laser',       120000, 160000,  8, 3),
('ECR-01', 'Ecran 24 pouces',         60000,  85000, 20, 5),
('USB-01', 'Cle USB 32 Go',            4000,   7000,100, 20);

INSERT INTO vente (dateVente, montantTotal, idClient, idEmploye) VALUES
('2025-01-05 10:00:00', 648000, 1, 2),
('2025-01-10 11:30:00', 24000,  2, 2),
('2025-01-15 09:15:00', 350000, 3, 3),
('2025-02-01 14:00:00', 160000, 4, 3),
('2025-02-10 16:45:00', 170000, 5, 2),
('2025-03-01 10:30:00', 640000, 1, 3),
('2025-03-15 15:00:00', 12000,  2, 2);

INSERT INTO ligne_vente (quantite, prixUnitaire, idVente, idProduit) VALUES
(2, 320000, 1, 1),
(1,   8000, 1, 3),
(3,   8000, 2, 3),
(1, 350000, 3, 2),
(1, 160000, 4, 5),
(2,  85000, 5, 6),
(2, 320000, 6, 1),
(1,  12000, 7, 4);

INSERT INTO facture (numero, dateFacture, montantTotal, statut, idVente) VALUES
('FAC-2025-001', '2025-01-05 10:05:00', 648000, 'payee',     1),
('FAC-2025-002', '2025-01-10 11:35:00', 24000,  'payee',     2),
('FAC-2025-003', '2025-01-15 09:20:00', 350000, 'partielle', 3),
('FAC-2025-004', '2025-02-01 14:05:00', 160000, 'impayee',   4),
('FAC-2025-005', '2025-02-10 16:50:00', 170000, 'payee',     5),
('FAC-2025-006', '2025-03-01 10:35:00', 640000, 'partielle', 6),
('FAC-2025-007', '2025-03-15 15:05:00', 12000,  'payee',     7);

INSERT INTO paiement (datePaiement, montant, modePaiement, idFacture) VALUES
('2025-01-05 10:30:00', 648000, 'Especes', 1),
('2025-01-10 12:00:00', 24000,  'Mobile Money', 2),
('2025-01-20 09:00:00', 200000, 'Virement', 3),
('2025-02-15 10:00:00', 170000, 'Cheque', 5),
('2025-03-10 11:00:00', 300000, 'Virement', 6),
('2025-03-15 15:30:00', 12000,  'Especes', 7);

INSERT INTO commande_fournisseur (dateCommande, statut, idFournisseur) VALUES
('2025-01-02 08:00:00', 'livree',    1),
('2025-02-05 09:30:00', 'livree',    2),
('2025-03-01 10:00:00', 'en cours',  3);

INSERT INTO ligne_commande (quantite, prixUnitaire, idCommande, idProduit) VALUES
(10, 250000, 1, 1),
(20,   5000, 1, 3),
(30,   8000, 2, 4),
( 5, 120000, 3, 5),
(10,  60000, 3, 6);

-- ============================================================
-- 4. LES 10 REQUÊTES DE GESTION
-- ============================================================

-- 4.1 Les 5 produits les plus vendus
SELECT p.reference, p.designation, SUM(lv.quantite) AS quantiteVendue
FROM produit p
JOIN ligne_vente lv ON p.idProduit = lv.idProduit
GROUP BY p.idProduit, p.reference, p.designation
ORDER BY quantiteVendue DESC
LIMIT 5;

-- 4.2 Les clients ayant effectué moins de 3 achats
SELECT c.idClient, c.nom, c.prenoms, COUNT(v.idVente) AS nombreAchats
FROM client c
LEFT JOIN vente v ON c.idClient = v.idClient
GROUP BY c.idClient, c.nom, c.prenoms
HAVING COUNT(v.idVente) < 3
ORDER BY nombreAchats ASC;

-- 4.3 Le montant total des ventes par commercial
SELECT e.idEmploye, e.nom, e.prenoms, SUM(v.montantTotal) AS chiffreAffaires
FROM employe e
JOIN vente v ON e.idEmploye = v.idEmploye
WHERE e.idService = 2
GROUP BY e.idEmploye, e.nom, e.prenoms
ORDER BY chiffreAffaires DESC;

-- 4.4 Les fournisseurs de l'entreprise
SELECT idFournisseur, nom, adresse, telephone, contact
FROM fournisseur
ORDER BY nom;

-- 4.5 Les produits qui n'ont jamais été vendus
SELECT p.idProduit, p.reference, p.designation, p.quantiteStock
FROM produit p
LEFT JOIN ligne_vente lv ON p.idProduit = lv.idProduit
WHERE lv.idProduit IS NULL
ORDER BY p.reference;

-- 4.6 Les factures impayées ou partiellement payées
SELECT f.numero, f.dateFacture, f.montantTotal, f.statut,
       COALESCE(SUM(p.montant),0) AS montantPaye,
       (f.montantTotal - COALESCE(SUM(p.montant),0)) AS soldeRestant,
       c.nom, c.prenoms
FROM facture f
JOIN vente v ON f.idVente = v.idVente
JOIN client c ON v.idClient = c.idClient
LEFT JOIN paiement p ON f.idFacture = p.idFacture
WHERE f.statut IN ('impayee','partielle')
GROUP BY f.idFacture, f.numero, f.dateFacture, f.montantTotal,
         f.statut, c.nom, c.prenoms
ORDER BY f.dateFacture;

-- 4.7 Le montant total des paiements reçus
SELECT SUM(montant) AS totalPaiements,
       COUNT(*) AS nombrePaiements
FROM paiement;

-- 4.8 Les ventes réalisées entre deux dates (exemple : janvier et février 2025)
SELECT v.idVente, v.dateVente, v.montantTotal,
       c.nom AS clientNom, c.prenoms AS clientPrenoms,
       e.nom AS commercialNom, e.prenoms AS commercialPrenoms
FROM vente v
JOIN client c   ON v.idClient  = c.idClient
JOIN employe e  ON v.idEmploye = e.idEmploye
WHERE v.dateVente BETWEEN '2025-01-01 00:00:00' AND '2025-02-28 23:59:59'
ORDER BY v.dateVente;

-- 4.9 Le meilleur client selon le montant total de ses achats
SELECT c.idClient, c.nom, c.prenoms, SUM(v.montantTotal) AS totalAchats
FROM client c
JOIN vente v ON c.idClient = v.idClient
GROUP BY c.idClient, c.nom, c.prenoms
ORDER BY totalAchats DESC
LIMIT 1;

-- 4.10 Le chiffre d'affaires de chaque commercial
SELECT e.idEmploye, e.nom, e.prenoms,
       COUNT(v.idVente) AS nombreVentes,
       COALESCE(SUM(v.montantTotal),0) AS chiffreAffaires
FROM employe e
LEFT JOIN vente v ON e.idEmploye = v.idEmploye
WHERE e.idService = 2
GROUP BY e.idEmploye, e.nom, e.prenoms
ORDER BY chiffreAffaires DESC;

-- ============================================================
-- 5. ADMINISTRATION DE LA BASE (à exécuter avec un compte root)
-- ============================================================

-- 5.1 Création des utilisateurs MySQL
-- (les mots de passe sont des exemples, à changer en production)
CREATE USER IF NOT EXISTS 'ab_admin'@'localhost'      IDENTIFIED BY 'Admin@2025!';
CREATE USER IF NOT EXISTS 'ab_commercial'@'localhost' IDENTIFIED BY 'Comm@2025!';
CREATE USER IF NOT EXISTS 'ab_magasin'@'localhost'    IDENTIFIED BY 'Mag@2025!';
CREATE USER IF NOT EXISTS 'ab_compta'@'localhost'     IDENTIFIED BY 'Compta@2025!';
CREATE USER IF NOT EXISTS 'ab_rh'@'localhost'         IDENTIFIED BY 'RH@2025!';

-- 5.2 Attribution des privilèges
-- Administrateur : tous les droits sur la base
GRANT ALL PRIVILEGES ON africa_business.* TO 'ab_admin'@'localhost';

-- Commercial : lecture et écriture sur clients, ventes, lignes de vente, factures
GRANT SELECT, INSERT, UPDATE ON africa_business.client       TO 'ab_commercial'@'localhost';
GRANT SELECT, INSERT, UPDATE ON africa_business.vente        TO 'ab_commercial'@'localhost';
GRANT SELECT, INSERT, UPDATE ON africa_business.ligne_vente  TO 'ab_commercial'@'localhost';
GRANT SELECT, INSERT, UPDATE ON africa_business.facture      TO 'ab_commercial'@'localhost';
GRANT SELECT                  ON africa_business.produit     TO 'ab_commercial'@'localhost';

-- Magasin : lecture et écriture sur produits, commandes fournisseur
GRANT SELECT, INSERT, UPDATE ON africa_business.produit              TO 'ab_magasin'@'localhost';
GRANT SELECT, INSERT, UPDATE ON africa_business.commande_fournisseur TO 'ab_magasin'@'localhost';
GRANT SELECT, INSERT, UPDATE ON africa_business.ligne_commande       TO 'ab_magasin'@'localhost';

-- Comptabilité : lecture sur ventes et factures, écriture sur paiements
GRANT SELECT                 ON africa_business.vente     TO 'ab_compta'@'localhost';
GRANT SELECT                 ON africa_business.facture   TO 'ab_compta'@'localhost';
GRANT SELECT, INSERT, UPDATE ON africa_business.paiement  TO 'ab_compta'@'localhost';

-- RH : lecture et écriture sur employes et services
GRANT SELECT, INSERT, UPDATE ON africa_business.employe TO 'ab_rh'@'localhost';
GRANT SELECT                 ON africa_business.service TO 'ab_rh'@'localhost';

FLUSH PRIVILEGES;

-- 5.3 Vérification des privilèges
SHOW GRANTS FOR 'ab_admin'@'localhost';
SHOW GRANTS FOR 'ab_commercial'@'localhost';
SHOW GRANTS FOR 'ab_magasin'@'localhost';
SHOW GRANTS FOR 'ab_compta'@'localhost';
SHOW GRANTS FOR 'ab_rh'@'localhost';
