# SCHEMA RELATIONNEL

| Table | Regle apllique |
| ----- | -------------- |
|Personne(id_personne, nom, prenom, telephone, email, adherent, date_inscription)| R1 |
|Benevole(#id_benevole → Personne, date_arrivee) — id_benevole est PK et FK | R1 + R2 (spécialisation 1-1)|
|Categorie(id_categorie, libelle) | R1 |
|Competence(id_competence, libelle) | R1 |
|Depot(id_depot, #id_personne → Personne, date_depot, type_depot) | R1 + R2 (PERSONNE 1,1 → DEPOT 0,N) |
|Objet(id_objet, #id_depot → Depot, #id_categorie → Categorie, #id_vente → Vente, description, etat_arrivee, statut, poids, date_mise_en_rayon, prix_paye) | R1 + R2 (DEPOT 1,1, CATEGORIE 1,1) + R2 pour VENTE (OBJET côté 0,1 → FK nullable) |
|Vente(id_vente, date_vente, mode_paiement) | R1 |
|Reparation(id_reparation, #id_objet → Objet, #id_benevole → Benevole, date_reparation, duree_heures, resultat) | R1 + R2 ×2 |
|Benevole_Competence(#id_benevole → Benevole, #id_competence → Competence) — PK composée | R3 |
|Atelier(id_atelier, #id_benevole → Benevole, intitule, date_atelier, duree, nb_places) | R1 + R2 (BENEVOLE 1,1 → ATELIER 0,N) |
|Inscription(id_inscription, #id_atelier → Atelier, #id_personne → Personne, date_inscription, present) | R1 + R2 ×2 |