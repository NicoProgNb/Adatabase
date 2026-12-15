# Adatabase

## Modèle Logique

atelier(`id_atelier`, nom, horodate_debut, horodate_fin, nb_place_max) <!-- R1 -->

vente(`id_vente`, horodate_vente, mode_paiement) <!-- R1 -->

client(`id_client`, nom, tel, adherent, #id_atelier) <!-- R2 -->

collecte(`id_collecte`, type_collecte,horodate_reception, #id_client) <!-- R2 -->

benevole(`id_benevole`, nom, prenom, tel, mail, horodate_entree, #id_atelier) <!-- R2 -->

competence(`libele_competence`, `#id_benevole`) <!-- R3 -->

objet(`num_objet`, nom, categorie, etat, poids_gramme, statut, prix_indique_centime, prix_vendu_ventime, horodate_mise_en_rayon, horodate_recyclage, #id_collecte, #id_vente) <!-- R2 -->

reparation(`id_reparation`, horodate_entree_reparation, horodate_sortie_reparation, reparation_check, #num_objet, #id_benevole) <!-- R2 -->

reserver(`id_client`, `id_atelier`, presence_atelier) <!-- R3 -->

## Arbre de dépendance

https://excalidraw.com/#json=UaP8S_0ZhkPpPY-8nqluF,T8r_7AcoyuChOJ-aWmhVrA

![image de l'arbre de dépendances](./arbre_dependances.png)