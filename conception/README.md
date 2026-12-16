# README ADATABASE
 
## Description du projet
Suite à un échange avec la coordinatrice de l'association, Malika, nous avons établi une base de donnée qui servira à gérer :
- Clients
- Bénévoles
- Objets collectés
- Objets en réparation
- Objets en vente/vendu
- Ateliers

La logique de l'étude s'est basé sur le système Merise :

- Modèle conceptuel (entité/association)
- Modèle logique (relations)
- Modèle physique (type, index)

## Accès/connexion
Utiliser le logiciel Docker(A), l'invite de commande(B) et VsCode(C).

- A : Installation uniquement
- B : 
```bash
docker compose up -d       # démarrer
docker compose ps          # voir ce qui tourne
docker compose logs -f     # voir ce qu'il se passe (Ctrl+C pour sortir)
docker compose stop        # arrêter sans rien perdre
docker compose down        # arrêter et supprimer le conteneur (les données restent)
docker compose down -v     # ⚠️ tout supprimer, données comprises
```
- C : Accès à seed.sql pour la modification des données (ajout de bénévole, client, objet, etc...)