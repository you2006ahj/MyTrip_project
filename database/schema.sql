CREATE TABLE client(
idClient SERIAL PRIMARY KEY,
nom VARCHAR(100) NOT NULL,
prenom VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
motDePasse VARCHAR(255) NOT NULL
);

CREATE TABLE ville(
idVille SERIAL PRIMARY KEY,
nom VARCHAR(100) NOT NULL,
pays VARCHAR(100) NOT NULL
);

CREATE TABLE voyage(
idVoyage SERIAL PRIMARY KEY,
dateDepart DATE NOT NULL,
duree INTEGER NOT NULL ,
budget NUMERIC(10,2) NOT NULL,
idClient INT NOT NULL REFERENCES client(idClient) ON DELETE CASCADE,
idVilleOrigine INT NOT NULL REFERENCES ville(idVille),
idVilleDestination INT NOT NULL REFERENCES ville(idVille)
);
CREATE TABLE hotel (
    idHotel SERIAL PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    adresse TEXT,
    qualite INT CHECK (qualite BETWEEN 1 AND 5),
    prixMoyen NUMERIC(10, 2),
    idVille INT NOT NULL REFERENCES ville(idVille)
);
CREATE TABLE voyage_hotel (
    idVoyage INT REFERENCES voyage(idVoyage) ON DELETE CASCADE,
    idHotel INT REFERENCES hotel(idHotel) ON DELETE CASCADE,
    dateArrivee DATE NOT NULL,
    dateDepart DATE NOT NULL,
    prixTotal NUMERIC(10, 2),
    PRIMARY KEY (idVoyage, idHotel)
);
CREATE TABLE restaurant (
    idRestaurant SERIAL PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    genre VARCHAR(100),
    prixMoyen NUMERIC(10, 2),
    adresse TEXT,
    idVille INT NOT NULL REFERENCES ville(idVille)
);
CREATE TABLE lieu_touristique (
    idLieu SERIAL PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    localisation TEXT,
    prixEntree NUMERIC(10, 2),
    idVille INT NOT NULL REFERENCES ville(idVille)
);
CREATE TABLE historique (
    idLieu INT PRIMARY KEY REFERENCES lieu_touristique(idLieu) ON DELETE CASCADE,
    heuresAccessibilite VARCHAR(100)
);
CREATE TABLE nature (
    idLieu INT PRIMARY KEY REFERENCES lieu_touristique(idLieu) ON DELETE CASCADE,
    genre VARCHAR(100)
);
CREATE TABLE divertissement (
    idLieu INT PRIMARY KEY REFERENCES lieu_touristique(idLieu) ON DELETE CASCADE,
    type VARCHAR(100)
);
CREATE TABLE moyen_transport (
    idTransport SERIAL PRIMARY KEY
);
CREATE TABLE vehicule (
    idTransport INT PRIMARY KEY REFERENCES moyen_transport(idTransport) ON DELETE CASCADE,
    type VARCHAR(50) NOT NULL
);
CREATE TABLE avion (
    idTransport INT PRIMARY KEY REFERENCES moyen_transport(idTransport) ON DELETE CASCADE,
    numeroVol VARCHAR(50) NOT NULL,
    classe VARCHAR(50)
);
CREATE TABLE bateau (
    idTransport INT PRIMARY KEY REFERENCES moyen_transport(idTransport) ON DELETE CASCADE,
    nomBateau VARCHAR(100) NOT NULL,
    classe VARCHAR(50)
);
CREATE TABLE trajet (
    idTrajet SERIAL PRIMARY KEY,
    addresseDepart TEXT NOT NULL,
    addresseArrivee TEXT NOT NULL,
    duree INT, -- par exemple en minutes
    prix NUMERIC(10, 2),
    idTransport INT NOT NULL REFERENCES moyen_transport(idTransport)
);
CREATE TABLE itineraire (
    idItineraire SERIAL PRIMARY KEY,
    description TEXT,
    dateGeneration TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    idVoyage INT NOT NULL REFERENCES voyage(idVoyage) ON DELETE CASCADE
);
CREATE TABLE jour (
    idJour SERIAL PRIMARY KEY,
    numeroJour INT NOT NULL,
    dateJour DATE NOT NULL,
    idItineraire INT NOT NULL REFERENCES itineraire(idItineraire) ON DELETE CASCADE
);
CREATE TABLE activite (
    idActivite SERIAL PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    description TEXT,
    heureDebut TIME NOT NULL,
    heureFin TIME NOT NULL,
    prixEstime NUMERIC(10, 2),
    idJour INT NOT NULL REFERENCES jour(idJour) ON DELETE CASCADE,
    idLieu INT REFERENCES lieu_touristique(idLieu) ON DELETE SET NULL,
    idRestaurant INT REFERENCES restaurant(idRestaurant) ON DELETE SET NULL,
    idTrajet INT REFERENCES trajet(idTrajet) ON DELETE SET NULL
);