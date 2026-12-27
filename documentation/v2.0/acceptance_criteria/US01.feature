@US-01
Feature: Créer un compte
  En tant que visiteur, je veux créer un compte, afin d'enregistrer mon suivi d'animes.

  Background:
    Given je suis sur la page d'inscription

  @EX-01
  Scenario: Création de compte
    When je renseigne l'identifiant "qa_compte"
    And je renseigne le mot de passe "qaqaqaqa1"
    Then le compte  est créé

  
  @EX-02
  Scenario: Identifiant unique
    Given un compte avec comme identifiant "alreadyexisting" existe déjà
    When je renseigne l'identifiant "alreadyexisting" et mot de passe "qaqaqaqa1"
    Then La création de compte est refusée

  @EX-03 @EX-04
  Scenario Outline: Identifiant au minimum 3 caractères et au maximum 20 caractères, ne contenant que des chiffres, lettres et tiret du bas
    When je renseigne l'identifiant "<id>"
    And le mot de passe "password1"
    Then le compte est <state>

    Examples:
    | id                    | state  | cas                                                           |
    | id                    | refusé | moins de 3 caractères                                         |
    | idd                   | créé   | entre 3 et 20 caractères                                      | 
    | iiiiiiiiiidddddddddd1 | refusé | plus de 20 caractères                                         |
    | id202_i@              | refusé | ne contient pas que des lettres, ou chiffres, ou tiret du bas |

  @EX-05 @EX-06
  Scenario Outline: mot de passe contenant minimum 8 caractères et au moins une lettre et un chiffre
    When je renseigne l'identifiant "qa_account"
    And le mot de passe "<password>"
    Then le compte est <state>

    Examples:
    | password    | state  | cas                                                                |
    | azert7      | refusé | moins de 8 caractères                                              |
    | 123456789   | refusé | chiffres sans lettre                                               | 
    | abcdefghi   | refusé | lettres sans chiffres                                              |
    | 123456789qa | créé   | au moins un chifre et au moins une lettre et au moins 8 caractères |
