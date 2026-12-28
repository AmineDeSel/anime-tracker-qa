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


    @EX-42 @EX-148
    Scenario Outline: Pour une saison en diffusion sans nombre d'épisodes, les épisodes sortis, déduits du prochain épisode annoncé, sont cochables
        Given la saison 1 de "Série test" est en diffusion
        And AniList ne donne pas le nombre d'épisodes de la saison 1 de "Série test"
        And AniList annonce l'épisode 9 comme prochain épisode de la saison 1 de "Série test"
        When j'accède à la fiche de "Série test"
        Then l'épisode <episode> de la saison 1 <etat>

        # EX-148 : les épisodes sortis sont affichés, puis le prochain épisode annoncé, désactivé.
        Examples:
        | episode | etat                       | cas                                 |
        | 8       | est cochable               | dernier épisode sorti               |
        | 9       | est affiché mais désactivé | prochain épisode annoncé, non sorti |

    @EX-80
    Scenario: Une saison sans nombre d'épisodes ni prochain épisode annoncé n'affiche aucun épisode
        Given la saison 1 de "Série test" est en diffusion
        And AniList ne donne ni le nombre d'épisodes ni le prochain épisode annoncé de la saison 1 de "Série test"
        When j'accède à la fiche de "Série test"
        Then aucun épisode de la saison 1 n'est affiché
