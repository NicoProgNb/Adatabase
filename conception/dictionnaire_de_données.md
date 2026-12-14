# Adatabase

## Dictionnaire des données

| nom | type | taille | contraintes | remarques |
| --- | --- | --- | --- | --- |
| ``COLLECTER`` |
| id_collecte               | SERIAL | --- | PRIMARY KEY | --- |
| type_collecte             | ENUM() | 'dépôt direct', 'domicile' | NOT NULL | --- |
| horodate_reception        | DATETIME/TIMESTAMP | --- | NOT NULL | --- |
| ``CLIENT`` |
| id_client                 | SERIAL | --- | PRIMARY KEY | --- |
| nom                       | VARCHAR | 30 | NOT NULL | --- |
| tel                       | VARCHAR | 10 | --- | --- |
| adherent                  | BOOLEAN | --- | NOT NULL, DEFAULT FALSE | --- |
| presence_atelier          | BOOLEAN | --- | NOT NULL, DEFAULT FALSE | --- |
| ``OBJET`` |
| num_objet                 | SERIAL | --- | PRIMARY KEY | --- |
| nom                       | VARCHAR | 50 | NOT NULL | --- |
| categorie                 | ENUM() | 'mobilier', 'électroménager', 'livre', 'vaisselle', 'textile', 'jouet', 'bricolage' | NOT NULL | --- |
| etat                      | ENUM() | 'bon état', 'à réparer', 'hors service' | NOT NULL | --- |
| poids_gramme              | INTEGER | --- | CHECK (poids_objet_gramme > 0) | --- |
| statut                    | ENUM() | 'en réparation', 'en boutique', 'vendu', 'recyclé' | NOT NULL | --- |
| prix_indique_centime      | INTEGER | --- | CHECK (prix_indique_centime >= 0) | --- |
| prix_vendu_centime        | INTEGER | --- | CHECK (prix_vendu_centime >= 0) | --- |
| horodate_mise_en_rayon    | TIMESTAMP | --- | --- | --- |
| horodate_recyclage        | TIMESTAMP | --- | --- | ---|
| ``REPARATION`` |
| id_reparation             | SERIAL | --- | PRIMARY KEY | --- |
| horodate_entree_reparation | TIMESTAMP | --- | NOT NULL | --- |
| horodate_sortie_reparation | TIMESTAMP | --- | --- | --- |
| reparation_check          | BOOLEAN | --- | NULL autorisé | NULL = en cours, true = réparé/mise en rayon, false = échec → recyclage |
| ``VENTE`` |
| id_vente                  | SERIAL | --- | PRIMARY KEY | --- |
| horodate_vente            | TIMESTAMP | --- | NOT NULL | --- |
| mode_paiement             | ENUM() | 'carte bancaire', 'espèces', 'chèque' | NOT NULL | --- |
| ``BENEVOLE`` |
| id_benevole               | SERIAL | --- | PRIMARY KEY | --- |
| nom                       | VARCHAR | 30 | NOT NULL | --- |
| prenom                    | VARCHAR | 30 | NOT NULL | --- |
| tel                       | VARCHAR | 10 | --- | --- |
| mail                      | VARCHAR | 50 | --- | --- |
| horodate_entree           | TIMESTAMP | --- | NOT NULL | --- |
| competence[]              | ENUM([]) | 'couture', 'électricité', 'menuiserie', 'informatique', 'vente' | --- | Array car plusieurs compétences possible |
| ``ATELIER`` |
| id_atelier                | SERIAL | --- | PRIMARY KEY | --- |
| nom                       | VARCHAR | 30 | NOT NULL | --- |
| horodate_debut            | TIMESTAMP | --- | NOT NULL | --- |
| horodate_fin              | TIMESTAMP | --- | NOT NULL, CHECK (fin > debut) | --- |
| nb_place_max              | INTEGER | --- | NOT NULL, CHECK (nb_place_max_atelier > 0) | --- |

## Liste des décisions

- "Collecter" est une entité car il a ses propre info (horodate + type)
- Une seule entité Client associée à collecte et atelier (même source de personne étrangère à l'asso) 
- Benevole séparé du client car actions différentes (même si un bénévole pourrait être client)
- Compétences d'un bénévole mis dans un tableau car possibilité de multiples valeurs
- Dans objet, prix et horodate lié à la mise en vente/recyclage intégré car cela dépend directement de cette entité. 