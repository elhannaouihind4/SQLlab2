 SCHEMA BIBLIOTHEQUE SCOLAIRE
DROP DATABASE IF EXISTS bibliotheque;
CREATE DATABASE bibliotheque 
    CHARACTER SET utf8mb4 
    COLLATE utf8mb4_unicode_ci;
USE bibliotheque;

-- Table Auteur
CREATE TABLE Auteur (
    id_auteur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    INDEX idx_nom (nom)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table Abonne
CREATE TABLE Abonne (
    id_abonne INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    INDEX idx_nom (nom),
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table Ouvrage
CREATE TABLE Ouvrage (
    id_ouvrage INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(200) NOT NULL,
    disponibilite BOOLEAN DEFAULT TRUE,
    id_auteur INT NOT NULL,
    FOREIGN KEY (id_auteur) REFERENCES Auteur(id_auteur) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    INDEX idx_titre (titre),
    INDEX idx_disponibilite (disponibilite),
    INDEX idx_id_auteur (id_auteur)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table Emprunt
CREATE TABLE Emprunt (
    id_emprunt INT AUTO_INCREMENT PRIMARY KEY,
    date_debut DATE NOT NULL,
    date_fin DATE NULL,
    id_abonne INT NOT NULL,
    id_ouvrage INT NOT NULL,
    FOREIGN KEY (id_abonne) REFERENCES Abonne(id_abonne) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    FOREIGN KEY (id_ouvrage) REFERENCES Ouvrage(id_ouvrage) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    CONSTRAINT chk_dates CHECK (date_fin IS NULL OR date_debut <= date_fin),
    INDEX idx_date_debut (date_debut),
    INDEX idx_id_abonne (id_abonne),
    INDEX idx_id_ouvrage (id_ouvrage)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Index additionnels
ALTER TABLE Ouvrage ADD INDEX idx_disponible (disponibilite);
ALTER TABLE Emprunt ADD INDEX idx_date_fin (date_fin);