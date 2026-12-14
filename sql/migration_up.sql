-- ====================
-- Creation des types : 
-- ====================
CREATE TYPE todo AS ENUM ('todo', );

-- =====================
-- Creation des tables : 
-- =====================
CREATE TABLE atelier (
    id_atelier          SERIAL PRIMARY KEY,
    nom                 VARCHAR(50) NOT NULL,
    horodate_debut      TIMESTAMP NOT NULL,
    horodate_fin        TIMESTAMP NOT NULL,
    nb_place_max        INTEGER NOT NULL CHECK (nb_place_max > 0)
);

CREATE TABLE vente (

);

CREATE TABLE client (

);

CREATE TABLE collecte (

);

CREATE TABLE benevole (

);

CREATE TABLE objet (

);

CREATE TABLE reparation (

);

CREATE TABLE reserver (

);