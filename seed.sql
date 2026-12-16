-- =====================================================
-- Catégories
-- =====================================================
INSERT INTO categorie (libelle) VALUES
('Mobilier'),('Électroménager'),('Livres'),('Vaisselle'),
('Textile'),('Jouets'),('Bricolage'),('Informatique');

-- Compétences
INSERT INTO competence (libelle) VALUES
('Couture'),('Électricité'),('Menuiserie'),('Informatique'),('Vente'),('Bricolage');

-- =====================================================
-- Personnes : P1-P12 bénévoles, P13-P18 non-bénévoles
-- =====================================================
INSERT INTO personne (nom, prenom, telephone, email, adherent, date_inscription) VALUES
('Martin','Sophie','0601010101','sophie.martin@ex.fr',TRUE, '2022-01-15'),
('Bernard','Luc','0602020202','luc.bernard@ex.fr',TRUE, '2022-02-10'),
('Dubois','Amélie','0603030303','amelie.dubois@ex.fr',TRUE, '2022-03-05'),
('Thomas','Karim','0604040404','karim.thomas@ex.fr',TRUE, '2022-04-12'),
('Robert','Chloé','0605050505','chloe.robert@ex.fr',FALSE,'2022-05-20'),
('Petit','Julien','0606060606','julien.petit@ex.fr',TRUE, '2022-06-15'),
('Durand','Inès','0607070707','ines.durand@ex.fr',TRUE, '2022-07-03'),
('Leroy','Marc','0608080808','marc.leroy@ex.fr',FALSE,'2022-08-25'),
('Moreau','Léa','0609090909','lea.moreau@ex.fr',TRUE, '2022-09-30'),
('Simon','Antoine','0610101010','antoine.simon@ex.fr',TRUE,'2022-10-10'),
('Laurent','Manon','0611111111','manon.laurent@ex.fr',TRUE,'2022-11-22'),
('Michel','Yann','0612121212','yann.michel@ex.fr',FALSE,'2022-12-05'),
('Garcia','Sarah','0613131313','sarah.garcia@ex.fr',TRUE,'2023-01-20'),
('David','Paul','0614141414','paul.david@ex.fr',FALSE,'2023-03-15'),
('Roux','Emma','0615151515','emma.roux@ex.fr',TRUE,'2023-04-08'),
('Fournier','Hugo','0616161616','hugo.fournier@ex.fr',FALSE,'2023-05-30'),
('Girard','Julie','0617171717','julie.girard@ex.fr',TRUE,'2023-07-12'),
('Bonnet','Nicolas','0618181818','nicolas.bonnet@ex.fr',FALSE,'2023-08-03');

-- =====================================================
-- Ventes (10)
-- =====================================================
INSERT INTO vente (date_vente, mode_paiement) VALUES
(CURRENT_DATE - INTERVAL '9 months', 'carte'),
(CURRENT_DATE - INTERVAL '8 months', 'especes'),
(CURRENT_DATE - INTERVAL '7 months', 'cheque'),
(CURRENT_DATE - INTERVAL '6 months', 'carte'),
(CURRENT_DATE - INTERVAL '5 months', 'especes'),
(CURRENT_DATE - INTERVAL '4 months', 'carte'),
(CURRENT_DATE - INTERVAL '3 months', 'especes'),
(CURRENT_DATE - INTERVAL '2 months', 'carte'),
(CURRENT_DATE - INTERVAL '1 month',  'cheque'),
(CURRENT_DATE - INTERVAL '10 days',  'carte');

-- =====================================================
-- Bénévoles + compétences
-- =====================================================
INSERT INTO benevole (id_benevole, date_arrivee) VALUES
(1,'2022-01-20'),(2,'2022-02-15'),(3,'2022-03-10'),(4,'2022-04-20'),
(5,'2022-05-25'),(6,'2022-06-20'),(7,'2022-07-10'),(8,'2022-08-30'),
(9,'2022-10-01'),(10,'2022-10-15'),(11,'2022-11-25'),(12,'2022-12-10');

INSERT INTO benevole_competence (id_benevole, id_competence) VALUES
(1,1),(1,5),(2,2),(2,6),(3,3),(3,6),(4,2),(4,4),
(5,1),(6,3),(7,5),(8,4),(9,1),(10,2),(10,3),(11,4),(11,5),(12,6);

-- =====================================================
-- Dépôts (12) — D11 et D12 dans le mois dernier
-- =====================================================
INSERT INTO depot (id_personne, date_depot, type_depot) VALUES
(1,  CURRENT_DATE - INTERVAL '14 months','boutique'),
(3,  CURRENT_DATE - INTERVAL '12 months','domicile'),
(5,  CURRENT_DATE - INTERVAL '10 months','boutique'),
(13, CURRENT_DATE - INTERVAL '9 months', 'boutique'),
(14, CURRENT_DATE - INTERVAL '8 months', 'domicile'),
(7,  CURRENT_DATE - INTERVAL '7 months', 'boutique'),
(15, CURRENT_DATE - INTERVAL '6 months', 'boutique'),
(9,  CURRENT_DATE - INTERVAL '5 months', 'domicile'),
(16, CURRENT_DATE - INTERVAL '4 months', 'boutique'),
(2,  CURRENT_DATE - INTERVAL '2 months', 'domicile'),
(17, date_trunc('month', CURRENT_DATE) - INTERVAL '10 days', 'boutique'),
(18, date_trunc('month', CURRENT_DATE) - INTERVAL '5 days',  'boutique');

-- =====================================================
-- Objets (40) : 1-5 arrivé, 6-10 en_reparation, 11-24 en_rayon,
--               25-36 vendu, 37-40 recyclé
-- =====================================================
INSERT INTO objet (id_depot, id_categorie, description, etat_arrivee, statut, poids) VALUES
(1,1,'Chaise en bois brut','bon_etat','arrive',4.0),
(1,2,'Grille-pain 2 tranches','a_reparer','arrive',1.5),
(2,4,'Lot de 6 verres à eau','bon_etat','arrive',1.8),
(3,5,'Pantalon jean taille 42','bon_etat','arrive',0.5),
(3,6,'Puzzle 1000 pièces','bon_etat','arrive',0.8);

INSERT INTO objet (id_depot, id_categorie, description, etat_arrivee, statut, poids) VALUES
(4,2,'Lampe de bureau','a_reparer','en_reparation',1.2),
(4,1,'Étagère 3 niveaux','a_reparer','en_reparation',12.0),
(5,5,'Machine à coudre','a_reparer','en_reparation',8.0),
(6,8,'Télévision 32 pouces','hors_service','en_reparation',6.0),
(6,7,'Perceuse électrique','a_reparer','en_reparation',2.0);

INSERT INTO objet (id_depot, id_categorie, description, etat_arrivee, statut, poids, date_mise_en_rayon) VALUES
(7,1,'Table basse en chêne','bon_etat','en_rayon',15.0, CURRENT_DATE - INTERVAL '10 months'),
(7,1,'Buffet 2 portes','bon_etat','en_rayon',35.0, CURRENT_DATE - INTERVAL '9 months'),
(8,5,'Rideaux occultants','bon_etat','en_rayon',1.5,  CURRENT_DATE - INTERVAL '8 months'),
(8,2,'Robot pâtissier','a_reparer','en_rayon',5.0,   CURRENT_DATE - INTERVAL '7 months'),
(9,3,'Lot 10 livres policier','bon_etat','en_rayon',6.0, CURRENT_DATE - INTERVAL '7 months'),
(9,1,'Fauteuil velours','bon_etat','en_rayon',10.0, CURRENT_DATE - INTERVAL '6 months'),
(10,8,'Ordinateur portable','a_reparer','en_rayon',2.5, CURRENT_DATE - INTERVAL '6 months'),
(10,4,'Service à fondue','bon_etat','en_rayon',2.0, CURRENT_DATE - INTERVAL '5 months'),
(11,6,'Vélo enfant','a_reparer','en_rayon',8.0,  CURRENT_DATE - INTERVAL '4 months'),
(11,7,'Établi bois','bon_etat','en_rayon',25.0, CURRENT_DATE - INTERVAL '3 months'),
(12,5,'Manteau hiver','bon_etat','en_rayon',1.2, CURRENT_DATE - INTERVAL '2 months'),
(12,2,'Aspirateur traîneau','a_reparer','en_rayon',5.0, CURRENT_DATE - INTERVAL '1 month'),
(12,3,'Lot 5 BD','bon_etat','en_rayon',1.5,     CURRENT_DATE - INTERVAL '20 days'),
(12,1,'Coffre à jouets','bon_etat','en_rayon',8.0, CURRENT_DATE - INTERVAL '10 days');

-- Les 12 objets vendus (25-36)
INSERT INTO objet (id_depot, id_categorie, id_vente, description, etat_arrivee, statut, poids, date_mise_en_rayon, prix_paye) VALUES
(1,1,1,'Canapé 3 places','a_reparer','vendu',40.0, CURRENT_DATE - INTERVAL '10 months', 60.00),
(2,2,1,'Lave-vaisselle','a_reparer','vendu',45.0, CURRENT_DATE - INTERVAL '9 months', 90.00),
(3,1,2,'Table à manger','bon_etat','vendu',25.0, CURRENT_DATE - INTERVAL '9 months', 40.00),
(4,2,3,'Radio vintage','a_reparer','vendu',3.0,  CURRENT_DATE - INTERVAL '8 months', 15.00),
(5,8,4,'Imprimante','a_reparer','vendu',7.0,     CURRENT_DATE - INTERVAL '8 months', 30.00),
(6,4,5,'Lot 12 assiettes','bon_etat','vendu',4.0, CURRENT_DATE - INTERVAL '7 months', 8.00),
(7,6,6,'VTT adulte','a_reparer','vendu',14.0,    CURRENT_DATE - INTERVAL '6 months', 45.00),
(8,1,7,'Armoire 2 portes','bon_etat','vendu',50.0, CURRENT_DATE - INTERVAL '6 months', 70.00),
(9,2,8,'Micro-ondes','a_reparer','vendu',12.0,   CURRENT_DATE - INTERVAL '5 months', 25.00),
(10,3,9,'Lot 8 romans','bon_etat','vendu',3.0,   CURRENT_DATE - INTERVAL '4 months', 5.00),
(11,7,10,'Tondeuse électrique','a_reparer','vendu',10.0, CURRENT_DATE - INTERVAL '3 months', 35.00),
(12,5,10,'Pull laine','bon_etat','vendu',0.6,    CURRENT_DATE - INTERVAL '2 months', 3.00);

-- 4 objets recyclés
INSERT INTO objet (id_depot, id_categorie, description, etat_arrivee, statut, poids) VALUES
(5,8,'Ordinateur fixe HS','hors_service','recycle',8.0),
(7,2,'Réfrigérateur HS','hors_service','recycle',60.0),
(9,1,'Chaise cassée','hors_service','recycle',4.0),
(11,2,'Fer à repasser HS','hors_service','recycle',1.0);

-- =====================================================
-- Réparations (15) — quelques objets avec 2 réparations
-- =====================================================
INSERT INTO reparation (id_objet, id_benevole, date_reparation, duree_heures, resultat) VALUES
(11, 2, CURRENT_DATE - INTERVAL '9 months',  2.0, 'reussie'),
(12, 3, CURRENT_DATE - INTERVAL '9 months',  5.0, 'reussie'),
(13, 1, CURRENT_DATE - INTERVAL '8 months',  3.0, 'reussie'),
(14,10, CURRENT_DATE - INTERVAL '8 months',  2.5, 'reussie'),
(15, 6, CURRENT_DATE - INTERVAL '7 months',  1.5, 'reussie'),
(16, 2, CURRENT_DATE - INTERVAL '7 months',  3.0, 'reussie'),
(17, 4, CURRENT_DATE - INTERVAL '6 months',  2.0, 'reussie'),
(25, 2, CURRENT_DATE - INTERVAL '10 months', 2.0, 'reussie'),
(26, 3, CURRENT_DATE - INTERVAL '9 months',  3.0, 'reussie'),
(27, 1, CURRENT_DATE - INTERVAL '9 months',  1.0, 'reussie'),
(28, 8, CURRENT_DATE - INTERVAL '8 months',  4.0, 'echouee'),
(28, 2, CURRENT_DATE - INTERVAL '8 months',  2.0, 'reussie'),
(37,10, CURRENT_DATE - INTERVAL '5 months',  1.0, 'echouee'),
(38, 3, CURRENT_DATE - INTERVAL '5 months',  2.0, 'echouee'),
(39, 4, CURRENT_DATE - INTERVAL '4 months',  3.0, 'echouee');

-- =====================================================
-- Ateliers (4) — le 4e est à venir
-- =====================================================
INSERT INTO atelier (id_benevole, intitule, date_atelier, duree, nb_places) VALUES
(1, 'Initiation couture',       CURRENT_DATE - INTERVAL '2 months', INTERVAL '2 hours', 8),
(2, 'Répare ton grille-pain',   CURRENT_DATE - INTERVAL '1 month',  INTERVAL '3 hours', 6),
(3, 'Retape ton meuble',        CURRENT_DATE - INTERVAL '15 days',  INTERVAL '4 hours', 5),
(6, 'Initiation bricolage',     CURRENT_DATE + INTERVAL '15 days',  INTERVAL '3 hours', 8);

-- =====================================================
-- Inscriptions (21)
-- =====================================================
INSERT INTO inscription (id_atelier, id_personne, date_inscription, present) VALUES
(1,5,  CURRENT_DATE - INTERVAL '2 months',TRUE),
(1,7,  CURRENT_DATE - INTERVAL '2 months',TRUE),
(1,9,  CURRENT_DATE - INTERVAL '2 months',FALSE),
(1,13, CURRENT_DATE - INTERVAL '2 months',TRUE),
(1,15, CURRENT_DATE - INTERVAL '2 months',FALSE),
(1,17, CURRENT_DATE - INTERVAL '2 months',TRUE),
(2,1,  CURRENT_DATE - INTERVAL '1 month', TRUE),
(2,3,  CURRENT_DATE - INTERVAL '1 month', FALSE),
(2,11, CURRENT_DATE - INTERVAL '1 month', TRUE),
(2,14, CURRENT_DATE - INTERVAL '1 month', FALSE),
(2,16, CURRENT_DATE - INTERVAL '1 month', TRUE),
(3,4,  CURRENT_DATE - INTERVAL '15 days', TRUE),
(3,8,  CURRENT_DATE - INTERVAL '15 days', FALSE),
(3,12, CURRENT_DATE - INTERVAL '15 days', TRUE),
(3,18, CURRENT_DATE - INTERVAL '15 days', FALSE),
(4,2,  CURRENT_DATE - INTERVAL '5 days',  FALSE),
(4,6,  CURRENT_DATE - INTERVAL '5 days',  FALSE),
(4,10, CURRENT_DATE - INTERVAL '5 days',  FALSE),
(4,13, CURRENT_DATE - INTERVAL '5 days',  FALSE),
(4,17, CURRENT_DATE - INTERVAL '5 days',  FALSE),
(4,18, CURRENT_DATE - INTERVAL '5 days',  FALSE);