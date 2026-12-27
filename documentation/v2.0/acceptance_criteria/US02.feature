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

  @EX-09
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
