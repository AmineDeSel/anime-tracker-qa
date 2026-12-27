@US-02
Feature: Se connecter
  En tant que visiteur ayant un compte, je veux me connecter, afin de retrouver mes données

  Background:
    Given un compte existe avec identifiant "compteA" et mot de passe "compteA123456789"
    And un compte existe avec identifiant "compteB" et mot de passe "compteB123456789"

  @EX-71
  Scenario: Un utilisateur qui saisit son nom d'utilisateur et son mot de passe corrects est connecté
    When je me connecte avec l'identifiant "compteA" et le mot de passe "compteA123456789"
    Then je suis connecté

  @EX-103
  Scenario: La connexion ne tient pas compte des majuscules du nom d'utilisateur
    When je me connecte avec l'identifiant "COMPTEA" et le mot de passe "compteA123456789"
    Then je suis connecté

  @EX-07
  Scenario Outline: En cas d'échec de connexion, le message « Identifiant ou mot de passe incorrect » s'affiche, sans préciser lequel des deux est faux
    When je me connecte avec l'identifiant "<id>" et le mot de passe "<mdp>"
    Then je ne suis pas connecté
    And le message  « Identifiant ou mot de passe incorrect » s'affiche

    Examples:
      | id       | mdp              | cas                                            |
      | compteA  | compteB123456789 | id et mdp corrects mais pas associés ensembles |
      | auhasard | compteB123456789 | mdp correct et id incorrect                    |
      | compteA  | auhasard1        | id correct et mdp incorrect                    |

  @EX-09 @EX-104
  Scenario Outline: Un visiteur non connecté qui ouvre une page autre que l'accueil, l'inscription ou la connexion est redirigé vers la connexion
    Given je ne suis pas connecté
    When j'accède à la page <page1>
    Then je suis redirigé vers la page <page2>

    Examples:
      | page1               | page2       |
      | connexion           | connexion   |
      | inscription         | inscription |
      | accueil             | accueil     |
      | recherche de séries | connexion   |
      | ma liste            | connexion   |
      | adresse inexistante | connexion   |

  @EX-105
  Scenario Outline: Après la connexion, l'utilisateur arrive sur la page qu'il avait demandée, sinon sur « Ma liste »
    Given je ne suis pas connecté
    And j'ai tenté d'accéder à la page <page_demandee>
    When je me connecte avec l'identifiant "compteA" et le mot de passe "compteA123456789"
    Then j'arrive sur la page <page_affichee>

    Examples:
      | page_demandee       | page_affichee       | cas                                                   |
      | recherche de séries | recherche de séries | page privée demandée avant la connexion               |
      | connexion           | ma liste            | aucune page demandée : connexion ouverte directement  |

  # L'arrivée sur « Ma liste » se déduit d'EX-105 : un autre site n'est pas une page de l'application.
  @EX-106
  Scenario: Après la connexion, l'utilisateur n'est jamais renvoyé vers un autre site
    Given je ne suis pas connecté
    And j'ouvre la page de connexion avec l'adresse de retour "https://site-malveillant.example"
    When je me connecte avec l'identifiant "compteA" et le mot de passe "compteA123456789"
    Then j'arrive sur la page ma liste
    And je suis toujours sur l'application

  Scenario Outline: Page affichée quand un utilisateur connecté ouvre la connexion, l'inscription ou une adresse inexistante
    Given je suis connecté avec l'identifiant "compteA" et le mot de passe "compteA123456789"
    When j'accède à la page <page_ouverte>
    Then j'arrive sur la page <page_affichee>

    @EX-107
    Examples: Connexion et inscription renvoient vers « Ma liste »
      | page_ouverte        | page_affichee       | cas                                  |
      | connexion           | ma liste            | déjà connecté : pas de reconnexion   |
      | inscription         | ma liste            | déjà connecté : pas de nouveau compte |
      | recherche de séries | recherche de séries | contraste : page privée accessible   |

    @EX-108
    Examples: Une adresse inexistante affiche « Page introuvable »
      | page_ouverte        | page_affichee       | cas                                  |
      | adresse inexistante | Page introuvable    | adresse inconnue, utilisateur connecté |
