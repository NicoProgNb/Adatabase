-- Atelier
INSERT INTO atelier (nom, horodate_debut, horodate_fin, nb_place_max) VALUES
('Réparer son petit électroménager', '2026-09-12 10:00', '2026-09-12 12:00', 8),
('Couture pour débutants',           '2026-10-03 14:00', '2026-10-03 17:00', 6),
('Relooker un meuble',               '2026-10-24 09:30', '2026-10-24 12:30', 5),
('Initiation au bricolage',          '2026-11-14 14:00', '2026-11-14 16:00', 10),
('Réparer ses jouets',               '2026-12-05 10:00', '2026-12-05 12:00', 8),
('Upcycling textile',                '2027-01-16 14:00', '2027-01-16 17:00', 6);

-- Vente
INSERT INTO vente (horodate_vente, mode_paiement) VALUES
('2026-09-19 11:15', 'carte bancaire'),
('2026-10-03 16:40', 'espèce'),
('2026-10-17 10:05', 'chèque'),
('2026-11-07 15:30', 'carte bancaire'),
('2026-11-21 12:10', 'espèce'),
('2026-12-05 17:00', 'carte bancaire'),
('2026-12-12 14:20', 'espèce');

-- Client
INSERT INTO client (nom, tel, adherent) VALUES
('Martin',   '0612345601', TRUE),
('Bernard',  '0612345602', FALSE),
('Dubois',   '0612345603', TRUE),
('Thomas',   NULL,         FALSE),
('Robert',   '0612345605', TRUE),
('Richard',  '0612345606', FALSE),
('Petit',    '0612345607', TRUE),
('Durand',   NULL,         FALSE),
('Leroy',    '0612345609', FALSE),
('Moreau',   '0612345610', TRUE);

-- Collecte
INSERT INTO collecte (type_collecte, horodate_collecte, id_client) VALUES
('dépôt direct', '2026-09-02 10:00', 1),
('domicile',     '2026-09-08 14:30', 2),
('dépôt direct', '2026-09-22 11:00', NULL),
('domicile',     '2026-10-06 09:00', 3),
('dépôt direct', '2026-10-15 16:00', 4),
('domicile',     '2026-10-29 10:30', 5),
('dépôt direct', '2026-11-04 15:00', 6),
('domicile',     '2026-11-18 13:45', 7),
('dépôt direct', '2026-11-28 10:20', NULL),
('dépôt direct', '2026-12-09 17:10', 9);

-- Bénévole
INSERT INTO benevole (nom, prenom, tel, mail, horodate_entree) VALUES
('Garcia',   'Lucie',  '0698765401', 'lucie.garcia@example.org',  '2024-03-01 09:00'),
('Roux',     'Karim',  '0698765402', 'karim.roux@example.org',    '2024-06-15 09:00'),
('Fournier', 'Élodie', '0698765403', 'elodie.fournier@example.org', '2025-01-10 09:00'),
('Girard',   'Paul',   NULL,         'paul.girard@example.org',   '2025-05-20 09:00'),
('Lambert',  'Sofia',  '0698765405', NULL,                        '2025-11-03 09:00'),
('Mercier',  'Hugo',   '0698765406', 'hugo.mercier@example.org',  '2026-02-14 09:00');

-- Compétence
INSERT INTO competence (libele_competence, id_benevole) VALUES
('Électricité',   1),
('Électronique',  1),
('Menuiserie',    2),
('Peinture',      2),
('Couture',       3),
('Bricolage',     4),
('Menuiserie',    4),
('Réparation de jouets', 5),
('Couture',       5),
('Électricité',   6);

-- Atelier
INSERT INTO animer (id_benevole, id_atelier) VALUES
(1, 1), (6, 1),
(3, 2),
(2, 3), (4, 3),
(4, 4),
(5, 5), (1, 5),
(3, 6), (5, 6);

-- Objet
INSERT INTO objet (nom, categorie, etat, poids_gramme, statut,
                   prix_indique_centime, prix_vendu_centime,
                   horodate_mise_en_rayon, horodate_recyclage,
                   id_collecte, id_vente) VALUES
-- collecte 1
('Chaise en bois',     'mobilier',       'bon état',     4500, 'vendu',         1500, 1500, '2026-09-04 10:00', NULL, 1, 1),
('Roman policier',     'livre',          'bon état',      300, 'vendu',          200,  200, '2026-09-03 10:00', NULL, 1, 1),
('Grille-pain',        'électroménager', 'bon état',     1200, 'vendu',          800,  700, '2026-09-25 14:00', NULL, 1, 2),
-- collecte 2
('Table basse',        'mobilier',       'bon état',    12000, 'vendu',         3500, 3000, '2026-09-10 11:00', NULL, 2, 2),
('Lave-linge',         'électroménager', 'hors service', 65000, 'recyclé',      NULL, NULL, NULL, '2026-09-11 09:00', 2, NULL),
-- collecte 3
('Service à thé',      'vaisselle',      'bon état',     2000, 'vendu',         1200, 1200, '2026-09-24 10:00', NULL, 3, 3),
('Puzzle 1000 pièces', 'jouet',          'bon état',      600, 'en boutique',    300, NULL, '2026-09-24 10:30', NULL, 3, NULL),
-- collecte 4
('Perceuse',           'bricolage',      'bon état',     1800, 'vendu',         2500, 2500, '2026-10-20 15:00', NULL, 4, 4),
('Manteau d''hiver',   'textile',        'bon état',      900, 'vendu',         1000,  900, '2026-10-08 10:00', NULL, 4, 4),
('Commode',            'mobilier',       'bon état',    28000, 'en boutique',   6000, NULL, '2026-10-30 11:00', NULL, 4, NULL),
-- collecte 5
('Aspirateur',         'électroménager', 'bon état',     5500, 'vendu',         3000, 2800, '2026-11-02 14:00', NULL, 5, 5),
('Lampe cassée',       'bricolage',      'hors service',  700, 'recyclé',       NULL, NULL, NULL, '2026-10-16 09:00', 5, NULL),
-- collecte 6
('Train en bois',      'jouet',          'bon état',      800, 'vendu',         1000, 1000, '2026-11-12 10:00', NULL, 6, 5),
('Assiettes (lot de 6)', 'vaisselle',    'bon état',     2400, 'en boutique',    600, NULL, '2026-10-31 10:00', NULL, 6, NULL),
('Robe d''été',        'textile',        'bon état',      250, 'en boutique',    500, NULL, '2026-10-31 10:15', NULL, 6, NULL),
-- collecte 7
('Étagère',            'mobilier',       'bon état',     9000, 'vendu',         2000, 2000, '2026-11-06 16:00', NULL, 7, 6),
('Bande dessinée',     'livre',          'bon état',      450, 'vendu',          400,  400, '2026-11-05 10:00', NULL, 7, 6),
-- collecte 8
('Micro-ondes',        'électroménager', 'bon état',    11000, 'vendu',         3500, 3500, '2026-12-02 11:00', NULL, 8, 7),
('Fauteuil',           'mobilier',       'à réparer',   15000, 'en réparation', NULL, NULL, NULL, NULL, 8, NULL),
-- collecte 9
('Poupée',             'jouet',          'à réparer',     350, 'en réparation', NULL, NULL, NULL, NULL, 9, NULL),
('Dictionnaire',       'livre',          'bon état',     1500, 'en boutique',    500, NULL, '2026-11-29 10:00', NULL, 9, NULL),
('Radio ancienne',     'électroménager', 'hors service', 2200, 'recyclé',       NULL, NULL, NULL, '2026-12-10 09:00', 9, NULL),
-- collecte 10
('Cafetière',          'électroménager', 'à réparer',    1600, 'en réparation', NULL, NULL, NULL, NULL, 10, NULL),
('Pull en laine',      'textile',        'bon état',      500, 'en boutique',    700, NULL, '2026-12-11 10:00', NULL, 10, NULL);

-- Réparation (reparation_check : TRUE = réussie, FALSE = échec, NULL = en cours)
INSERT INTO reparation (horodate_entree_reparation, horodate_sortie_reparation,
                        reparation_check, num_objet, id_benevole) VALUES
('2026-09-03 09:00', '2026-09-25 12:00', TRUE,   3, 1),  -- grille-pain
('2026-10-16 10:00', '2026-11-02 12:00', TRUE,  11, 6),  -- aspirateur
('2026-11-05 14:00', '2026-11-12 09:00', TRUE,  13, 5),  -- train en bois
('2026-11-19 10:00', NULL,               NULL,  19, 2),  -- fauteuil
('2026-11-30 10:00', NULL,               NULL,  20, 5),  -- poupée
('2026-11-30 11:00', '2026-12-09 16:00', FALSE, 22, 1),  -- radio (échec puis recyclage)
('2026-12-10 09:30', NULL,               NULL,  23, 6);  -- cafetière

-- Réservation
INSERT INTO reserver (id_client, id_atelier, presence_atelier) VALUES
(1, 1, TRUE), (2, 1, TRUE), (5, 1, FALSE),
(3, 2, TRUE), (7, 2, TRUE),
(1, 3, TRUE), (10, 3, TRUE), (6, 3, FALSE),
(4, 4, TRUE), (8, 4, FALSE), (9, 4, TRUE),
(5, 5, TRUE), (7, 5, TRUE), (10, 5, TRUE),
(1, 6, FALSE), (3, 6, FALSE);