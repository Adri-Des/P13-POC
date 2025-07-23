CREATE TABLE `utilisateurs` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `nom` VARCHAR(100) NOT NULL,
    `prenom` VARCHAR(100) NOT NULL,
    `email` VARCHAR(255) UNIQUE NOT NULL,
    `mot_de_passe` VARCHAR(255) NOT NULL,
    `date_naissance` DATE,
    `adresse` TEXT
);

CREATE TABLE `agences` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `nom` VARCHAR(100) NOT NULL,
    `ville` VARCHAR(100) NOT NULL,
    `pays` VARCHAR(100) NOT NULL
);

CREATE TABLE `categories_vehicule` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `code_acriss` VARCHAR(4) NOT NULL, 
    `nom` VARCHAR(50) NOT NULL
);

CREATE TABLE `reservations` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `date_depart` TIMESTAMP NOT NULL,
    `date_arrivee` TIMESTAMP NOT NULL,
    `statut` VARCHAR(50) NOT NULL,
    `tarif` NUMERIC(10, 2) NOT NULL,
    `id_utilisateur` INT ,
    `id_agence_depart`INT,
    `id_agence_arrivee` INT,
    `id_categorie_vehicule` INT
);

CREATE TABLE `paiements` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `id_reservation` INT,
    `tarif` NUMERIC(10, 2) NOT NULL,
    `statut` VARCHAR(50) NOT NULL,
    -- id_stripe VARCHAR(255),
    `date_paiement` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE `messages_chat` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `id_utilisateur` INT,
    `message` TEXT NOT NULL,
    `date_creation` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE `tickets_support` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `id_utilisateur` INT,
    `sujet` VARCHAR(255) NOT NULL,
    `message` TEXT NOT NULL,
    `statut` VARCHAR(50) DEFAULT 'open',
    `date_creation` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `date_modification` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

ALTER TABLE `reservations` ADD FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE;
ALTER TABLE `reservations` ADD FOREIGN KEY (`id_agence_depart`) REFERENCES `agences` (`id`) ;
ALTER TABLE `reservations` ADD FOREIGN KEY (`id_agence_arrivee`) REFERENCES `agences` (`id`) ;
ALTER TABLE `reservations` ADD FOREIGN KEY (`id_categorie_vehicule`) REFERENCES `categories_vehicule` (`id`) ;
ALTER TABLE `paiements` ADD FOREIGN KEY (`id_reservation`) REFERENCES `reservations` (`id`) ON DELETE CASCADE;
ALTER TABLE `messages_chat` ADD FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE;
ALTER TABLE `tickets_support` ADD FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE;


