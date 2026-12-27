# Questions de la QA au PO

Questions soulevées pendant le travail de QA. Le PO y répond ici ; une réponse qui crée ou change une règle fait monter la version de la spec et des exigences.

| # | Date | Origine | Règles | Question | Décision du PO | Report |
| --- | --- | --- | --- | --- | --- | --- |
| Q-01 | 27/12/2026 | US04.feature | RG-05 | Que voit l'utilisateur quand un accès ou une modification est refusé ? | « Page introuvable », pour ne pas révéler que la donnée existe. Rien n'est modifié. | V1.4 RG-05 ; EX-78 |
| Q-02 | 27/12/2026 | US12.feature | RG-19, H5 | Une série longue en diffusion sans nombre d'épisodes (One Piece) n'a aucun épisode cochable et ne peut jamais passer en cours. Proposition : utiliser nextAiringEpisode. | Accepté : les épisodes sortis sont déduits du prochain épisode annoncé et sont cochables. | V1.4 RG-19 ; EX-42 |
| Q-03 | 27/12/2026 | US12.feature | RG-19, H5 | Quand le nombre d'épisodes est inconnu, qu'affiche la fiche ? | Les épisodes sortis (voir Q-02). Si AniList ne donne ni le nombre d'épisodes ni le prochain épisode, aucun épisode n'est affiché. | V1.4 RG-19 ; EX-80 |
| Q-04 | 27/12/2026 | US13.feature | RG-14, RG-20 | Quel libellé la fiche série affiche-t-elle pour une série sans statut ? | « Pas dans ma liste », avec le bouton d'ajout en wishlist (RG-30). | V1.4 RG-14 ; EX-79 |
| Q-05 | 27/12/2026 | US13.feature | RG-22 | Si tous les épisodes sortis sont cochés et que la dernière saison termine ensuite sa diffusion, la série passe-t-elle à terminé automatiquement ? | Oui, au premier rafraîchissement des données AniList (H3), sans action de l'utilisateur. | V1.4 RG-22 ; EX-82 |
| Q-06 | 27/12/2026 | US13.feature | RG-23 | Décocher un épisode d'OAV laisse-t-il la série terminée ? | Oui, confirmé. | V1.4 RG-23 ; EX-83 |
| Q-07 | 27/12/2026 | US13.feature | RG-24 | Une série arrêtée garde-t-elle sa progression ? | Oui, confirmé. | V1.4 RG-24 ; EX-86 |
| Q-08 | 27/12/2026 | US13.feature | RG-24 | L'arrêt manuel est-il interdit depuis les autres statuts ? Que voit l'utilisateur ? | Interdit : l'option n'est proposée que pour une série en cours. | V1.4 RG-24 ; EX-85 |
| Q-09 | 27/12/2026 | US16.feature | RG-29 | Quelles actions mettent à jour la date de dernière modification ? | Accepté : ajout à la liste, cocher, décocher, changement de statut par l'utilisateur. Un passage automatique à terminé ne la change pas. | V1.4 RG-29 ; EX-90, EX-91 |
| Q-10 | 27/12/2026 | US16.feature | RG-27 | Qu'affiche ma liste quand aucun élément ne correspond au filtre ? | Le message « Aucun élément ». | V1.4 RG-27 ; EX-87 |
| Q-11 | 27/12/2026 | US16.feature | RG-28 | Pour une saison en diffusion, y est-il le nombre total d'épisodes ou le nombre d'épisodes sortis ? Et si le total est inconnu ? | Le total annoncé par AniList ; s'il est inconnu, le nombre d'épisodes sortis. | V1.4 RG-28 ; EX-89 |
| Q-12 | 27/12/2026 | US16.feature | H10 | EX-57 n'est pas vérifiable par oui ou non. Ma liste est-elle paginée ? | Bien vu. EX-57 reformulée : un ajout n'est jamais refusé à cause de la taille de la liste. Pas de pagination en V1. | V1.4 H10, RG-27 ; EX-57, EX-88 |
| Q-13 | 27/12/2026 | Revue du PO | RG-21, RG-22 | Une série arrêtée dont on coche le dernier épisode manquant : en cours (RG-21) ou terminé (RG-22) ? | RG-22 l'emporte : terminé. | V1.4 RG-22 ; EX-81 |
| Q-14 | 27/12/2026 | Revue du PO | RG-23 | Une série en cours dont on décoche tous les épisodes change-t-elle de statut ? | Non, elle reste en cours. | V1.4 RG-23 ; EX-84 |
| Q-15 | 27/12/2026 | US13.feature (v2.1) | RG-21, RG-22 | Le texte d'EX-45 (« cocher un épisode d'une série sans statut, en wishlist ou arrêtée la fait passer en cours ») contredit EX-81 quand l'épisode coché est le dernier manquant. Proposition : ajouter à EX-45 « sauf dans le cas d'EX-81 ». | Accepté : EX-45 et RG-21 renvoient désormais à l'exception. En vérifiant, le PO a aussi corrigé EX-81, qui oubliait la condition « aucune saison en diffusion ». Corrections intégrées à la V1.4 et à la v2.1, pas encore publiées. | V1.4 RG-21, RG-22 ; EX-45, EX-81 |
