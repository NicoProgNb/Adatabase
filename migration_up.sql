-- ====================
-- Creation des types : 
-- ====================
CREATE TYPE paiement AS ENUM ('carte bancaire', 'espèce', 'chèque');
CREATE TYPE type_collecte AS ENUM ('dépôt direct', 'domicile');
<<<<<<< HEAD
CREATE TYPE competence_array AS ENUM ('couture', 'électricité', 'menuiserie', 'informatique', 'vente');
=======
>>>>>>> main
CREATE TYPE categorie AS ENUM ('mobilier', 'électroménager', 'livre', 'vaisselle', 'textile', 'jouet', 'bricolage');
CREATE TYPE etat AS ENUM ('bon état', 'à réparer', 'hors service');
CREATE TYPE statut AS ENUM ('en réparation', 'en boutique', 'vendu','recyclé');

-- =====================
-- Creation des tables : 
-- =====================
CREATE TABLE atelier (
    id_atelier          SERIAL PRIMARY KEY,
    nom                 VARCHAR(50) NOT NULL,
    horodate_debut      TIMESTAMP NOT NULL,
    horodate_fin        TIMESTAMP NOT NULL CHECK (horodate_fin > horodate_debut),
    nb_place_max        INTEGER NOT NULL CHECK (nb_place_max > 0)
);

CREATE TABLE vente (
    id_vente            SERIAL PRIMARY KEY,
    horodate_vente      TIMESTAMP NOT NULL,
    mode_paiement       paiement NOT NULL
);

CREATE TABLE client (
    id_client           SERIAL PRIMARY KEY,
    nom                 VARCHAR(50) NOT NULL,
    tel                 VARCHAR(10),
    adherent            BOOLEAN NOT NULL DEFAULT FALSE,
);

CREATE TABLE collecte (
    id_collecte         SERIAL PRIMARY KEY,
    type_collecte       type_collecte NOT NUll,
    horodate_collecte   TIMESTAMP NOT NULL,
    id_client           INT REFERENCES client(id_client)
);

CREATE TABLE benevole (
    id_benevole         SERIAL PRIMARY KEY,
    nom                 VARCHAR(50) NOT NULL,
    prenom              VARCHAR(50) NOT NULL,
    tel                 VARCHAR(10),
    mail                VARCHAR(80),
    horodate_entree     TIMESTAMP NOT NULL
);

CREATE TABLE competence (
    libele_competence   VARCHAR(80) NOT NULL,
    id_benevole         REFERENCES benevole(id_benevole)
);

CREATE TABLE animer (
    id_benevole         INT NOT NULL REFERENCES benevole(id_benevole) ON DELETE CASCADE,
    id_atelier          INT NOT NULL REFERENCES atelier(id_atelier) ON DELETE CASCADE,
    PRIMARY KEY (id_benevole, id_atelier)
);

CREATE TABLE objet (
    num_objet           SERIAL PRIMARY KEY,
    nom                 VARCHAR(50) NOT NULL,
    categorie           categorie NOT NULL,
    etat                etat NOT NULL, 
    poids_gramme        INTEGER CHECK (poids_gramme > 0),
    statut              statut NOT NULL,
    prix_indique_centime INTEGER CHECK (prix_indique_centime >= 0),
    prix_vendu_centime  INTEGER CHECK (prix_vendu_centime >= 0),
    horodate_mise_en_rayon TIMESTAMP,
    horodate_recyclage  TIMESTAMP,
    id_collecte         INT NOT NULL REFERENCES collecte(id_collecte),
    id_vente            INT REFERENCES vente(id_vente)
);

CREATE TABLE reparation (
    id_reparation       SERIAL PRIMARY KEY,
    horodate_entree_reparation TIMESTAMP,
    horodate_sortie_reparation TIMESTAMP CHECK (horodate_sortie_reparation >= horodate_entree_reparation),
    reparation_check    BOOLEAN,
    num_objet           INT NOT NULL REFERENCES objet(num_objet),
    id_benevole         INT NOT NULL REFERENCES benevole(id_benevole)
);

CREATE TABLE reserver (
    id_client           INT NOT NULL REFERENCES client(id_client),
    id_atelier          INT NOT NULL REFERENCES atelier(id_atelier),
    presence_atelier    BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (id_client, id_atelier)
);