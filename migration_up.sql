-- Active: 1797329312821@@127.0.0.1@5432@adatabase
-- =====================================================
-- Types énumérés
-- =====================================================
CREATE TYPE type_depot_enum AS ENUM ('boutique', 'domicile');
CREATE TYPE etat_objet_enum AS ENUM ('bon_etat', 'a_reparer', 'hors_service');
CREATE TYPE statut_objet_enum AS ENUM ('arrive', 'en_reparation', 'en_rayon', 'vendu', 'recycle');
CREATE TYPE resultat_reparation_enum AS ENUM ('reussie', 'echouee');
CREATE TYPE mode_paiement_enum AS ENUM ('especes', 'carte', 'cheque');

-- =====================================================
-- Niveau 0
-- =====================================================
CREATE TABLE personne (
    id_personne      SERIAL PRIMARY KEY,
    nom              VARCHAR(100) NOT NULL,
    prenom           VARCHAR(100) NOT NULL,
    telephone        VARCHAR(20),
    email            VARCHAR(150),
    adherent         BOOLEAN  NOT NULL DEFAULT FALSE,
    date_inscription DATE  NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE categorie (
    id_categorie SERIAL PRIMARY KEY,
    libelle      VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE competence (
    id_competence SERIAL PRIMARY KEY,
    libelle       VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE vente (
    id_vente      SERIAL PRIMARY KEY,
    date_vente    DATE                NOT NULL,
    mode_paiement mode_paiement_enum  NOT NULL
);

-- =====================================================
-- Niveau 1
-- =====================================================
CREATE TABLE benevole (
    id_benevole  INTEGER PRIMARY KEY
                 REFERENCES personne(id_personne) ON DELETE CASCADE,
    date_arrivee DATE NOT NULL
);

CREATE TABLE depot (
    id_depot    SERIAL PRIMARY KEY,
    id_personne INTEGER          NOT NULL REFERENCES personne(id_personne),
    date_depot  DATE             NOT NULL,
    type_depot  type_depot_enum  NOT NULL
);

-- =====================================================
-- Niveau 2
-- =====================================================
CREATE TABLE benevole_competence (
    id_benevole   INTEGER NOT NULL REFERENCES benevole(id_benevole)   ON DELETE CASCADE,
    id_competence INTEGER NOT NULL REFERENCES competence(id_competence) ON DELETE CASCADE,
    PRIMARY KEY (id_benevole, id_competence)
);

CREATE TABLE atelier (
    id_atelier  SERIAL PRIMARY KEY,
    id_benevole INTEGER      NOT NULL REFERENCES benevole(id_benevole),
    intitule    VARCHAR(150) NOT NULL,
    date_atelier TIMESTAMP   NOT NULL,
    duree       INTERVAL     NOT NULL CHECK (duree > INTERVAL '0'),
    nb_places   INTEGER      NOT NULL CHECK (nb_places > 0)
);

CREATE TABLE objet (
    id_objet           SERIAL PRIMARY KEY,
    id_depot           INTEGER            NOT NULL REFERENCES depot(id_depot),
    id_categorie       INTEGER            NOT NULL REFERENCES categorie(id_categorie),
    id_vente           INTEGER            REFERENCES vente(id_vente),
    description        VARCHAR(255)       NOT NULL,
    etat_arrivee       etat_objet_enum    NOT NULL,
    statut             statut_objet_enum  NOT NULL DEFAULT 'arrive',
    poids              NUMERIC(8,3)       NOT NULL CHECK (poids >= 0),
    date_mise_en_rayon DATE,
    prix_paye          NUMERIC(8,2)       CHECK (prix_paye >= 0),
    CONSTRAINT chk_objet_vente_coherence CHECK (
        (statut = 'vendu' AND id_vente IS NOT NULL AND prix_paye IS NOT NULL)
     OR (statut <> 'vendu' AND id_vente IS NULL     AND prix_paye IS NULL)
    )
);

-- =====================================================
-- Niveau 3
-- =====================================================
CREATE TABLE reparation (
    id_reparation  SERIAL PRIMARY KEY,
    id_objet       INTEGER                  NOT NULL REFERENCES objet(id_objet),
    id_benevole    INTEGER                  NOT NULL REFERENCES benevole(id_benevole),
    date_reparation DATE                    NOT NULL,
    duree_heures   NUMERIC(6,2)             NOT NULL CHECK (duree_heures > 0),
    resultat       resultat_reparation_enum NOT NULL
);

CREATE TABLE inscription (
    id_inscription   SERIAL PRIMARY KEY,
    id_atelier       INTEGER NOT NULL REFERENCES atelier(id_atelier),
    id_personne      INTEGER NOT NULL REFERENCES personne(id_personne),
    date_inscription DATE    NOT NULL,
    present          BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE (id_atelier, id_personne)
);

