@US-13
Feature: Suivre le statut d'une série
  En tant qu'utilisateur, je veux que le statut d'une série suive ma progression, afin de ne pas le mettre à jour à la main

  Background:
    Given je suis connecté avec le compte "compte1"
    # EX-43 est une règle de définition : elle est vérifiée au travers des scénarios de transition
    # (chaque transition aboutit à l'un des quatre statuts).

  @EX-43
  Rule: Une série dans ma liste a l'un des statuts suivants : wishlist, en cours, terminé, arrêté
        # Question PO (EX-44) : quel libellé la fiche série affiche-t-elle pour une série sans statut ? (cf. EX-29)

    @EX-44
    Scenario: Une série sans statut n'est pas dans ma liste
      Given la série "Série suivie" est en cours
      And la série "Série non suivie" n'a pas de statut
      When je consulte ma liste complète
      Then la série "Série suivie" est dans ma liste
      And la série "Série non suivie" n'est pas dans ma liste

    @EX-45
    Scenario Outline: Quand l'utilisateur coche un épisode d'une série sans statut, en wishlist ou arrêtée, la série passe en cours
      Given la série "<serie>" est au statut "<status>", avec <nbcoches> épisodes cochés sur 12 épisodes disponibles
      When je coche l'épisode <episode> de la serie "<serie>" sur la fiche
      Then le statut de la série "<serie>" passe à "en cours"

      Examples:
        | serie         | status      | nbcoches | episode | cas                             |
        | New Serie     | sans statut |        0 |       1 | série sans statut vers en cours |
        | Wish Serie    | wishlist    |        0 |       1 | série en wishlist vers en cours |
        | Stopped Serie | arrêté      |        8 |       9 | série en arrêté vers en cours   |
    # Question PO : si tous les épisodes sortis sont cochés et que la dernière saison termine ensuite
    # sa diffusion, la série passe-t-elle à terminé automatiquement, ou seulement quand l'utilisateur coche un épisode ?

    @EX-46
    Scenario Outline: Quand tous les épisodes des saisons de la série sont cochés et qu'aucune de ses saisons n'est en diffusion, la série passe à terminé
      Given la série "Série test" est au statut "en cours" et a 2 saisons de 12 épisodes
      And la saison 1 de "Série test" est terminée et ses 12 épisodes sont cochés
      And la saison 2 de "Série test" est <etat_saison_2> avec <sortis> épisodes sortis, dont <coches> cochés
      When je coche l'épisode <episode> de la saison 2 de "Série test"
      Then le statut de la série "Série test" est "<statut>"

      Examples:
        | etat_saison_2 | sortis | coches | episode | statut   | cas                                                      |
        | terminée      |     12 |     11 |      12 | terminé  | tous les épisodes cochés, aucune saison en diffusion     |
        | terminée      |     12 |     10 |      11 | en cours | il reste un épisode à cocher                             |
        | en diffusion  |      8 |      7 |       8 | en cours | tous les épisodes sortis cochés, une saison en diffusion |

    @EX-47
    Scenario: Un OAV non coché n'empêche pas une série de passer à terminé
      Given la série "Série test" est au statut "en cours" et a 1 saison terminée de 12 épisodes et 1 OAV de 1 épisode
      And 11 épisodes de la saison 1 de "Série test" sont cochés
      And l'épisode de l'OAV de "Série test" n'est pas coché
      When je coche l'épisode 12 de la saison 1 de "Série test"
      Then le statut de la série "Série test" est "terminé"

    @EX-47
    Scenario: Cocher un OAV ne compte pas pour passer une série à terminé
      Given la série "Série test" est au statut "en cours" et a 1 saison terminée de 12 épisodes et 1 OAV de 1 épisode
      And 11 épisodes de la saison 1 de "Série test" sont cochés
      And l'épisode de l'OAV de "Série test" n'est pas coché
      When je coche l'épisode de l'OAV de "Série test"
      Then le statut de la série "Série test" est "en cours"

    @EX-74
    Scenario: Décocher un épisode d'une saison fait repasser une série terminée en cours
      Given la série "Série test" est au statut "terminé" et a 1 saison terminée de 12 épisodes et 1 OAV de 1 épisode
      And 12 épisodes de la saison 1 de "Série test" sont cochés
      And l'épisode de l'OAV de "Série test" est coché
      When je décoche l'épisode 5 de la saison 1 de "Série test"
      Then le statut de la série "Série test" est "en cours"

    # Question PO : EX-74 ne parle que des épisodes des saisons. On en déduit, par cohérence avec EX-47,
    # que décocher un épisode d'OAV laisse la série terminée. À confirmer.
    @EX-74 @EX-47
    Scenario: Décocher un OAV ne fait pas repasser une série terminée en cours
      Given la série "Série test" est au statut "terminé" et a 1 saison terminée de 12 épisodes et 1 OAV de 1 épisode
      And 12 épisodes de la saison 1 de "Série test" sont cochés
      And l'épisode de l'OAV de "Série test" est coché
      When je décoche l'épisode de l'OAV de "Série test"
      Then le statut de la série "Série test" est "terminé"

    @EX-48
    Scenario: Passer manuellement une série en cours à arrêté
      Given la série "Série test" est au statut "en cours" et a 1 saison terminée de 12 épisodes
      And 5 épisodes de la saison 1 de "Série test" sont cochés
      When je passe manuellement la série "Série test" au statut "arrêté"
      Then le statut de la série "Série test" est "arrêté"
      # Déduction d'EX-45 (une série arrêtée garde sa progression) : à confirmer avec le PO.
      And 5 épisodes de la saison 1 de "Série test" sont cochés

    # Question PO : EX-48 n'autorise l'arrêt manuel que depuis « en cours ». Est-il bien interdit
    # depuis les autres statuts ? Que voit l'utilisateur : bouton absent, désactivé, message d'erreur ?
    @EX-48
    Scenario Outline: L'arrêt manuel n'est possible que pour une série en cours
      Given la série "Série test" est au statut "<statut>"
      When j'ouvre la fiche de la série "Série test"
      Then l'arrêt manuel de la série "Série test" n'est pas proposé

      Examples:
        | statut   | cas                         |
        | wishlist | série pas encore commencée  |
        | terminé  | série déjà terminée         |
