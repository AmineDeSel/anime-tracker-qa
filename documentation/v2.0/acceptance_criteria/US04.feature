@US-04
Feature: Protéger mes données
  En tant qu'utilisateur, je veux être le seul à accéder à mes données, afin de garder mon suivi privé

    # Question PO : que voit l'utilisateur quand un accès ou une modification est refusé ?
    # Un message d'erreur, une page introuvable, une redirection ?

    Background:
        Given "compte2" suit la série "Série test" au statut "en cours" avec 5 épisodes cochés sur 12
        And je suis connecté avec l'utilisateur "compte1"

    @EX-11
    Scenario: Un utilisateur ne peut pas consulter les données d'un autre utilisateur
        When j'essaie d'accéder à la liste de "compte2"
        Then l'accès est refusé
        And la série "Série test" n'est pas affichée

    @EX-12
    Scenario Outline: Un utilisateur ne peut pas modifier les données d'un autre utilisateur
        When j'essaie de <action> de "compte2"
        Then la modification est refusée
        And la série "Série test" de "compte2" est toujours au statut "en cours" avec 5 épisodes cochés

        Examples:
        | action                                          | famille     |
        | cocher l'épisode 6 de la série "Série test"     | épisodes    |
        | passer la série "Série test" au statut "arrêté" | statuts     |
        | retirer la série "Série test" de la liste       | suppression |
