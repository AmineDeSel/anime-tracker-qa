@US-12
Feature: Suivre une saison en diffusion
  En tant qu'utilisateur, je veux distinguer les épisodes sortis des épisodes à venir, afin de ne cocher que ce que j'ai pu voir.

    Background:
        Given je suis connecté

    @EX-40 @EX-41
    Scenario Outline: Pour une saison en diffusion, les épisodes sortis sont cochables, et pour une saison en diffusion, les épisodes non sortis sont affichés mais désactivés
        Given la saison <season> de "<anime>" est en diffusion avec <sortis> épisodes sortis sur <total>
        When j'accède à la fiche de "<anime>"
        Then l'épisode <episode> de la saison <season> est affiché
        And l'épisode <episode> de la saison <season> est <status>

        Examples:
        | anime      | season | sortis | total | episode |  status    | cas                                            |
        | Série test | 3      | 6      | 12    | 6       |  cochable  | dernier épisode sorti visible et activé        |
        | Série test | 3      | 6      | 12    | 7       |  désactivé | premier épisode non sorti visible et désactivé |


    # Question PO : avec EX-42, une série longue en diffusion sans nombre d'épisodes
    # (cas réel : One Piece) n'a aucun épisode cochable et ne peut donc jamais passer en cours (EX-45).
    # Proposition : rendre cochables les épisodes sortis grâce à nextAiringEpisode.
    # Question PO : quand le nombre d'épisodes est inconnu, qu'affiche la fiche ?
    # Aucun épisode, ou les épisodes déjà sortis mais désactivés ?
    @EX-42
    Scenario: Une saison dont AniList ne donne pas le nombre d'épisodes n'a aucun épisode cochable
        Given la saison 1 de "Série test" est en diffusion
        And AniList ne donne pas le nombre d'épisodes de la saison 1 de "Série test"
        When j'accède à la fiche de "Série test"
        Then aucun épisode de la saison 1 n'est cochable