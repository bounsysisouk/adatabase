# DICTIONNAIRE DE DONNÉES

## personne

| NOM | DESCRIPTION | TYPE | TAILLE | CONTRAINTE | REMARQUE |
| --- | ----------- | ---- | ------ | ---------- | -------- |
| id_personne | Identifiant personne | SERIAL | - |  identifiant automatique| primary key |
| nom | nom de la personne | Texte | 100 | Obligatoire | - |
| prenom | prénom | Texte | 100 | Oligatoire | - |
| telephonne | numéro de telephone | Numerique | 50 | - | Optionnel |
| personne.email | adresse mail | Texte | 150 | - | Optionnel |
| adherent | est adhérent(e)?| BOOLEAN | - | Obligatoire | FAUX par DEFAUT |
| date_inscription | date d'entrée | DATE | - | Obligatoire | Date du jour par DEFAUT|

## benevole

| NOM | DESCRIPTION | TYPE | TAILLE | CONTRAINTE | REMARQUE |
| --- | ----------- | ---- | ------ | ---------- | -------- |
| id_benevole |identifiant benevole | INTEGER | - | Obligatoire | primary key, foreign key -> personne |
| date_arrivee | date d'arrive ds l'équipe | DATE | - | Obligatoire | - |

## categorie

| NOM | DESCRIPTION | TYPE | TAILLE | CONTRAINTE | REMARQUE |
| --- | ----------- | ---- | ------ | ---------- | -------- |
| id_categorie | identifant categorie| SERIAL | - | identifiant automatique | primary Key |
| libelle | nom de la categorie | texte | 50 | Obligatoire, unique | - |

## competence 

| NOM | DESCRIPTION | TYPE | TAILLE | CONTRAINTE | REMARQUE |
| --- | ----------- | ---- | ------ | ---------- | -------- |
| id_competence | identifaint competence | SERIAL | - | identifiant automatique | primary key | - |
| competence.libelle | nom de la compétence | texte | 50 | Obligaatoire | unique |

## depot 

| NOM | DESCRIPTION | TYPE | TAILLE | CONTRAINTE | REMARQUE |
| --- | ----------- | ---- | ------ | ---------- | -------- |
| id.depot | identifiant depot | SERIAL | - | obligatoire | primary key|
| id.personne | donateur(rice) | INTEGER | - | Obligatoire | Foreign key -> personne, RG1 |
| date_depot | Date du depot | date | - | Obligatoire | RG1 |
| type_depot | boutique ou domicile | ENUM | - | Obligatoire | RG1 |

## objet

| NOM | DESCRIPTION | TYPE | TAILLE | CONTRAINTE | REMARQUE |
| --- | ----------- | ---- | ------ | ---------- | -------- |
| id_objet | identifiant objet | SERIAL | - | Obligatoire | primary key |
| id_depot | identifiant depot | INTEGER | - | Obligatoire | Foreign key -> depot  RG3|
|id_categorie | identifiant categorie | INTEGER | - | Obligatoire | Foreign key —> categorie  RG4|
| id_vente | identifiant vente | INTEGER | - | Obligatoire | Foreign key -> vente NULL sinon vendu RG | 
| descritption | description libre | texte | 255 | Obligatoire | - |
| etat_arrivee | Etat arrivé | ENUM | - | obligatoire | RG5|
| statut | statut courant | ENUM | - | obligatoire | default "arrivé" |
| poids | poids en kg | numerique | - | obligatoire | NOT NULL >= 0 RG | 
| date_mise_en_rayon | date | DATE | - | null si jamais mis en rayon | - | 
| prix_payé | prix payé | numerique | - | obligatoire | null si non vendu check >= 0 RG10 |

## vente 

| NOM | DESCRIPTION | TYPE | TAILLE | CONTRAINTE | REMARQUE |
| --- | ----------- | ---- | ------ | ---------- | -------- |
| id_vente | identifiant de vente | SERIAL | Obligatoire | primary Key | 
| date_vente | Date de vente | DATE | - | Obligatoire | - |  
| mode.paiement | Mode de paiement | ENUM | - | Obligatoire |  RG10 |

## reparation 

| NOM | DESCRIPTION | TYPE | TAILLE | CONTRAINTE | REMARQUE |
| --- | ----------- | ---- | ------ | ---------- | -------- |
| id_reparation | identifiant réparation | SERIAL | - | Obligatoire |primary key | 
| id_objet | Objet reparé | INTEGER | - | Obligatoire | foreign key -> objet RG8 | 
| id_benevole | identifiant benevole | INTEGER | - | Obligatoire | Foreign key -> benevole RG8 |
| date_reparation | datede repareation | DATE | - | Obligatoire | RG8 | 
| duree_reparation | duree de la reparation | numerique | - | Obligatoire | RG8 | 
| resultat | Reussie / echouée | ENUM | - | obligatoire | RG8 | 

## benevole_competence

| NOM | DESCRIPTION | TYPE | TAILLE | CONTRAINTE | REMARQUE |
| --- | ----------- | ---- | ------ | ---------- | -------- |
| id_benevole | competence benevole | INTEGER | - | obligatoire |primary key, foreign key -> benevole  RG11 | 
| id_competence | competence  | INTEGER | - | obligatoire |primary key, Foreign key RG11|

## atelier

| NOM | DESCRIPTION | TYPE | TAILLE | CONTRAINTE | REMARQUE |
| --- | ----------- | ---- | ------ | ---------- | -------- |
|id_atelier | identifiant atelier | SERIAL | - | obligatoire |primary key |
| id_benevole | animateur | INTEGER | - | obligatoire | foreign key -> benevole RG12 |
|intitule | titre de l'atelier | texte | 150 | obligatoire | -  RG12 |
| date_atelier | date/heure | TIMESTAMP | - | obligatoire | - RG12|
| duree | duree | INTERVAL | - | obligatoire | - RG12 | 
| nb_place | place | INTEGER | - | obligatoire | - check > 0 RG12 |

## inscription 

| NOM | DESCRIPTION | TYPE | TAILLE | CONTRAINTE | REMARQUE |
| --- | ----------- | ---- | ------ | ---------- | -------- |
| id inscription | identifiant inscription | SERIAL | - | obligatoire | primary key |
| id atelier | identifiant atelier | INTEGER | - | obligatoire | foreign key -> atelier RG13| 
| id personne | personne | INTEGER | - | obligatoire | foreign key, RG13|
| date_inscription | date d'inscription | DATE | - | obligatoire | - , RG13 | 
| presence | est venu(e) | BOOLEAN | - | obligatoire | faux par defaut, RG13 | 

