@US-13
Feature: Suivre le statut d'une série
  En tant qu'utilisateur, je veux que le statut d'une série suive ma progression, afin de ne pas le mettre à jour à la main

  Background:
    Given je suis connecté avec le compte "compte1"
    # EX-43 est une règle de définition : elle est vérifiée au travers des scénarios de transition
    # (chaque transition aboutit à l'un des quatre statuts).

  @EX-43
  Rule: Une série dans ma liste a l'un des statuts suivants : wishlist, en cours, terminé, arrêté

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
      When je coche l'épisode <episode> de la série "<serie>" sur la fiche
      Then le statut de la série "<serie>" passe à "en cours"

      Examples:
        | serie         | status      | nbcoches | episode | cas                             |
        | New Serie     | sans statut |        0 |       1 | série sans statut vers en cours |
        | Wish Serie    | wishlist    |        0 |       1 | série en wishlist vers en cours |
        | Stopped Serie | arrêté      |        8 |       9 | série en arrêté vers en cours   |

    # Exception à EX-45 : cocher le dernier épisode manquant fait passer directement à terminé (voir Q-13).
    @EX-81
    Scenario Outline: Une série sans statut, en wishlist ou arrêtée dont je coche le dernier épisode manquant, alors qu'aucune saison n'est en diffusion, passe directement à terminé
      Given la série "<serie>" est au statut "<status>" et a 1 saison <etat_saison> de <total> épisodes, dont <sortis> sortis
      And <nbcoches> épisodes de la saison 1 de "<serie>" sont cochés
      When je coche l'épisode <episode> de la saison 1 de "<serie>"
      Then le statut de la série "<serie>" est "<statut>"

      # Une série sans statut ou en wishlist n'a aucun épisode coché : on prend une saison d'un seul épisode.
      Examples: Dernier épisode manquant, aucune saison en diffusion
        | serie         | status      | etat_saison | total | sortis | nbcoches | episode | statut  | cas                                     |
        | New Serie     | sans statut | terminée    |     1 |      1 |        0 |       1 | terminé | sans statut, seul épisode coché         |
        | Wish Serie    | wishlist    | terminée    |     1 |      1 |        0 |       1 | terminé | wishlist, seul épisode coché            |
        | Stopped Serie | arrêté      | terminée    |    12 |     12 |       11 |      12 | terminé | arrêtée, dernier épisode manquant coché |

      # Contraste (voir Q-15) : la saison est en diffusion, donc EX-81 ne s'applique pas et EX-45 fait passer la série en cours.
      @EX-45
      Examples: Dernier épisode sorti, saison en diffusion
        | serie         | status      | etat_saison  | total | sortis | nbcoches | episode | statut   | cas                                       |
        | Stopped Serie | arrêté      | en diffusion |    12 |      8 |        7 |       8 | en cours | arrêtée, dernier épisode sorti coché      |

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

    @EX-82
    Scenario Outline: Une série en cours dont tous les épisodes des saisons sont cochés passe à terminé à l'affichage, si le cache indique la fin de diffusion
      Given la série "Série test" est au statut "<statut_depart>" et a 1 saison de 12 épisodes, tous sortis
      And <coches> épisodes de la saison 1 de "Série test" sont cochés
      And les données AniList en cache indiquent que la saison 1 de "Série test" a terminé sa diffusion
      When j'affiche <page>
      Then le statut de la série "Série test" est "<statut>"

      Examples:
        | statut_depart | coches | page                     | statut   | cas                                                 |
        | en cours      |     12 | la fiche de "Série test" | terminé  | passage automatique à l'affichage de la fiche       |
        | en cours      |     12 | ma liste                 | terminé  | passage automatique à l'affichage de ma liste       |
        | en cours      |     11 | la fiche de "Série test" | en cours | il reste un épisode à cocher : pas de changement    |
        | arrêté        |     12 | la fiche de "Série test" | arrêté   | seule une série en cours passe automatiquement      |

    # Le cas « toutes les saisons ont un nombre connu et sont sorties » est déjà couvert par EX-46 et EX-81.
    Scenario Outline: Une série ne passe pas à terminé tant qu'une de ses saisons a un nombre d'épisodes inconnu ou n'est pas encore sortie
      Given la série "Série test" est au statut "en cours" et a une saison 1 terminée de 12 épisodes
      And 11 épisodes de la saison 1 de "Série test" sont cochés
      And la saison 2 de "Série test" <etat_saison_2>
      When je coche l'épisode 12 de la saison 1 de "Série test"
      Then le statut de la série "Série test" est "en cours"

      @EX-154
      Examples: Nombre d'épisodes inconnu
        | etat_saison_2                                                        | cas                                            |
        | a un nombre d'épisodes inconnu, et ses 8 épisodes sortis sont cochés | tout ce qui est sorti est coché, total inconnu |

      @EX-155
      Examples: Saison pas encore sortie
        | etat_saison_2           | cas                                     |
        | n'est pas encore sortie | saison 2 annoncée, aucun épisode sorti  |

    @EX-151
    Scenario Outline: Cocher un épisode d'OAV d'une série sans statut, en wishlist ou arrêtée la fait passer en cours
      Given la série "<serie>" est au statut "<status>" et a 1 saison terminée de 12 épisodes et 1 OAV de 1 épisode
      And <nbcoches> épisodes de la saison 1 de "<serie>" sont cochés
      And l'épisode de l'OAV de "<serie>" n'est pas coché
      When je coche l'épisode de l'OAV de "<serie>"
      Then le statut de la série "<serie>" est "en cours"

      Examples:
        | serie         | status      | nbcoches | cas                              |
        | New Serie     | sans statut |        0 | série sans statut vers en cours  |
        | Wish Serie    | wishlist    |        0 | série en wishlist vers en cours  |
        | Stopped Serie | arrêté      |        8 | série arrêtée vers en cours      |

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

    @EX-83
    Scenario: Décocher un OAV ne fait pas repasser une série terminée en cours
      Given la série "Série test" est au statut "terminé" et a 1 saison terminée de 12 épisodes et 1 OAV de 1 épisode
      And 12 épisodes de la saison 1 de "Série test" sont cochés
      And l'épisode de l'OAV de "Série test" est coché
      When je décoche l'épisode de l'OAV de "Série test"
      Then le statut de la série "Série test" est "terminé"

    @EX-84
    Scenario: Une série en cours reste en cours quand je décoche tous ses épisodes
      Given la série "Série test" est au statut "en cours" et a 1 saison terminée de 12 épisodes
      And seul l'épisode 1 de la saison 1 de "Série test" est coché
      When je décoche l'épisode 1 de la saison 1 de "Série test"
      Then le statut de la série "Série test" est "en cours"
      And la série "Série test" est dans ma liste

    @EX-48 @EX-86
    Scenario: Passer manuellement une série en cours à arrêté
      Given la série "Série test" est au statut "en cours" et a 1 saison terminée de 12 épisodes
      And 5 épisodes de la saison 1 de "Série test" sont cochés
      When je passe manuellement la série "Série test" au statut "arrêté"
      Then le statut de la série "Série test" est "arrêté"
      And 5 épisodes de la saison 1 de "Série test" sont cochés

    @EX-48 @EX-85
    Scenario Outline: L'arrêt manuel n'est possible que pour une série en cours
      Given la série "Série test" est au statut "<statut>"
      When j'ouvre la fiche de la série "Série test"
      Then l'arrêt manuel de la série "Série test" n'est pas proposé

      Examples:
        | statut   | cas                         |
        | wishlist | série pas encore commencée  |
        | terminé  | série déjà terminée         |
