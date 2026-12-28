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

  @EX-87
  Scenario: Un filtre de ma liste sans résultat affiche « Aucun élément »
    Given j'ai retiré la série "Série A" de ma liste
    When je filtre ma liste sur le statut "arrêté"
    Then le message "Aucun élément" s'affiche

  @EX-89
  Scenario Outline: Pour une saison en diffusion, la progression compte le total annoncé ou, à défaut, les épisodes sortis
    Given ma liste contient aussi la série "<serie>" au statut "en cours", avec une saison en diffusion dont <sortis> épisodes sont sortis et dont le total annoncé est "<total>"
    And 3 épisodes de la saison 1 de "<serie>" sont cochés
    When je consulte ma liste complète
    Then la progression de la série "<serie>" est "<progression>"

    Examples:
      | serie   | sortis | total   | progression | cas                                  |
      | Série D |      8 | 12      |      3 / 12 | total annoncé par AniList            |
      | Série E |      8 | inconnu |       3 / 8 | total inconnu : épisodes sortis      |

  @EX-90
  Scenario Outline: Une action de l'utilisateur met à jour la date de dernière modification
    When <action>
    And je consulte ma liste complète
    Then "<element>" est en tête de ma liste

    Examples:
      | action                                         | element | cas                    |
      | j'ajoute la série "Série H" à ma wishlist      | Série H | ajout à la liste       |
      | je coche l'épisode 4 de la série "Série A"     | Série A | cocher un épisode      |
      | je décoche l'épisode 3 de la série "Série A"   | Série A | décocher un épisode    |
      | je passe le film "Film V" au statut "wishlist" | Film V  | changement de statut   |

  @EX-91
  Scenario: Un passage automatique à terminé ne change pas la date de dernière modification
    Given ma liste contient aussi la série "Série D" au statut "en cours", modifiée le 01/10/2026, avec une saison de 12 épisodes, tous sortis et cochés
    And les données AniList en cache indiquent que la saison 1 de "Série D" a terminé sa diffusion
    # L'affichage de ma liste déclenche le passage automatique à terminé (EX-82).
    When je consulte ma liste complète
    Then le statut de la série "Série D" est "terminé"
    And "Série D" est en dernière position de ma liste

  @EX-57 @EX-88
  Scenario: L'ajout n'est jamais refusé à cause de la taille de ma liste, et ma liste n'est pas paginée
    Given ma liste contient en plus 994 séries, soit 1 000 éléments
    When j'ajoute la série "Série H" à ma wishlist
    Then la série "Série H" est dans ma liste
    And ma liste affiche ses 1 001 éléments sur une seule page

  # « Disparue » : AniList ne renvoie plus la fiche (supprimée ou fusionnée). Voir aussi EX-172 et EX-186.
  @EX-173
  Scenario: Le suivi d'un élément dont la fiche a disparu est conservé et réapparaît si la fiche revient
    Given AniList ne renvoie plus la fiche de la série "Série C"
    When AniList renvoie de nouveau la fiche de la série "Série C"
    And je consulte ma liste complète
    Then la série "Série C" est affichée au statut "en cours"
    And la progression de la série "Série C" est "5 / 12"

  @EX-174
  Scenario Outline: Un épisode coché qu'AniList ne compte plus n'est pas compté dans la progression
    Given ma liste contient aussi la série "Série R" au statut "en cours", avec une saison terminée de 13 épisodes
    And les épisodes <episodes_coches> de la saison 1 de "Série R" sont cochés
    And AniList corrige la saison 1 de "Série R" à 12 épisodes, l'épisode 13 n'existant plus
    When je consulte ma liste complète
    Then la progression de la série "Série R" est "<progression>"

    Examples:
      | episodes_coches | progression | cas                                          |
      | 1 à 6           | 6 / 12      | l'épisode retiré n'était pas coché           |
      | 1 à 5 et 13     | 5 / 12      | l'épisode retiré était coché                 |
      | 1 à 13          | 12 / 12     | tout était coché : x ne dépasse jamais y     |
