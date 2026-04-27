CREATE DATABASE IF NOT EXISTS hotel_royal
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE hotel_royal;

-- ============================================================
-- 2. TABLE : utilisateurs
-- ============================================================
CREATE TABLE IF NOT EXISTS utilisateurs (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    nom           VARCHAR(100)  NOT NULL,
    email         VARCHAR(150)  NOT NULL UNIQUE,
    mot_de_passe  VARCHAR(255)  NOT NULL,
    role          ENUM('client', 'admin') NOT NULL DEFAULT 'client',
    date_creation DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ============================================================
-- 3. TABLE : chambres
-- ============================================================
CREATE TABLE IF NOT EXISTS chambres (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    numero       VARCHAR(10)   NOT NULL UNIQUE,
    type         ENUM('Standard', 'Deluxe', 'Suite') NOT NULL,
    prix         DECIMAL(10,2) NOT NULL,
    description  TEXT,
    disponible   BOOLEAN DEFAULT TRUE,
    date_creation DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ============================================================
-- 4. TABLE : reservations
-- ============================================================
CREATE TABLE IF NOT EXISTS reservations (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    id_utilisateur INT NOT NULL,
    id_chambre     INT NOT NULL,
    date_debut     DATE NOT NULL,
    date_fin       DATE NOT NULL,
    etat           ENUM('CONFIRMEE', 'ANNULEE') NOT NULL DEFAULT 'CONFIRMEE',
    date_creation  DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reservation_utilisateur
        FOREIGN KEY (id_utilisateur) REFERENCES utilisateurs(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_reservation_chambre
        FOREIGN KEY (id_chambre) REFERENCES chambres(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ============================================================
-- 5. TABLE : contacts (messages du formulaire contact)
-- ============================================================
CREATE TABLE IF NOT EXISTS contacts (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    nom       VARCHAR(100) NOT NULL,
    email     VARCHAR(150) NOT NULL,
    sujet     VARCHAR(200),
    message   TEXT         NOT NULL,
    lu        BOOLEAN DEFAULT FALSE,
    date_envoi DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ============================================================
-- 6. DONNÉES DE TEST
-- ============================================================

-- Compte admin (mot de passe : admin123 — à hacher en production)
INSERT INTO utilisateurs (nom, email, mot_de_passe, role) VALUES
('Kensley TOUSSAINT',      'admin@hotelroyal.ht',   'admin123',  'admin'),
('Rood-Kendjino DEMARAIS', 'rood@hotelroyal.ht',    'admin123',  'admin'),
('Jean Pierre CLIENT',     'client@hotelroyal.ht',  'client123', 'client'),
('Marie Sophie DUPONT',    'marie@gmail.com',        'marie123',  'client'),
('Carlos JEAN-BAPTISTE',   'carlos@gmail.com',       'carlos123', 'client');

-- Chambres
INSERT INTO chambres (numero, type, prix, description, disponible) VALUES
('101', 'Standard', 80.00,  'Chambre confortable avec lit double, TV, Wi-Fi.',          TRUE),
('102', 'Standard', 80.00,  'Chambre simple avec vue sur le jardin.',                   TRUE),
('103', 'Standard', 85.00,  'Chambre standard avec balcon.',                            FALSE),
('201', 'Deluxe',  140.00,  'Chambre spacieuse avec baignoire et vue panoramique.',     TRUE),
('202', 'Deluxe',  145.00,  'Chambre deluxe avec salon séparé.',                        TRUE),
('203', 'Deluxe',  150.00,  'Suite junior avec terrasse privée.',                       FALSE),
('301', 'Suite',   280.00,  'Suite royale avec jacuzzi, bar et service butler 24h.',    TRUE),
('302', 'Suite',   300.00,  'Suite présidentielle avec salle de réunion privée.',       TRUE),
('303', 'Suite',   320.00,  'Penthouse avec piscine privée et vue 360°.',               FALSE);

-- Réservations de test
INSERT INTO reservations (id_utilisateur, id_chambre, date_debut, date_fin, etat) VALUES
(3, 1, '2026-04-05', '2026-04-10', 'CONFIRMEE'),
(3, 4, '2026-05-01', '2026-05-07', 'CONFIRMEE'),
(4, 7, '2026-04-15', '2026-04-20', 'CONFIRMEE'),
(5, 2, '2026-03-10', '2026-03-15', 'ANNULEE'),
(4, 5, '2026-06-01', '2026-06-05', 'CONFIRMEE');

-- Messages de contact
INSERT INTO contacts (nom, email, sujet, message) VALUES
('Marie Dupont',   'marie@gmail.com',  'Demande de renseignements', 'Bonjour, je souhaite savoir si les animaux sont acceptés.'),
('Carlos Jean',    'carlos@gmail.com', 'Réservation de groupe',    'Nous sommes un groupe de 15 personnes pour une semaine en juillet.');

-- ============================================================
-- 7. VUES UTILES
-- ============================================================

-- Vue : détail des réservations avec noms
CREATE OR REPLACE VIEW vue_reservations AS
SELECT
    r.id            AS id_reservation,
    u.nom           AS nom_client,
    u.email         AS email_client,
    c.numero        AS numero_chambre,
    c.type          AS type_chambre,
    c.prix          AS prix_nuit,
    r.date_debut,
    r.date_fin,
    DATEDIFF(r.date_fin, r.date_debut) AS nb_nuits,
    (DATEDIFF(r.date_fin, r.date_debut) * c.prix) AS total_prix,
    r.etat,
    r.date_creation
FROM reservations r
JOIN utilisateurs u ON r.id_utilisateur = u.id
JOIN chambres     c ON r.id_chambre     = c.id;

-- Vue : statistiques dashboard admin
CREATE OR REPLACE VIEW vue_stats AS
SELECT
    (SELECT COUNT(*) FROM utilisateurs WHERE role = 'client')         AS total_clients,
    (SELECT COUNT(*) FROM chambres)                                    AS total_chambres,
    (SELECT COUNT(*) FROM chambres WHERE disponible = TRUE)           AS chambres_dispo,
    (SELECT COUNT(*) FROM reservations WHERE etat = 'CONFIRMEE')      AS reservations_actives,
    (SELECT COUNT(*) FROM contacts WHERE lu = FALSE)                   AS messages_non_lus,
    (SELECT IFNULL(SUM(DATEDIFF(date_fin,date_debut)*
        (SELECT prix FROM chambres WHERE id = r2.id_chambre)),0)
     FROM reservations r2 WHERE etat = 'CONFIRMEE')                   AS revenu_total;
     
     
     
     -- Ajouter la colonne etat si elle n'existe pas encore
ALTER TABLE chambres
    ADD COLUMN  etat ENUM('disponible','occupee','reservee')
    NOT NULL DEFAULT 'disponible'
    AFTER prix;
 
-- Synchroniser etat avec disponible pour les données existantes
UPDATE chambres SET etat = 'disponible' WHERE disponible = TRUE;
UPDATE chambres SET etat = 'occupee'   WHERE disponible = FALSE;
 
-- Vérification
SELECT id, numero, type, prix, etat, disponible FROM chambres;