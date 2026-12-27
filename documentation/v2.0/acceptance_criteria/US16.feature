@US-16
Feature: Consulter ma liste
  En tant qu'utilisateur, je veux voir ma liste et ma progression, afin de reprendre là où je me suis arrêté.

  Background:
    Given je suis connecté avec le compte "compteA"
    And ma liste contient :
      | titre   | type  | statut   | épisodes cochés | épisodes au total | OAV : cochés / total | dernière modification |
      | Série W | série | wishlist |               0 |                12 | -                    |            01/12/2026 |
      | Série C | série | en cours |               5 |                12 |                2 / 2 |            20/12/2026 |
      | Série T | série | terminé  |              12 |                12 | -                    |            15/11/2026 |
      | Série A | série | arrêté   |               3 |                24 | -                    |            05/10/2026 |
      | Film W  | film  | wishlist | -               | -                 | -                    |            10/12/2026 |
      | Film V  | film  | vu       | -               | -                 | -                    |            30/11/2026 |
    And la série "Série H" n'a pas de statut
  # Question PO : aucune exigence ne dit quelles actions mettent à jour la « date de dernière modification »
  # utilisée par EX-56. Proposition : ajouter à l'US-10 / US-13 une EX du type « cocher, décocher un épisode
  # ou changer le statut met à jour la date de dernière modification de la série ».
  # En attendant, ce scénario ne vérifie que le tri sur des dates données, pas leur mise à jour.

  @EX-53 @EX-56
  Scenario: Ma liste affiche les séries et les films ayant un statut, du plus récemment modifié au plus ancien
    When je consulte ma liste complète
    Then ma liste affiche dans cet ordre :
      | titre   | type  | statut   |
      | Série C | série | en cours |
      | Film W  | film  | wishlist |
      | Série W | série | wishlist |
      | Film V  | film  | vu       |
      | Série T | série | terminé  |
      | Série A | série | arrêté   |
    And la série "Série H" n'est pas affichée
  # Question PO : qu'affiche ma liste quand aucun élément ne correspond au filtre (message, liste vide) ?

  @EX-54
  Scenario Outline: Ma liste est filtrable par statut
    When je filtre ma liste sur le statut "<statut>"
    Then ma liste affiche uniquement <elements>

    Examples:
      | statut   | elements              | cas                                    |
      | wishlist | "Série W" et "Film W" | seul filtre commun aux séries et films |
      | en cours | "Série C"             | filtre propre aux séries               |
      | terminé  | "Série T"             | filtre propre aux séries               |
      | arrêté   | "Série A"             | filtre propre aux séries               |
      | vu       | "Film V"              | filtre propre aux films                |
  # Question PO : pour une saison en diffusion, y est-il le nombre total d'épisodes ou le nombre d'épisodes sortis ?
  # Et quelle progression afficher pour une série dont AniList ne donne pas le nombre d'épisodes (cf. EX-42) ?

  @EX-55
  Scenario Outline: Ma liste affiche la progression de chaque série
    When je consulte ma liste complète
    Then la progression de la série "<serie>" est "<progression>"

    Examples: Progression des saisons
      | serie   | progression | cas                   |
      | Série W |      0 / 12 | aucun épisode vu      |
      | Série T |     12 / 12 | tous les épisodes vus |

    @EX-76
    Examples: Les OAV ne comptent pas
      | serie   | progression | cas                                        |
      | Série C |      5 / 12 | 5 épisodes de saison et un OAV de 2 cochés |
  # Question PO : EX-57 n'est pas vérifiable par oui ou non, contrairement à la convention du document.
  # Proposition : fixer un volume minimal et un temps d'affichage maximal (ex. 5 000 éléments, moins de 2 s).
  # Autre question : ma liste est-elle paginée au-delà d'un certain nombre d'éléments ?
  # En attendant, EX-57 n'est couverte par aucun scénario.
  # Ce Rule doit rester en fin de fichier : les scénarios placés après lui en feraient partie.

  @EX-57
  Rule: Ma liste n'a pas de taille maximale
