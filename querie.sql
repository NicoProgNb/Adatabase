-- Combien d'objets avons-nous reçus le mois dernier, et quel poids total ?
SELECT  COUNT(objet.id) AS "qte_objet", 
        ROUND(SUM(poids_gramme) / 1000.0, 2) AS "poids_kg"
    FROM objet
        JOIN collecte
            ON collecte.id = objet.id_collecte
WHERE horodate >= CURRENT_TIMESTAMP - INTERVAL '1 month';

-- Quels objets sont actuellement en rayon, et depuis combien de temps ?
SELECT  objet.nom, 
        horodate_mise_en_rayon, 
        AGE(CURRENT_DATE, horodate_mise_en_rayon::date) AS duree_en_vente
    FROM objet
WHERE statut = 'en boutique'
ORDER BY horodate_mise_en_rayon;

-- Quelle catégorie se vend le mieux ? Laquelle rapporte le plus ?
SELECT categorie, COUNT(*) AS "qte_vendu"
    FROM objet
WHERE statut = 'vendu'
GROUP BY categorie
ORDER BY qte_vendu DESC;

-- Combien d'heures de bénévolat ont été consacrées à la réparation cette année ?
SELECT SUM(horodate_sortie - horodate_entree) AS duree_totale_reparation
    FROM reparation
WHERE horodate_entree 
    BETWEEN '2026-01-01' AND '2027-01-01';

-- Quel est le taux de réussite des réparations, par bénévole et globalement ?
SELECT  ROUND(AVG(reparation_check::int),2) * 100 AS reussite_global_pourcent, 
        benevole.prenom, 
        benevole.nom, 
        ROUND(AVG(reparation.reparation_check::int), 2) * 100 AS reussite_benevole_pourcent
    FROM reparation
        JOIN benevole 
            ON benevole.id = reparation.id_benevole
GROUP BY benevole.id;

-- Quelles personnes nous ont fait plus de trois dépôts ?
SELECT client.nom, COUNT(collecte.id) AS "qte_depot"
    FROM client
        JOIN collecte ON collecte.id_client = client.id
GROUP BY client.nom
HAVING COUNT(collecte.id) >= 3;

-- Quel poids total avons-nous détourné de la déchetterie ?
SELECT ROUND(SUM(poids_gramme) / 1000.0, 2) AS dechet_kg
    FROM objet
WHERE statut = 'recyclé';

-- Quel est le taux de présence réelle sur nos ateliers ?
SELECT ROUND(AVG(presence_atelier::int) * 100, 1) AS taux_presence
    FROM reserver
        JOIN atelier 
            ON atelier.id = reserver.id_atelier
WHERE atelier.horodate_fin <= CURRENT_TIMESTAMP;

-- Quels bénévoles ont la compétence « électricité » ?
SELECT benevole.nom, libele
    FROM benevole
        JOIN competence ON competence.id_benevole = benevole.id
WHERE libele = 'Électricité';


-- Quels objets sont en rayon depuis plus de six mois et devraient être sortis ?
SELECT objet.nom, objet.categorie, horodate_mise_en_rayon
    FROM objet
WHERE statut = 'en boutique'
      AND horodate_mise_en_rayon < CURRENT_TIMESTAMP - INTERVAL '6 months';
