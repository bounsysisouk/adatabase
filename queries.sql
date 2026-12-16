-- Q1. Combien d'objets reçus le mois dernier, et poids total ?
SELECT COUNT(*) AS nb_objets,
       COALESCE(SUM(objet.poids), 0) AS poids_total_kg
FROM objet 
JOIN depot ON depot.id_depot = objet.id_depot
WHERE depot.date_depot >= date_trunc('month', CURRENT_DATE - INTERVAL '1 month')
  AND depot.date_depot < date_trunc('month', CURRENT_DATE);

-- Q2. Objets en rayon, et depuis combien de temps ?
SELECT id_objet, description, date_mise_en_rayon,
       AGE(CURRENT_DATE, date_mise_en_rayon) AS depuis
FROM objet
WHERE statut = 'en_rayon'
ORDER BY date_mise_en_rayon;

-- Q3. Catégorie qui se vend le mieux et qui rapporte le plus
-- (3a : en volume)
SELECT categorie.libelle, COUNT(*) AS nb_vendus
FROM objet 
JOIN categorie ON categorie.id_categorie = objet.id_categorie
WHERE objet.statut = 'vendu'
GROUP BY categorie.id_categorie, categorie.libelle
ORDER BY nb_vendus DESC
LIMIT 1;

-- (3b : en chiffre d'affaires)
SELECT categorie.libelle, SUM(objet.prix_paye) AS ca
FROM objet 
JOIN categorie  ON categorie.id_categorie = objet.id_categorie
WHERE objet.statut = 'vendu'
GROUP BY categorie.id_categorie, categorie.libelle
ORDER BY ca DESC
LIMIT 1;

-- Q4. Heures de bénévolat consacrées à la réparation cette année
SELECT COALESCE(SUM(duree_heures), 0) AS heures_totales
FROM reparation
WHERE EXTRACT(YEAR FROM date_reparation) = EXTRACT(YEAR FROM CURRENT_DATE);

-- Q5. Taux de réussite des réparations, par bénévole et globalement
-- Par bénévole
SELECT reparation.id_benevole, personne.nom, personne.prenom,
       COUNT(*) AS total,
       COUNT(*) FILTER (WHERE reparation.resultat = 'reussie') AS reussies,
       ROUND(100.0 * COUNT(*) FILTER (WHERE reparation.resultat = 'reussie')
                   / COUNT(*), 1) AS taux_pct
FROM reparation 
JOIN benevole  ON benevole.id_benevole = reparation.id_benevole
JOIN personne  ON personne.id_personne = benevole.id_benevole
GROUP BY reparation.id_benevole, personne.nom, personne.prenom
ORDER BY taux_pct DESC;

-- Taux global
SELECT ROUND(100.0 * COUNT(*) FILTER (WHERE resultat = 'reussie') / COUNT(*), 1)
       AS taux_global_pct
FROM reparation;

-- Q6. Personnes ayant fait plus de 3 dépôts
SELECT personne.id_personne, personne.nom, personne.prenom, COUNT(depot.id_depot) AS nb_depots
FROM personne 
JOIN depot ON depot.id_personne = personne.id_personne
GROUP BY personne.id_personne, personne.nom, personne.prenom
HAVING COUNT(depot.id_depot) > 3
ORDER BY nb_depots DESC;

-- Q7. Poids total détourné de la déchetterie (tout ce qui n'est pas recyclé)
SELECT COALESCE(SUM(poids), 0) AS poids_detourne_kg
FROM objet
WHERE statut <> 'recycle';

-- Q8. Taux de présence réelle sur les ateliers
-- Par atelier
SELECT atelier.id_atelier, atelier.intitule,
       COUNT(inscription.id_inscription) AS inscrits,
       COUNT(*) FILTER (WHERE inscription.present) AS presents,
       ROUND(100.0 * COUNT(*) FILTER (WHERE inscription.present) / COUNT(*), 1) AS taux_pct
FROM atelier 
JOIN inscription  ON inscription.id_atelier = atelier.id_atelier
GROUP BY atelier.id_atelier, atelier.intitule
ORDER BY atelier.date_atelier;

-- Taux global
SELECT ROUND(100.0 * COUNT(*) FILTER (WHERE present) / COUNT(*), 1) AS taux_global_pct
FROM inscription
WHERE id_atelier IN (SELECT id_atelier FROM atelier WHERE date_atelier < CURRENT_DATE);

-- Q9. Bénévoles ayant la compétence « Électricité »
SELECT personne.nom, personne.prenom
FROM personne 
JOIN benevole ON benevole.id_benevole   = personne.id_personne
JOIN benevole_competence bc ON bc.id_benevole  = benevole.id_benevole
JOIN competence ON competence.id_competence = bc.id_competence
WHERE competence.libelle = 'Électricité'
ORDER BY personne.nom, personne.prenom;

-- Q10. Objets en rayon depuis plus de 6 mois et à sortir
SELECT id_objet, description, date_mise_en_rayon,
       AGE(CURRENT_DATE, date_mise_en_rayon) AS depuis
FROM objet
WHERE statut = 'en_rayon'
  AND date_mise_en_rayon < CURRENT_DATE - INTERVAL '6 months'
ORDER BY date_mise_en_rayon;