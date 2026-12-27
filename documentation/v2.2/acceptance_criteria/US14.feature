@US-14
Feature: Retirer une série
  En tant qu'utilisateur, je veux retirer une série de ma liste, afin de ne garder que ce qui m'intéresse.

  Background:
    Given je suis connecté avec le compte "compteA"
    And la série "Seriz" est au statut "en cours" et a 1 saison terminée de 12 épisodes et 1 OAV de 1 épisode
    And 5 épisodes de la saison 1 de "Seriz" sont cochés
    And l'épisode de l'OAV de "Seriz" est coché

  @EX-49
  Scenario: Le retrait d'une série de ma liste demande une confirmation
    When je demande le retrait de la série "Seriz" de ma liste
    Then une demande de confirmation du retrait de la série "Seriz" s'affiche
    And le statut de la série "Seriz" est "en cours"
    And 6 épisodes de "Seriz" sont cochés

  @EX-50 @EX-75
  Scenario Outline: Après confirmation du retrait, le statut et les épisodes cochés de la série sont supprimés
    When je demande le retrait de la série "Seriz" de ma liste
    And je <choix> le retrait
    Then le statut de la série "Seriz" est "<statut>"
    And <coches> épisodes de "Seriz" sont cochés

    Examples:
      | choix    | statut      | coches | cas                                                      |
      | confirme | sans statut | 0      | retrait confirmé : statut et épisodes cochés supprimés   |
      | annule   | en cours    | 6      | retrait annulé : 5 épisodes de saison et l'OAV conservés |
