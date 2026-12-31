# Plan de test — Recette v0.1

| Version | Date | Auteur | Statut |
| --- | --- | --- | --- |
| 1.0 | 31 décembre 2026 | QA (Amine AIT MOUSSA) | À valider par le PO |

## 1. Contexte et références

**Objet de test :** l'application Anime Tracker, version **v0.1** (tag Git `v0.1`), dans sa version minimale : compte, recherche, fiches, suivi des épisodes, statuts et liste personnelle.

**Base de test :**

| Document | Version | Emplacement |
| --- | --- | --- |
| User stories et exigences | v2.7, **gelée** le 27/12/2026 | `documentation/v2.7/user-stories-et-exigences.md` |
| Critères d'acceptation (Gherkin) | v2.7 | `documentation/v2.7/acceptance_criteria/` |
| Questions de la QA et décisions du PO | Q-01 à Q-15 | `documentation/questions-po.md` |
| Expression de besoin | V1.10 | Référencée par la v2.7 |

La v2.7 est la base de référence de la recette v0.1 et n'est plus modifiée. Seule exception : une erreur de la spec qui bloque un test est corrigée par le PO avec l'accord de la QA, et la correction est notée dans le document.

**Acteurs :**

| Rôle | Personne |
| --- | --- |
| PO | Claude |
| Dev | Claude |
| QA | Amine AIT MOUSSA |

## 2. Objectifs

La recette doit permettre au PO de **décider si la v0.1 peut être mise en service** pour un premier usage.

Pour cela, elle doit :
1. **démontrer la conformité** de la v0.1 aux exigences du périmètre (section 3), à travers leurs critères d'acceptation ;
2. **trouver les défauts** qui empêcheraient l'usage de l'application, en priorité sur les droits d'accès, le compte, le calcul des statuts et la perte de données.

## 3. Périmètre

### Dans le périmètre

Le périmètre est limité aux user stories qui portent les risques les plus élevés : **droits d'accès, sécurité du compte, calculs de statut et perte de données**.

| US | Titre | Risque principal | Exigences couvertes |
| --- | --- | --- | --- |
| US-01 | Créer un compte | Sécurité, point d'entrée | 17 sur 17 |
| US-02 | Se connecter | Sécurité (redirection ouverte, messages) | 9 sur 9 |
| US-04 | Protéger mes données | Accès aux données d'un autre utilisateur | 3 sur 3 |
| US-13 | Suivre le statut d'une série | Règles de calcul les plus complexes | 16 sur 21 |
| US-14 | Retirer une série | Perte de données | 3 sur 4 |

Au total : **48 exigences**, illustrées par **35 scénarios Gherkin**.

### Hors périmètre

| Élément exclu | Raison | Risque créé (voir section 8) |
| --- | --- | --- |
| US-12 (saison en diffusion) et US-16 (consulter ma liste) | Délai ; leurs critères d'acceptation existent et serviront à la recette v0.2 | Calcul des épisodes sortis et de la progression non vérifié |
| Les autres US de la spec (US-03, 05 à 10, 15, 17) | Délai ; aucun critère d'acceptation rédigé | Recherche, fiches et wishlist non vérifiées |
| EX-152, 153, 156, 157, 158 (US-13) et EX-159 (US-14) | Priorité Moyenne ou Basse, ajoutées en v2.7 | Faible : messages et cas particuliers |
| Exigences non fonctionnelles (EX-61 à 70, 112 à 114, 134, 178 à 185) | Délai et outillage | Élevé pour EX-69, EX-70 et EX-112, de priorité Haute |

Si les critères de sortie sont atteints avant la fin de la période d'exécution, une **session exploratoire d'une heure** sur les US-12 et US-16 sera menée. Ses résultats seront rapportés à part, sans valeur de couverture.

### Dépendance externe

L'application dépend de l'API AniList. Plusieurs scénarios demandent des **états AniList précis**, impossibles à obtenir avec des données réelles : un nombre d'épisodes inconnu, une saison pas encore sortie, une fin de diffusion indiquée par le cache. Ces états seront **simulés** (voir section 6). La disponibilité réelle d'AniList n'est pas testée.

## 4. Approche

**Cycle de vie :** approche **séquentielle** (cascade). Les tests sont exécutés une fois le développement de la v0.1 terminé. Conséquence : les défauts sont découverts tard, et leur correction est regroupée dans la v0.2 (voir section 8).

**Niveaux de test :**
- **Tests système et tests d'acceptation :** à la charge de la QA. Ils font l'objet de ce plan.
- **Tests unitaires et d'intégration :** à la charge du dev. Ils sont hors de ce plan.

**Types de test :**
- **Fonctionnels :** conformité aux exigences du périmètre.
- **Sécurité, dans les limites du fonctionnel :** accès aux données d'un autre utilisateur (IDOR), redirection ouverte, messages d'erreur de connexion.
- **Liés aux changements :** tests de confirmation et de non-régression, sur la v0.2.

**Techniques de conception :**

| Technique | Où elle sert |
| --- | --- |
| Partitions d'équivalence | US-01 (familles de caractères), US-02 (pages publiques et privées), US-04 (familles d'actions) |
| Valeurs limites | US-01 (longueur du nom d'utilisateur, mot de passe de 128 / 129 caractères) |
| Table de décision | US-13 (passage à « terminé » : épisodes cochés, saisons en diffusion, nombre d'épisodes connu, saisons sorties) |
| Transitions d'état | US-13 (statuts d'une série, transitions valides et interdites) |
| Estimation d'erreurs | US-02 et US-04 (attaques), US-14 (suppression avant confirmation) |

**Source des cas de tests :** chaque scénario Gherkin donne au moins un cas de test. Des cas complémentaires sont ajoutés quand ils sont utiles (variantes, cas techniques, estimation d'erreurs). Chaque cas est relié à ses exigences dans une **matrice de traçabilité**.

**Exécution :** **manuelle** pour la recette v0.1. Les cas sont exécutés par ordre de **priorité** : d'abord ceux qui couvrent une exigence de priorité Haute, puis Moyenne, puis Basse.

**Après correction des anomalies (v0.2) :**
- **Test de confirmation (retest) :** rejouer chaque cas qui avait échoué.
- **Test de non-régression :** rejouer les cas de priorité Haute du périmètre, et les cas des fonctionnalités touchées par les corrections.

**Automatisation :** prévue après la recette v0.1, pour la non-régression des versions suivantes (tests d'API et tests de bout en bout). Elle portera d'abord sur les parcours qui ne dépendent pas des données AniList : le compte, la connexion et les droits d'accès.

## 5. Critères d'entrée, de sortie et de suspension

### Critères d'entrée

- La v0.1 est taguée dans Git et déployée sur l'environnement de test.
- Les cas de tests sont rédigés et importés dans Squash TM, avec la matrice de traçabilité.
- Les données de test sont prêtes (section 6), y compris les états AniList simulés.
- Deux comptes peuvent être utilisés en même temps (nécessaire pour l'US-04).

### Critères de sortie

La recette est terminée quand :
- **100 %** des cas couvrant une exigence de priorité Haute sont exécutés ;
- **au moins 90 %** de l'ensemble des cas sont exécutés ;
- chaque exigence du périmètre a au moins un cas exécuté ;
- **aucune anomalie bloquante ou majeure** n'est ouverte, sauf si le PO l'accepte explicitement ;
- toutes les anomalies mineures et cosmétiques ouvertes sont documentées et triées.

### Critères de suspension et de reprise

| Suspension | Reprise |
| --- | --- |
| L'environnement de test est inaccessible | L'environnement est rétabli et un test de fumée passe |
| Une anomalie bloquante empêche d'exécuter plus de 20 % des cas restants | Une version corrigée est livrée |
| Les états AniList simulés ne sont pas disponibles | La simulation est en place ; en attendant, les autres cas continuent |

## 6. Environnement, données et outils

**Environnement :** l'application v0.1 lancée en local avec Docker, fournie par le dev, isolée des données réelles d'utilisateurs.

**Poste de test :** Ubuntu, navigateurs Chrome et Brave (moteur Chromium), sur ordinateur. Les autres navigateurs et les téléphones cités par EX-63 sont hors périmètre (section 3).

**Données de test :**
- deux comptes de test, pour l'US-04 ;
- des noms d'utilisateur et des mots de passe préparés pour les cas de l'US-01 (valeurs limites, caractères interdits, majuscules, espaces) ;
- des séries fictives dans chaque statut (sans statut, wishlist, en cours, terminé, arrêté), avec des épisodes cochés ;
- des séries avec un OAV, avec plusieurs saisons, avec une saison en diffusion ;
- des états AniList particuliers : un nombre d'épisodes inconnu, une saison pas encore sortie, une fin de diffusion indiquée par le cache.

**Simulation d'AniList :** l'application met les données AniList en cache dans sa base (EX-68). La solution privilégiée est de **préparer ce cache** avec les états nécessaires. À défaut, une **API AniList simulée** (bouchon) sera utilisée. La méthode est à confirmer avec le dev avant le début de l'exécution.

**Outils :**

| Usage | Outil |
| --- | --- |
| Exigences, cas de tests, campagne, traçabilité | Squash TM |
| Anomalies | Jira |
| Versions de l'application et de la documentation | Git et GitHub |
| Inspection des requêtes (sécurité) | Outils de développement du navigateur |

## 7. Gestion des anomalies

**Contenu d'un rapport d'anomalie :** identifiant, titre, version testée, environnement, étapes de reproduction, résultat attendu, résultat obtenu, **cas de test et exigence concernés**, sévérité, priorité, auteur, personne assignée, pièces jointes (captures d'écran).

**Sévérité :** l'impact sur le produit. Elle est **proposée par la QA**.

| Sévérité | Définition |
| --- | --- |
| Bloquante | Empêche un parcours principal, cause une perte de données, ou ouvre une faille de sécurité |
| Majeure | Une fonctionnalité donne un résultat faux, sans contournement simple |
| Mineure | Une fonctionnalité est gênée, mais un contournement existe, ou l'impact est faible |
| Cosmétique | Texte, mise en page ou libellé, sans effet sur le fonctionnement |

**Priorité :** l'urgence de la correction. Elle est **fixée par le PO**, après avis du dev sur l'effort de correction.

| Priorité | Définition |
| --- | --- |
| P1 | À corriger pour la v0.2 |
| P2 | À corriger pour la v0.2 si possible |
| P3 | Reportée à une version ultérieure |

**Cycle de vie :**

```
Nouvelle → Confirmée → En correction → Corrigée → Retest par la QA → Fermée
                │                                     │
                ├→ Rejetée (pas un défaut, doublon)    └→ Réouverte (le retest échoue)
                └→ Reportée
```

**Défaut de la spec :** quand une anomalie vient d'une exigence fausse, ambiguë ou contradictoire, et non du code, elle est discutée entre le PO, le dev et la QA (« 3 amigos »). La décision est consignée dans `questions-po.md`.

## 8. Risques

### Risques produit

| Risque | Probabilité | Impact | Traitement |
| --- | --- | --- | --- |
| Un utilisateur accède aux données d'un autre, ou les modifie | Moyenne | Élevé | US-04 dans le périmètre, cas exécutés en priorité |
| Le statut d'une série est mal calculé | Élevée | Élevé | US-13 dans le périmètre, table de décision et transitions d'état |
| Des données sont perdues lors d'un retrait | Faible | Élevé | US-14 dans le périmètre |
| Faille du compte (redirection ouverte, messages trop précis) | Moyenne | Élevé | US-01 et US-02 dans le périmètre |
| Mots de passe stockés en clair, accès sans HTTPS, attaques par force brute (EX-69, EX-70, EX-112) | Faible | Élevé | **Risque accepté** pour la v0.1 ; à tester en priorité dans la recette suivante |
| Épisodes sortis ou progression mal calculés (US-12, US-16) | Moyenne | Moyen | Risque accepté ; session exploratoire si le temps le permet |

### Risques projet

| Risque | Probabilité | Impact | Traitement |
| --- | --- | --- | --- |
| Délai trop court | Élevée | Élevé | Périmètre réduit ; exécution par priorité ; critères de sortie qui tolèrent 10 % de cas non exécutés de priorité Moyenne ou Basse |
| Une seule personne teste | Certaine | Moyen | Cas de tests détaillés, pour qu'un autre testeur puisse les reprendre |
| Défauts découverts tard (approche séquentielle) | Élevée | Moyen | Corrections regroupées dans la v0.2, suivies d'un retest et d'une non-régression |
| États AniList difficiles à simuler | Moyenne | Moyen | Méthode à valider avec le dev avant l'exécution ; critère de suspension prévu |
| Dev indisponible pour corriger dans les délais | Faible | Moyen | Priorisation des anomalies par le PO (P1 d'abord) |

## 9. Planning et rôles

| Date | Activité | Responsable |
| --- | --- | --- |
| 31 décembre 2026 | Conception des cas de tests et matrice de traçabilité | QA |
| 2 janvier 2027 | Installation de Squash TM, import des exigences et des cas | QA |
| 2-3 janvier 2027 | Tag et notes de version de la v0.1 ; préparation des données et de la simulation d'AniList | Dev, QA |
| 4-6 janvier 2027 | Exécution de la campagne, saisie des anomalies, rapport d'avancement | QA |
| 9-10 janvier 2027 | Correction des anomalies, livraison de la v0.2 | Dev |
| 9-10 janvier 2027 | Retests, non-régression, rapport de campagne et PV de recette | QA |
| 10 janvier 2027 | Décision de mise en service | PO |

Ces dates sont des objectifs. En cas de retard, l'ordre de renoncement est le suivant : d'abord la session exploratoire, puis les cas de priorité Basse, puis ceux de priorité Moyenne. Les cas de priorité Haute ne sont jamais supprimés.

**Rôles :**
- **QA :** conception et exécution des tests, saisie des anomalies, rapports.
- **Dev :** environnement de test, simulation d'AniList, corrections.
- **PO :** validation de ce plan, priorisation des anomalies, décision de mise en service.

## 10. Livrables

| Livrable | Destinataire | Emplacement |
| --- | --- | --- |
| Plan de test (ce document) | PO, dev | `documentation/plan_de_test.md` |
| Cas de tests et matrice de traçabilité | QA, PO | Squash TM |
| Fiches d'anomalie | Dev, PO | Jira |
| Rapport d'avancement | PO | Pendant l'exécution |
| Rapport de campagne | PO, dev | Fin de recette |
| Procès-verbal de recette | PO | Fin de recette, pour la décision de mise en service |
