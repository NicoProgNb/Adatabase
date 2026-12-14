# Adatabase

## Modèle Logique

client(`id_client`, nom, tel, adherent, presence_atelier, #id_atelier)

collecte(`id_collecte`, type_collecte,horodate_reception, #id_client)

atelier(`id_atelier`, nom, horodate_debut, horodate_fin, nb_place_max)

benevole(`id_benevole`, nom, prenom, tel, mail, horodate_entree, competence[], #id_atelier)

objet(`num_objet`, nom, categorie, etat, poids_gramme, statut, prix_indique_centime, prix_vendu_ventime, horodate_mise_en_rayon, horodate_recyclage, #id_collecte, #id_vente)

reparation(`id_reparation`, horodate_entree_reparation, horodate_sortie_reparation, reparation_check, #num_objet, #id_benevole)

vente(`id_vente`, horodate_vente, mode_paiement)

## Arbre de dépendance

https://excalidraw.com/#json=lfw7fDt4yyJAYqIw5kOWm,1oDknPyZqvBYv8Fy2plXpw

![image de l'arbre de dépendances](./arbre_dependances.png)