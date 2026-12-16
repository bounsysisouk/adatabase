# Ambiguïté repérée dans l'entretien Décision Pourquoi

D1 Donateurs, acheteurs, inscrits aux ateliers, bénévoles : 4 groupes ou cumulables ? Une seule entité Personne, avec une spécialisation Benevole (1-1) pour les attributs propres aux bénévoles (date_arrivee, compétences). Petite asso : une même personne donne, achète, s'inscrit et/ou est bénévole. Malika dit « beaucoup de gens reviennent plusieurs fois » → il faut une identité unique. Éviter les doublons d'identité.

D2 « Un même atelier peut être reproposé plus tard » Une ligne atelier = une occurrence (date, durée, places propres). Pas de séparation « modèle / session ». Chaque proposition a ses propres inscrits et sa propre date : ce sont deux événements distincts.

D3 « prix réellement payé » : par vente ou par objet ? Le prix est porté par l'objet (objet.prix_paye), pas par une ligne de vente. RG9 : un objet n'est vendu que dans une seule vente → le prix dépend fonctionnellement de l'objet. Simplifier les requêtes.

D4 « Le mois dernier » : reçu = quand ? On se base sur depot.date_depot (date du dépôt), pas sur la création de la ligne. C'est la date « d'entrée » de l'objet dans le système ; c'est aussi celle que Malika note dans le cahier.

D5 « On note le poids » : par objet ou par dépôt ? Par objet (objet.poids). Malika dit explicitement « on pèse par objet ».

D6 Durée de réparation : heures ou jours ? duree_heures en NUMERIC, cohérent avec RG8. RG8 : « une durée en heures ». Le « trois semaines » de l'entretien correspond à la durée calendaire entre l'entrée et la sortie, pas aux heures travaillées.

D7 Objet « hors service » à l'arrivée : peut-il être réparé quand même ? Oui, aucune contrainte bloquante en base. Hors service = « à piocher pour pièces » ou filière recyclage, mais un bénévole peut tenter une récupération. La règle métier n'est pas dans les RG → on laisse le terrain ouvert.

D8 Une même personne peut-elle s'inscrire deux fois au même atelier ? Non : contrainte UNIQUE (id_atelier, id_personne) sur inscription. RG13/14 : on s'inscrit à un atelier, pas « plusieurs fois ». Les désistements ne se gèrent pas par double inscription.

D9 Catégorie : liste fermée (ENUM) ou table ? Table categorie avec libelle UNIQUE. Liste qui peut évoluer sans migration ; on veut pouvoir filtrer (« quelle catégorie… »).

D10 Statut de l'objet : texte libre ? ENUM PostgreSQL à 5 valeurs (RG6). RG6 fixe la liste. Un ENUM est plus sûr qu'un CHECK IN (…) : impossible d'écrire une valeur hors liste.

D11 « Un dépôt contient au moins un objet » (RG3) : peut-on l'imposer en SQL ? Non sans trigger — on l'assume au niveau applicatif. Contrainte multi-tables non exprimable en SQL déclaratif simple. On le note explicitement dans decisions.md.

D12 Pas de date de sortie du rayon (recyclage, vente) demandée On ne stocke pas date_recyclage. Hors périmètre exprimé. Si un jour Malika le demande, on ajoutera une colonne. On documente la limite.

D13 Un bénévole peut-il animer plusieurs ateliers ? Oui (N:1 atelier→bénévole). RG12 parle d'un animateur par atelier, pas d'un seul atelier par bénévole.

D14 Un bénévole peut-il s'inscrire comme « personne » à un atelier ? Oui, via la même table personne. Conséquence directe de D1.
