-- Création de la base de données
CREATE DATABASE IF NOT EXISTS cinema;
USE cinema;

-- Table genre
CREATE TABLE genre (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE
);

-- Table film
CREATE TABLE film (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL,
    realisateur VARCHAR(255) NOT NULL,
    date_sortie DATE NOT NULL
);

-- Table de liaison film_genre (many-to-many)
CREATE TABLE film_genre (
    id_film INT NOT NULL,
    id_genre INT NOT NULL,
    PRIMARY KEY (id_film, id_genre),
    FOREIGN KEY (id_film) REFERENCES film(id) ON DELETE CASCADE,
    FOREIGN KEY (id_genre) REFERENCES genre(id) ON DELETE CASCADE
);

-- Table salle
CREATE TABLE salle (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    capacite INT NOT NULL CHECK (capacite > 0)
);

-- Table place
CREATE TABLE place (
    id INT PRIMARY KEY AUTO_INCREMENT,
    numero VARCHAR(20) NOT NULL,
    id_salle INT NOT NULL,
    numero_place INT NOT NULL,
    UNIQUE KEY unique_place_salle (id_salle, numero_place),
    FOREIGN KEY (id_salle) REFERENCES salle(id) ON DELETE CASCADE
);

-- Table typeClient
CREATE TABLE typeClient (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE
);

-- Table historiquePrix (corrigé le nom)
CREATE TABLE historiquePrix (
    id INT PRIMARY KEY AUTO_INCREMENT,
    prix DECIMAL(10,2) NOT NULL CHECK (prix >= 0),
    dateReport DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_typeClient INT NOT NULL,
    FOREIGN KEY (id_typeClient) REFERENCES typeClient(id) ON DELETE CASCADE
);

-- Table seance
CREATE TABLE seance (
    id INT PRIMARY KEY AUTO_INCREMENT,
    daty DATE NOT NULL, -- date de la séance
    heureDebut TIME NOT NULL,
    heureFin TIME NOT NULL,
    id_salle INT NOT NULL,
    id_film INT NOT NULL,
    FOREIGN KEY (id_salle) REFERENCES salle(id) ON DELETE CASCADE,
    FOREIGN KEY (id_film) REFERENCES film(id) ON DELETE CASCADE,
    CHECK (heureFin > heureDebut)
);

-- Table ticket
CREATE TABLE ticket (
    id INT PRIMARY KEY AUTO_INCREMENT,
    prix DECIMAL(10,2) NOT NULL CHECK (prix >= 0),
    id_seance INT NOT NULL,
    id_place INT NOT NULL,
    id_historiquePrix INT NOT NULL,
    date_achat DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_seance_place (id_seance, id_place),
    FOREIGN KEY (id_seance) REFERENCES seance(id) ON DELETE CASCADE,
    FOREIGN KEY (id_place) REFERENCES place(id) ON DELETE CASCADE,
    FOREIGN KEY (id_historiquePrix) REFERENCES historiquePrix(id) ON DELETE CASCADE
);

-- Index pour améliorer les performances
CREATE INDEX idx_film_nom ON film(nom);
CREATE INDEX idx_seance_daty ON seance(daty);
CREATE INDEX idx_historiquePrix_date ON historiquePrix(dateReport);
CREATE INDEX idx_ticket_date ON ticket(date_achat);