# La Remise — Base de données

Base de données PostgreSQL pour l'association **La Remise** (ressourcerie).
Conception complète : dictionnaire de données, décisions de modélisation,
schéma entité-association, schéma relationnel, migrations et jeu de données.

## Prérequis

- [Docker](https://docs.docker.com/get-docker/) et Docker Compose (v2, commande `docker compose`)
- Un terminal

## Initialisation en trois commandes

```bash
docker compose up -d                                          # 1. démarre PostgreSQL + joue migration_up.sql et seed.sql
docker compose exec postgres psql -U laremise -d laremise     # 2. ouvre une session psql
docker compose down -v                                        # 3. (optionnel) réinitialise tout
```

Au **premier** `docker compose up -d`, PostgreSQL exécute automatiquement,
dans l'ordre :

1. `migration_up.sql` → création des types ENUM, des 11 tables, des contraintes
2. `seed.sql` → insertion du jeu de données (catégories, personnes, bénévoles,
   40 objets, 15 réparations, 10 ventes, 4 ateliers, 21 inscriptions)

Les données sont persistées dans `./postgres-data/`. Pour **rejouer les scripts
depuis zéro**, il faut vider ce volume : `docker compose down -v` puis
`docker compose up -d`.

## Tester les requêtes

Une fois la session `psql` ouverte :

```sql
 queries.sql
```

ou depuis votre machine :

```bash
docker compose exec -T postgres psql -U laremise -d laremise < queries.sql
```

Les 10 requêtes de `queries.sql` répondent aux questions de Malika
(section 04 du brief). Chacune est commentée.

## Vérifier que `down` inverse bien `up`

```bash
docker compose down -v
docker compose up -d                                    # up → seed chargé
docker compose exec -T postgres psql -U laremise -d laremise < migration_down.sql
docker compose exec -T postgres psql -U laremise -d laremise < migration_up.sql
docker compose exec -T postgres psql -U laremise -d laremise < seed.sql
```

Le cycle `up → down → up` passe sans erreur : `migration_down.sql` supprime
tables et types dans l'ordre inverse exact, avec `IF EXISTS` partout.

## Structure du dépôt

```
adatabase/
├── README.md                     ← ce fichier
├── docker-compose.yml            ← PostgreSQL 16 + montage des scripts
├── migration_up.sql              ← ENUM + CREATE TABLE (ordre de l'arbre)
├── migration_down.sql            ← DROP TABLE/TYPE IF EXISTS (inverse exact)
├── seed.sql                      ← jeu de données crédible
├── queries.sql                   ← les 10 questions de Malika
└── conception/
    ├── dictionnaire.md           ← une section par entité, ordre de l'arbre
    ├── decisions.md              ← ambiguïtés repérées et tranchées (D1–D14)
    ├── schema-ea.png             ← schéma entité-association + cardinalités
    ├── schema-relationnel.md     ← tables + règle R1/R2/R3 qui les produit
    └── arbre-dependances.png     ← niveaux 0 → 3 des tables
```

## Décisions de conception à connaître

Les ambiguïtés de l'entretien sont tranchées et justifiées dans
`conception/decisions.md`. Les plus structurantes :

- **D1** — Une seule entité `Personne` (donateur·rice, acheteur·se, inscrit·e
  et bénévole sont cumulables). `Benevole` est une spécialisation 1-1.
- **D3** — Le prix payé est porté par `Objet` (RG9 : un objet n'est vendu que
  dans une seule vente).
- **D11** — « Un dépôt contient au moins un objet » n'est **pas** exprimable
  en SQL déclaratif sans trigger : assumé au niveau applicatif.
- **D12** — Pas de date de recyclage stockée (hors périmètre exprimé).

## Connexion depuis un client SQL externe (DBeaver, psql, TablePlus…)

| Paramètre | Valeur |
|---|---|
| Hôte | `localhost` |
| Port | `5432` |
| Base | `laremise` |
| Utilisateur | `laremise` |
| Mot de passe | `laremise` |

## Identifiants

Les identifiants ci-dessus sont **de développement uniquement** — ils sont
en clair dans `docker-compose.yml`. Ne pas réutiliser en production.