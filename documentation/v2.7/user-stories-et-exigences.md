# User stories et exigences — App minimale

| Version | Date | Auteur | Statut |
| --- | --- | --- | --- |
| 2.7 | 27 décembre 2026 | PO (Claude) | Réponses aux questions du dev sur la PWA, la déconnexion et les navigateurs |
| 2.6 | 27 décembre 2026 | PO (Claude) | Réponses aux questions du dev sur ma liste |
| 2.5 | 27 décembre 2026 | PO (Claude) | Réponses aux questions du dev sur le suivi des épisodes et des statuts |
| 2.4 | 27 décembre 2026 | PO (Claude) | Réponses aux questions du dev sur les fiches |
| 2.3 | 27 décembre 2026 | PO (Claude) | Réponses aux questions du dev sur la recherche et les fiches |
| 2.2 | 27 décembre 2026 | PO (Claude) | Réponses aux questions du dev sur le compte, ajout d'ENF-08 |
| 2.1 | 27 décembre 2026 | PO (Claude) | Réponses aux questions de la QA sur les critères d'acceptation |
| 2.0 | 21 décembre 2026 | PO (Claude) | Corrigée après la revue de la v1.0 par la QA (Amine) |

> **Version gelée le 27 décembre 2026 : base de référence de la recette v0.1.** Elle n'est plus modifiée. Les nouvelles décisions du PO vont dans la v2.8. Seule exception : une erreur de ce document qui bloque un test, corrigée par le PO avec l'accord de la QA, et notée ci-dessous.

Référence : expression de besoin V1.10. Les identifiants de la v1.0 sont conservés ; ceux des exigences supprimées ne sont pas réutilisés.

## Périmètre

Ce document couvre l'app minimale : RG-01 à RG-31, RG-38 et ENF-01 à ENF-08. Les favoris (RG-32 à RG-34) et les suggestions (RG-35 à RG-37) sont reportés. Les critères d'acceptation en Gherkin sont rédigés par la QA. Les questions de la QA et les réponses du PO sont tenues dans `documentation/questions-po.md`.

## Conventions

- **US-xx** : user story. **EX-xx** : exigence, vérifiable par oui ou non.
- **Source** : règle de la spec (RG, ENF) ou hypothèse du PO (H).
- **Priorité** : Haute pour les droits d'accès, les calculs et la perte de données ; Moyenne ou Basse pour le reste, selon le risque.

## Compte

### US-01 — Créer un compte

En tant que visiteur, je veux créer un compte, afin d'enregistrer mon suivi d'animes.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-01 | Un visiteur peut créer un compte avec un nom d'utilisateur et un mot de passe. | RG-01 | Haute |
| EX-02 | Un nom d'utilisateur déjà pris est refusé. | RG-01 | Haute |
| EX-92 | L'unicité du nom d'utilisateur ne tient pas compte des majuscules. | RG-01 | Haute |
| EX-03 | Le nom d'utilisateur fait de 3 à 20 caractères. | RG-01 | Moyenne |
| EX-04 | Le nom d'utilisateur ne contient que des lettres, des chiffres et le tiret bas. | RG-01 | Moyenne |
| EX-93 | Les lettres autorisées dans le nom d'utilisateur sont celles de A à Z, sans accent, en majuscule ou en minuscule. | RG-01 | Moyenne |
| EX-94 | Le nom d'utilisateur est affiché tel qu'il a été saisi à l'inscription. | RG-01 | Basse |
| EX-05 | Le mot de passe fait au moins 8 caractères. | RG-02 | Haute |
| EX-06 | Le mot de passe contient au moins une lettre et un chiffre. | RG-02 | Haute |
| EX-98 | Le mot de passe fait au plus 128 caractères. | RG-02 | Moyenne |
| EX-99 | Toute lettre, accentuée ou non, compte comme lettre dans le mot de passe. | RG-02 | Basse |
| EX-100 | Les espaces sont acceptés dans le mot de passe et conservés, y compris en début et en fin. | RG-02 | Moyenne |
| EX-95 | Une fois le compte créé, l'utilisateur est connecté et arrive sur « Ma liste ». | RG-01 | Moyenne |
| EX-96 | Un nom d'utilisateur invalide affiche « Le nom d'utilisateur doit faire de 3 à 20 caractères : lettres, chiffres et tiret bas uniquement. » | RG-01 | Basse |
| EX-97 | Un nom d'utilisateur déjà pris affiche « Ce nom d'utilisateur est déjà pris. » | RG-01 | Basse |
| EX-101 | Un mot de passe trop court, sans lettre ou sans chiffre affiche « Le mot de passe doit faire au moins 8 caractères et contenir au moins une lettre et un chiffre. » | RG-02 | Basse |
| EX-102 | Un mot de passe de plus de 128 caractères affiche « Le mot de passe ne doit pas dépasser 128 caractères. » | RG-02 | Basse |

### US-02 — Se connecter

En tant que visiteur ayant un compte, je veux me connecter, afin de retrouver mes données.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-71 | Un utilisateur qui saisit son nom d'utilisateur et son mot de passe corrects est connecté. | RG-38 | Haute |
| EX-103 | La connexion ne tient pas compte des majuscules du nom d'utilisateur. | RG-38 | Haute |
| EX-07 | En cas d'échec de connexion, le message « Identifiant ou mot de passe incorrect » s'affiche, sans préciser lequel des deux est faux. | RG-03 | Haute |
| EX-09 | Un visiteur non connecté qui ouvre une page autre que l'accueil, l'inscription ou la connexion est redirigé vers la connexion. | RG-04 | Haute |
| EX-104 | Un visiteur non connecté qui ouvre une adresse qui n'existe pas est redirigé vers la connexion. | RG-04 | Moyenne |
| EX-105 | Après la connexion, l'utilisateur arrive sur la page de l'application qu'il avait demandée, sinon sur « Ma liste ». | RG-04 | Moyenne |
| EX-106 | Après la connexion, l'utilisateur n'est jamais renvoyé vers un autre site. | RG-04 | Haute |
| EX-107 | Un utilisateur connecté qui ouvre la connexion ou l'inscription est renvoyé vers « Ma liste ». | RG-04 | Basse |
| EX-108 | Un utilisateur connecté qui ouvre une adresse qui n'existe pas voit « Page introuvable ». | RG-04 | Basse |

### US-03 — Se déconnecter

En tant qu'utilisateur connecté, je veux me déconnecter, afin que personne n'utilise mon compte sur cet appareil.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-10 | L'utilisateur connecté peut se déconnecter à tout moment. | RG-06 | Moyenne |
| EX-109 | Une session dure 30 jours après la connexion. | RG-06 | Moyenne |
| EX-110 | Une session n'expire pas pour inactivité. | RG-06 | Basse |
| EX-111 | Après la déconnexion, l'utilisateur arrive sur l'accueil. | RG-06 | Basse |
| EX-184 | Si la déconnexion échoue, l'utilisateur reste connecté et voit « Déconnexion impossible : vérifiez votre connexion et réessayez. » | RG-06 | Haute |

### US-04 — Protéger mes données

En tant qu'utilisateur, je veux être le seul à accéder à mes données, afin de garder mon suivi privé.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-11 | Un utilisateur ne peut pas consulter les données d'un autre utilisateur. | RG-05 | Haute |
| EX-12 | Un utilisateur ne peut pas modifier les données d'un autre utilisateur. | RG-05 | Haute |
| EX-78 | Une tentative d'accès aux données d'un autre utilisateur affiche « Page introuvable ». | RG-05 | Haute |

## Recherche

### US-05 — Rechercher par nom

En tant qu'utilisateur, je veux rechercher un anime par son nom, afin de le retrouver rapidement.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-13 | La recherche par nom porte sur les titres romaji, anglais et natif. | RG-07, RG-08 | Moyenne |
| EX-14 | La recherche par nom nécessite au moins 2 caractères. | RG-08 | Moyenne |
| EX-115 | Les espaces en début et en fin de saisie ne comptent pas dans les 2 caractères minimum. | RG-08 | Basse |
| EX-116 | Une saisie de moins de 2 caractères affiche « Saisissez au moins 2 caractères. » | RG-08 | Basse |
| EX-117 | La saisie de recherche fait au plus 100 caractères. | RG-08 | Basse |
| EX-145 | La recherche examine au plus les 200 premières fiches renvoyées par AniList ; au-delà, « Page suivante » n'est plus proposée. | RG-08 | Basse |
| EX-72 | Un titre correspond à la recherche s'il contient le texte saisi, sans tenir compte des majuscules ni des accents. | RG-08 | Moyenne |

### US-06 — Rechercher par genre et par année

En tant qu'utilisateur, je veux rechercher par genre et filtrer par année, afin de découvrir des animes qui me correspondent.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-15 | L'utilisateur peut rechercher par genre. | RG-07 | Moyenne |
| EX-16 | La recherche par genre propose la liste fixe des genres AniList. | H7 | Basse |
| EX-122 | Les genres sont proposés en français. | H7 | Basse |
| EX-123 | La liste des genres ne propose pas « Hentai ». | H7 | Moyenne |
| EX-17 | Un filtre année optionnel s'applique à la recherche par nom comme à la recherche par genre. | RG-07 | Moyenne |
| EX-118 | Le filtre année accepte une année de 4 chiffres, de 1900 à l'année en cours plus 5. | RG-07 | Moyenne |
| EX-119 | Une année hors de ces limites affiche « Année invalide. » | RG-07 | Basse |
| EX-18 | Le filtre année retient une série si l'une de ses saisons a démarré cette année-là. | H6 | Moyenne |
| EX-120 | Le filtre année retient un film d'après son année de début. | H6 | Moyenne |
| EX-121 | Un OAV ou un spécial ne suffit pas à faire correspondre sa série au filtre année. | H6 | Basse |
| EX-19 | Les fiches AniList marquées « adulte » n'apparaissent pas dans le catalogue. | H2 | Moyenne |

### US-07 — Lire les résultats

En tant qu'utilisateur, je veux des résultats clairs et sans doublon, afin de choisir la bonne fiche.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-20 | Les résultats affichent une seule entrée par série. | RG-09 | Moyenne |
| EX-124 | Une série apparaît dans les résultats dès qu'une de ses fiches correspond à la recherche. | RG-09 | Moyenne |
| EX-21 | Chaque film a sa propre entrée dans les résultats. | RG-09 | Moyenne |
| EX-22 | Chaque résultat affiche le titre, l'image, le type (série ou film) et l'année de début. | RG-10 | Moyenne |
| EX-125 | Le titre affiché est le titre anglais, sinon le titre romaji, sinon le titre natif. | RG-10 | Basse |
| EX-126 | Pour une série, le résultat affiche le titre, l'image et l'année de sa première saison. | RG-10 | Moyenne |
| EX-127 | Une année de début inconnue s'affiche « Année inconnue ». | RG-10 | Basse |
| EX-23 | Les résultats sont paginés par 20. | RG-11 | Basse |
| EX-128 | Les résultats d'une recherche par nom suivent l'ordre de pertinence d'AniList. | RG-11 | Basse |
| EX-129 | Les résultats d'une recherche par genre sont triés par popularité décroissante. | RG-11 | Basse |
| EX-130 | La pagination propose « Page précédente » et « Page suivante » et indique « Page N ». | RG-11 | Basse |
| EX-24 | Sans résultat, le message « Aucun résultat » s'affiche. | RG-11 | Basse |

## Fiches

### US-08 — Consulter une fiche série

En tant qu'utilisateur, je veux voir toutes les saisons d'une série sur une seule fiche, afin de la suivre comme un tout.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-25 | Une série regroupe les saisons reliées entre elles par une relation suite ou préquelle, ainsi que leurs OAV et spéciaux. | RG-12 | Haute |
| EX-131 | Deux saisons reliées par l'intermédiaire d'un film, d'un OAV ou d'un spécial font partie de la même série. | RG-12 | Haute |
| EX-132 | Une fiche de format TV_SHORT est traitée comme une saison. | RG-12 | Moyenne |
| EX-135 | Avec deux fiches intermédiaires ou plus entre deux saisons, ces saisons forment deux séries. | RG-12 | Moyenne |
| EX-26 | Un OAV ou un spécial est rattaché à une série s'il a une relation AniList, de n'importe quel type sauf spin-off, avec l'une de ses saisons, ou avec un OAV ou un spécial déjà rattaché à cette série. | H1 | Moyenne |
| EX-133 | Un OAV ou un spécial relié à deux séries rejoint celle de la saison reliée la plus ancienne. | H1 | Basse |
| EX-77 | Un OAV ou un spécial qui n'est relié à aucune saison, ni directement ni par d'autres OAV ou spéciaux, forme sa propre série, et ses épisodes comptent comme ceux d'une saison. | H11 | Moyenne |
| EX-27 | Une fiche reliée par une relation spin-off forme sa propre série. | RG-13 | Moyenne |
| EX-136 | Une relation spin-off ne rattache jamais un OAV ou un spécial à une série. | RG-13 | Moyenne |
| EX-28 | La fiche série affiche un lien vers chaque spin-off relié. | RG-13 | Basse |
| EX-137 | Le lien vers un spin-off affiche son titre et son année. | RG-13 | Basse |
| EX-138 | Le lien vers un spin-off qui n'est pas la première saison de sa série mène à la fiche de cette série. | RG-13 | Basse |
| EX-29 | La fiche série affiche le titre, l'image, le synopsis, les genres et le statut de l'utilisateur. | RG-14 | Moyenne |
| EX-139 | La fiche série affiche les genres de toutes ses saisons, sans doublon, première saison d'abord. | RG-14 | Basse |
| EX-140 | Les genres des OAV et spéciaux ne s'ajoutent pas à ceux de la fiche série, sauf pour une série formée d'OAV ou de spéciaux. | RG-14 | Basse |
| EX-141 | Le synopsis de la fiche série est celui de sa première saison. | RG-14 | Basse |
| EX-79 | Pour une série sans statut, la fiche série affiche « Pas dans ma liste ». | RG-14 | Basse |
| EX-30 | La fiche série affiche les saisons, puis les OAV et spéciaux, par ordre de diffusion. | RG-14 | Moyenne |
| EX-73 | Les épisodes de chaque saison, OAV ou spécial s'affichent sur la fiche série. | RG-14 | Haute |
| EX-31 | Les films reliés à la série ne font pas partie de la série. | RG-15 | Moyenne |
| EX-32 | La fiche série affiche un lien vers chaque film relié. | RG-15 | Basse |
| EX-142 | Le lien vers un film relié affiche son titre et son année. | RG-15 | Basse |

### US-09 — Consulter une fiche film

En tant qu'utilisateur, je veux consulter la fiche d'un film, afin de décider si je veux le voir.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-33 | La fiche film affiche le titre, l'image, le synopsis, les genres, la durée et le statut de l'utilisateur. | RG-16 | Moyenne |
| EX-34 | La fiche film affiche un lien vers chaque série reliée, s'il y en a. | RG-16 | Basse |
| EX-143 | Sur la fiche film, le lien vers une série affiche le titre et l'année de sa première saison, et chaque série n'apparaît qu'une fois. | RG-16 | Basse |
| EX-144 | La fiche d'un film hors liste affiche « Pas dans ma liste ». | RG-16 | Basse |

## Suivi des épisodes

### US-10 — Cocher mes épisodes

En tant qu'utilisateur, je veux cocher les épisodes que j'ai vus, afin de savoir où j'en suis.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-36 | Les épisodes de chaque saison, OAV ou spécial sont numérotés de 1 à N. | RG-17 | Moyenne |
| EX-37 | L'utilisateur peut cocher les épisodes dans n'importe quel ordre. | RG-18 | Haute |
| EX-38 | L'utilisateur peut décocher les épisodes dans n'importe quel ordre. | RG-18 | Haute |

### US-12 — Suivre une saison en diffusion

En tant qu'utilisateur, je veux distinguer les épisodes sortis des épisodes à venir, afin de ne cocher que ce que j'ai pu voir.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-40 | Pour une saison en diffusion, les épisodes sortis sont cochables. | RG-19 | Haute |
| EX-41 | Pour une saison en diffusion, les épisodes non sortis sont affichés mais désactivés. | RG-19 | Moyenne |
| EX-42 | Pour une saison en diffusion dont AniList ne donne pas le nombre d'épisodes, les épisodes sortis, déduits du prochain épisode annoncé, sont cochables. | RG-19 | Moyenne |
| EX-80 | Une saison dont AniList ne donne ni le nombre d'épisodes ni le prochain épisode annoncé n'affiche aucun épisode. | RG-19 | Moyenne |
| EX-146 | Une saison en diffusion sans prochain épisode annoncé a tous ses épisodes connus cochables. | RG-19 | Moyenne |
| EX-147 | Un épisode annoncé dont l'heure de diffusion est passée compte comme sorti. | RG-19 | Moyenne |
| EX-148 | Quand le nombre d'épisodes est inconnu, la fiche affiche les épisodes sortis puis le prochain épisode annoncé, désactivé. | RG-19 | Moyenne |
| EX-149 | Une saison pas encore diffusée affiche ses épisodes, tous désactivés. | RG-19 | Basse |
| EX-150 | Cocher un épisode non sorti est refusé avec le message « Cet épisode n'est pas encore sorti. » | RG-19 | Moyenne |

## Statuts

### US-13 — Suivre le statut d'une série

En tant qu'utilisateur, je veux que le statut d'une série suive ma progression, afin de ne pas le mettre à jour à la main.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-43 | Une série dans ma liste a l'un des statuts suivants : wishlist, en cours, terminé, arrêté. | RG-20 | Haute |
| EX-44 | Une série sans statut n'est pas dans ma liste. | RG-20 | Moyenne |
| EX-45 | Quand l'utilisateur coche un épisode d'une série sans statut, en wishlist ou arrêtée, la série passe en cours, sauf si cet épisode complète la série (EX-81). | RG-21 | Haute |
| EX-151 | Cocher un épisode d'OAV ou de spécial d'une série sans statut, en wishlist ou arrêtée la fait passer en cours. | RG-21 | Haute |
| EX-152 | Aucun bouton « Reprendre » n'est proposé pour une série arrêtée. | RG-21 | Basse |
| EX-46 | Quand tous les épisodes des saisons de la série sont cochés et qu'aucune de ses saisons n'est en diffusion, la série passe à terminé. | RG-22 | Haute |
| EX-81 | Une série sans statut, en wishlist ou arrêtée dont l'utilisateur coche le dernier épisode manquant de ses saisons, alors qu'aucune n'est en diffusion, passe directement à terminé. | RG-22 | Haute |
| EX-82 | Une série en cours dont tous les épisodes des saisons sont cochés passe à terminé quand l'utilisateur affiche sa fiche ou ma liste, si les données AniList en cache indiquent que sa dernière saison a terminé sa diffusion. | RG-22 | Haute |
| EX-153 | Une série en wishlist ou arrêtée garde son statut à l'affichage, même si tous ses épisodes sont cochés. | RG-22 | Moyenne |
| EX-154 | Une série ne passe pas à terminé tant qu'une de ses saisons a un nombre d'épisodes inconnu. | RG-22 | Haute |
| EX-155 | Une série ne passe pas à terminé tant qu'une de ses saisons n'est pas encore sortie. | RG-22 | Haute |
| EX-47 | Les épisodes des OAV et spéciaux ne comptent pas pour passer une série à terminé. | RG-22 | Haute |
| EX-74 | Quand l'utilisateur décoche un épisode d'une saison d'une série terminée, la série repasse en cours. | RG-23 | Haute |
| EX-83 | Décocher un épisode d'OAV ou de spécial ne change pas le statut de la série. | RG-23 | Haute |
| EX-84 | Une série en cours reste en cours quand l'utilisateur décoche tous ses épisodes. | RG-23 | Moyenne |
| EX-156 | Cocher un épisode d'une série terminée ne change pas son statut. | RG-23 | Moyenne |
| EX-157 | Une série terminée reste terminée quand AniList lui ajoute une nouvelle saison. | RG-23 | Moyenne |
| EX-48 | L'utilisateur peut passer manuellement une série en cours à arrêté. | RG-24 | Moyenne |
| EX-85 | L'arrêt manuel n'est proposé que pour une série en cours. | RG-24 | Moyenne |
| EX-86 | Une série arrêtée conserve ses épisodes cochés. | RG-24 | Haute |
| EX-158 | Une demande d'arrêt d'une série qui n'est pas en cours est refusée avec le message « Seule une série en cours peut être arrêtée. » | RG-24 | Basse |

### US-14 — Retirer une série

En tant qu'utilisateur, je veux retirer une série de ma liste, afin de ne garder que ce qui m'intéresse.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-49 | Le retrait d'une série de ma liste demande une confirmation. | RG-25 | Haute |
| EX-50 | Après confirmation du retrait, le statut de la série est supprimé. | RG-25 | Haute |
| EX-75 | Après confirmation du retrait, les épisodes cochés de la série sont supprimés. | RG-25 | Haute |
| EX-159 | La confirmation du retrait affiche « Retirer « titre » de ma liste ? Son statut et ses épisodes cochés seront supprimés. », avec les boutons « Retirer » et « Annuler ». | RG-25 | Basse |

### US-15 — Suivre le statut d'un film

En tant qu'utilisateur, je veux indiquer si j'ai vu un film ou si je veux le voir, afin de m'en souvenir.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-51 | Un film est en wishlist, vu ou hors liste. | RG-26 | Haute |
| EX-52 | L'utilisateur change manuellement le statut d'un film. | RG-26 | Moyenne |
| EX-160 | Passer un film hors liste ne demande pas de confirmation. | RG-26 | Basse |

## Ma liste

### US-16 — Consulter ma liste

En tant qu'utilisateur, je veux voir ma liste et ma progression, afin de reprendre là où je me suis arrêté.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-53 | Ma liste affiche les séries et les films ayant un statut. | RG-27 | Haute |
| EX-54 | Ma liste est filtrable par statut : wishlist, en cours, terminé ou arrêté pour une série ; wishlist ou vu pour un film. | RG-27 | Moyenne |
| EX-87 | Un filtre de ma liste sans résultat affiche le message « Aucun élément ». | RG-27 | Basse |
| EX-88 | Ma liste n'est pas paginée. | RG-27 | Basse |
| EX-164 | Ma liste propose les filtres Tout, Wishlist, En cours, Terminé, Arrêté et Vu. | RG-27 | Moyenne |
| EX-165 | Le filtre Wishlist affiche les séries et les films en wishlist ; Vu, les films seulement ; En cours, Terminé et Arrêté, les séries seulement. | RG-27 | Moyenne |
| EX-166 | Le filtre choisi figure dans l'adresse de la page. | RG-27 | Basse |
| EX-167 | Un filtre inconnu dans l'adresse affiche toute la liste. | RG-27 | Basse |
| EX-168 | Chaque élément de ma liste affiche son image, son titre, son type, son année de début et son statut. | RG-27 | Moyenne |
| EX-169 | Le titre d'un élément de ma liste mène à sa fiche. | RG-27 | Basse |
| EX-170 | Le nombre d'éléments affichés est indiqué au-dessus de ma liste. | RG-27 | Basse |
| EX-171 | Une liste vide sans filtre affiche « Aucun élément » et un lien « Rechercher un anime ». | RG-27 | Basse |
| EX-172 | Un élément dont la fiche a disparu du catalogue AniList n'est plus affiché dans ma liste. | RG-27 | Moyenne |
| EX-173 | Le suivi d'un élément dont la fiche a disparu est conservé et réapparaît si la fiche revient. | RG-27 | Haute |
| EX-186 | La fiche d'un élément supprimé du catalogue AniList affiche « Page introuvable ». | RG-27 | Basse |
| EX-55 | Pour chaque série, ma liste affiche la progression sous la forme « x / y épisodes vus ». | RG-28 | Haute |
| EX-76 | La progression ne compte que les épisodes des saisons, pas ceux des OAV et spéciaux. | RG-28 | Haute |
| EX-89 | Pour une saison en diffusion, la progression compte le nombre total d'épisodes annoncé par AniList ou, s'il est inconnu, le nombre d'épisodes sortis. | RG-28 | Haute |
| EX-161 | La progression affichée sur la fiche série suit le même calcul que ma liste : le prochain épisode annoncé n'est pas compté. | RG-28 | Moyenne |
| EX-174 | Un épisode coché qu'AniList ne compte plus n'est pas compté dans la progression : x ne dépasse jamais y. | RG-28 | Haute |
| EX-56 | Ma liste est triée par date de dernière modification, de la plus récente à la plus ancienne. | RG-29 | Basse |
| EX-90 | La date de dernière modification d'un élément change quand l'utilisateur l'ajoute à sa liste, coche ou décoche un de ses épisodes, ou change son statut. | RG-29 | Moyenne |
| EX-91 | Un passage automatique à terminé ne change pas la date de dernière modification. | RG-29 | Basse |
| EX-162 | Cocher un épisode déjà coché ne change ni l'épisode ni la date de dernière modification. | RG-29 | Moyenne |
| EX-175 | Deux éléments modifiés au même instant sont affichés séries d'abord, puis par identifiant AniList. | RG-29 | Basse |
| EX-57 | L'ajout d'un élément à ma liste n'est jamais refusé à cause du nombre d'éléments qu'elle contient. | H10 | Basse |

### US-17 — Gérer ma wishlist

En tant qu'utilisateur, je veux mettre de côté des animes à voir, afin de ne pas les oublier.

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-58 | L'utilisateur peut ajouter en wishlist une série sans statut, depuis sa fiche ou depuis les résultats de recherche. | RG-30 | Moyenne |
| EX-59 | L'utilisateur peut ajouter en wishlist un film hors liste, depuis sa fiche ou depuis les résultats de recherche. | RG-30 | Moyenne |
| EX-163 | L'ajout en wishlist d'une série qui a déjà un statut est refusé avec le message « Cette série est déjà dans votre liste. » | RG-30 | Basse |
| EX-176 | Un résultat de recherche déjà dans ma liste affiche « Dans ma liste : statut » à la place du bouton « Ajouter à ma wishlist ». | RG-30 | Basse |
| EX-60 | La wishlist est la vue de ma liste filtrée sur le statut wishlist. | RG-31 | Basse |
| EX-177 | Un lien « Wishlist » dans l'en-tête mène à ma liste filtrée sur la wishlist, intitulée « Ma wishlist ». | RG-31 | Basse |

## Exigences non fonctionnelles

| ID | Exigence | Source | Priorité |
| --- | --- | --- | --- |
| EX-61 | L'application s'utilise dans un navigateur, sur téléphone et sur ordinateur, sans application à installer. | ENF-01 | Moyenne |
| EX-62 | Toutes les pages sont utilisables sans défilement horizontal pour une largeur d'écran de 360 à 1920 pixels. | ENF-02 | Moyenne |
| EX-185 | Sur téléphone, les liens de l'en-tête, les boutons, les filtres, les cases d'épisodes et le choix du statut d'un film font au moins 44 pixels de haut. | ENF-02 | Basse |
| EX-63 | L'application fonctionne sur les dernières versions de Chrome, Firefox et Edge sur ordinateur, de Chrome sur Android et de Safari sur iOS. | ENF-03 | Moyenne |
| EX-64 | L'application peut être ajoutée à l'écran d'accueil d'un téléphone (PWA). | ENF-04 | Basse |
| EX-178 | Installée, l'application s'appelle « Anime tracker ». | ENF-04 | Basse |
| EX-179 | Installée, l'application s'ouvre en plein écran, sans barre d'adresse. | ENF-04 | Basse |
| EX-180 | Installée, l'application s'ouvre sur « Ma liste », ou sur la connexion si l'utilisateur n'est pas connecté. | ENF-04 | Basse |
| EX-181 | Hors ligne, l'application affiche « Vous êtes hors ligne. L'application a besoin d'Internet pour afficher et enregistrer votre suivi. » | ENF-04 | Moyenne |
| EX-182 | Aucune donnée de l'utilisateur n'est gardée sur l'appareil pour être consultée hors ligne. | ENF-04 | Moyenne |
| EX-183 | Quand le réseau revient, l'utilisateur retrouve la page demandée. | ENF-04 | Basse |
| EX-65 | Si AniList ne répond pas ou refuse une requête, l'application affiche les données en cache si elles existent. | ENF-05 | Moyenne |
| EX-134 | Aucun avertissement n'indique que les données affichées viennent du cache. | ENF-05 | Basse |
| EX-66 | Si AniList ne répond pas ou refuse une requête et qu'aucune donnée n'est en cache, le message « Catalogue momentanément indisponible, réessayez dans une minute » s'affiche. | ENF-05 | Moyenne |
| EX-67 | Les données de l'utilisateur restent consultables quand AniList est indisponible. | ENF-05 | Haute |
| EX-68 | Les données AniList sont mises en cache dans la base de l'application et rafraîchies quand elles ont plus de 24 heures. | H3 | Moyenne |
| EX-69 | Les mots de passe sont stockés hachés, jamais en clair. | ENF-06 | Haute |
| EX-70 | L'application n'est accessible qu'en HTTPS. | ENF-07 | Haute |
| EX-112 | Après 10 échecs de connexion en 15 minutes depuis une même adresse IP, la connexion est refusée avec le message « Trop de tentatives. Réessayez dans quelques minutes. » jusqu'à la fin de la fenêtre de 15 minutes. | ENF-08 | Haute |
| EX-113 | Les connexions réussies ne comptent pas dans la limite de tentatives. | ENF-08 | Moyenne |
| EX-114 | Au-delà de 20 inscriptions en une heure depuis une même adresse IP, l'inscription est refusée avec le message « Trop de tentatives. Réessayez dans quelques minutes. » | ENF-08 | Moyenne |

## Couverture des règles

| Règles | User story | Exigences |
| --- | --- | --- |
| RG-01, RG-02 | US-01 | EX-01 à EX-06, EX-92 à EX-102 |
| RG-03, RG-04, RG-38 | US-02 | EX-07, EX-09, EX-71, EX-103 à EX-108 |
| RG-05 | US-04 | EX-11, EX-12, EX-78 |
| RG-06 | US-03 | EX-10, EX-109 à EX-111, EX-184 |
| RG-07, RG-08 | US-05, US-06 | EX-13 à EX-19, EX-72, EX-115 à EX-123, EX-145 |
| RG-09 à RG-11 | US-07 | EX-20 à EX-24, EX-124 à EX-130 |
| RG-12 à RG-15 | US-08 | EX-25 à EX-32, EX-73, EX-77, EX-79, EX-131 à EX-133, EX-135 à EX-142 |
| RG-16 | US-09 | EX-33, EX-34, EX-143, EX-144 |
| RG-17, RG-18 | US-10 | EX-36 à EX-38 |
| RG-19 | US-12 | EX-40 à EX-42, EX-80, EX-146 à EX-150 |
| RG-20 à RG-24 | US-13 | EX-43 à EX-48, EX-74, EX-81 à EX-86, EX-151 à EX-158 |
| RG-25 | US-14 | EX-49, EX-50, EX-75, EX-159 |
| RG-26 | US-15 | EX-51, EX-52, EX-160 |
| RG-27 à RG-29 | US-16 | EX-53 à EX-57, EX-76, EX-87 à EX-91, EX-161, EX-162, EX-164 à EX-175, EX-186 |
| RG-30, RG-31 | US-17 | EX-58 à EX-60, EX-163, EX-176, EX-177 |
| ENF-01 à ENF-08 | — | EX-61 à EX-70, EX-112 à EX-114, EX-134, EX-178 à EX-183, EX-185 |

## Corrections après le gel

Aucune.

## Changements depuis la v2.6

- **Ajoutées :** EX-178 à EX-186 (PWA, déconnexion, éléments à toucher, fiche supprimée).

## Changements de la v2.6 par rapport à la v2.5

- **Ajoutées :** EX-164 à EX-177 (ma liste, wishlist).

## Changements de la v2.5 par rapport à la v2.4

- **Corrigée :** EX-82.
- **Ajoutées :** EX-146 à EX-163 (suivi des épisodes et statuts).

## Changements de la v2.4 par rapport à la v2.3

- **Corrigée :** EX-26.
- **Ajoutées :** EX-135 à EX-145 (fiches, plafond de la recherche).

## Changements de la v2.3 par rapport à la v2.2

- **Corrigées :** EX-26, EX-72, EX-77.
- **Ajoutées :** EX-115 à EX-134 (recherche, regroupement en séries, cache).

## Changements de la v2.2 par rapport à la v2.1

- **Ajoutées :** EX-92 à EX-114 (compte et ENF-08).

## Changements de la v2.1 par rapport à la v2.0

- **Corrigées :** EX-42, EX-45, EX-57.
- **Ajoutées :** EX-78 à EX-91.

## Changements de la v2.0 par rapport à la v1.0

- **Corrigées :** EX-03, EX-07, EX-11, EX-12, EX-18, EX-33, EX-34, EX-41, EX-45 à EX-48, EX-54, EX-56, EX-62.
- **Ajoutées :** EX-71 à EX-77.
- **Supprimées :** US-11, EX-08, EX-35, EX-39.
