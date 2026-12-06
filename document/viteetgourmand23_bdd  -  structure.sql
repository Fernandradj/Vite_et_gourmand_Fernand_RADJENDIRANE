CREATE DATABASE viteetgourmand23_bdd;

USE viteetgourmand23_bdd;


-- Création des tables et des champs

CREATE TABLE allergene (
  Allergene_Id int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  Nom varchar(50) DEFAULT NULL
);


CREATE TABLE avis (
  Avis_Id int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  Commentaire varchar(255) DEFAULT NULL,
  Note int(11) NOT NULL,
  Statut enum('Rejeté','En attente de validation','Validé') NOT NULL,
  Soumis_par int(11) NOT NULL,
  Valide_refuse_par int(11) DEFAULT NULL,
  Commande int(11) NOT NULL
);


CREATE TABLE commande (
  Numero_commande int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  Nombre_personne int(11) NOT NULL,
  Date_commande date NOT NULL,
  Date_Heure_livraison datetime NOT NULL,
  Prix_commande decimal(10,2) NOT NULL,
  Prix_livraison double(10,2) NOT NULL,
  Statut enum('Commandé','Validé','En cours de préparation','Expédié','Annulé','Terminé','En attente de retour matériel') NOT NULL,
  Pret_materiel tinyint(1) DEFAULT 0,
  Restitution_materiel tinyint(1) DEFAULT 0,
  Utilisateur_Id int(11) NOT NULL,
  Menu_Id int(11) NOT NULL,
  Entree_Id int(11) NOT NULL,
  Plat_Id int(11) NOT NULL,
  Dessert_Id int(11) NOT NULL,
  Adresse_livraison text NOT NULL,
  Reduction decimal(10,2) NOT NULL,
  Prix_totale decimal(10,2) NOT NULL,
  Prix_distance_livraison decimal(10,2) NOT NULL
);


CREATE TABLE composition (
  Menu_Id int(11) DEFAULT NULL,
  Produit_Id int(11) DEFAULT NULL
);


CREATE TABLE horaire (
  Horaire_Id int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  Jour varchar(10) DEFAULT NULL,
  Heure_ouverture time DEFAULT NULL,
  Heure_fermeture time DEFAULT NULL
);


CREATE TABLE menu (
  Menu_Id int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  Nom varchar(50) DEFAULT NULL,
  Nombre_personne_minimum int(11) DEFAULT NULL,
  Prix_par_personne double DEFAULT NULL,
  Regime enum('Classique','Vegan','Végétarien','') DEFAULT NULL,
  Theme enum('Noël','Pâques','Classique','Evénement') DEFAULT NULL,
  Description varchar(255) DEFAULT NULL,
  Quantite_restante int(11) DEFAULT NULL,
  Conditions varchar(255) DEFAULT NULL
);


CREATE TABLE nouveau_mot_de_passe (
  Id int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  Token text DEFAULT NULL,
  Date_Expiration date NOT NULL,
  Utilisateur_Id int(11) NOT NULL
);


CREATE TABLE produit (
  Produit_Id int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  Nom varchar(50) NOT NULL,
  Type enum('Entrée','Plat','Dessert') NOT NULL,
  Photo varchar(255) DEFAULT NULL
);


CREATE TABLE produit_allergene (
  Produit_Id int(11) DEFAULT NULL,
  Allergene_Id int(11) DEFAULT NULL
);


CREATE TABLE suivi (
  Suivi_Id int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  Date datetime NOT NULL,
  Statut enum('Commandé','Validé','En cours de préparation','Expédié','Terminé','En attente de retour matériel','Annulé') NOT NULL,
  Numero_commande int(11) NOT NULL
);


CREATE TABLE utilisateur (
  Utilisateur_Id int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  Pseudo varchar(50) NOT NULL,
  Nom varchar(50) NOT NULL,
  Prenom varchar(50) NOT NULL,
  Email varchar(50) NOT NULL,
  Telephone varchar(50) NOT NULL,
  Password varchar(250) NOT NULL,
  Photo mediumblob DEFAULT NULL,
  Adresse varchar(50) NOT NULL,
  Ville varchar(50) NOT NULL,
  Code_postale varchar(7) NOT NULL,
  Date_naissance date DEFAULT NULL,
  Statut enum('Actif','Inactif','Suspendu') NOT NULL,
  Role enum('Client','Employé','Administrateur') NOT NULL
);



-- Création des clés étrangères

ALTER TABLE avis
  ADD CONSTRAINT FK_Commande_Avis FOREIGN KEY (Commande) REFERENCES commande (Numero_commande),
  ADD CONSTRAINT FK_Utilisateur_Avis_Soumis FOREIGN KEY (Soumis_par) REFERENCES utilisateur (Utilisateur_Id),
  ADD CONSTRAINT FK_Utilisateur_Avis_Valide_Refuse FOREIGN KEY (Valide_refuse_par) REFERENCES utilisateur (Utilisateur_Id);

ALTER TABLE commande
  ADD CONSTRAINT FK_Command_Menu FOREIGN KEY (Menu_Id) REFERENCES menu (Menu_Id),
  ADD CONSTRAINT FK_Dessert_Id FOREIGN KEY (Dessert_Id) REFERENCES produit (Produit_Id),
  ADD CONSTRAINT FK_Entree_Id FOREIGN KEY (Entree_Id) REFERENCES produit (Produit_Id),
  ADD CONSTRAINT FK_Plat_Id FOREIGN KEY (Plat_Id) REFERENCES produit (Produit_Id),
  ADD CONSTRAINT FK_Utilisateur_Command FOREIGN KEY (Utilisateur_Id) REFERENCES utilisateur (Utilisateur_Id);

ALTER TABLE composition
  ADD CONSTRAINT FK_Menu_composition FOREIGN KEY (Menu_Id) REFERENCES menu (Menu_Id),
  ADD CONSTRAINT FK_Produit_composition FOREIGN KEY (Produit_Id) REFERENCES produit (Produit_Id);

ALTER TABLE nouveau_mot_de_passe
  ADD CONSTRAINT FK_Utilisateur_mot_passe FOREIGN KEY (Utilisateur_Id) REFERENCES utilisateur (Utilisateur_Id);

ALTER TABLE produit_allergene
  ADD CONSTRAINT FK_PA_allergene FOREIGN KEY (Allergene_Id) REFERENCES allergene (Allergene_Id),
  ADD CONSTRAINT FK_PA_produit FOREIGN KEY (Produit_Id) REFERENCES produit (Produit_Id);

ALTER TABLE suivi
  ADD CONSTRAINT FK_Suivi_Commande FOREIGN KEY (Numero_commande) REFERENCES commande (Numero_commande);
COMMIT;
