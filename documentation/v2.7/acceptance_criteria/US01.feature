@US-01
Feature: Créer un compte
  En tant que visiteur, je veux créer un compte, afin d'enregistrer mon suivi d'animes.

  Background:
    Given je suis sur la page d'inscription

  @EX-01 @EX-95
  Scenario: Création de compte
    When je renseigne l'identifiant "qa_compte"
    And je renseigne le mot de passe "qaqaqaqa1"
    Then le compte  est créé
    And je suis connecté
    And la page "Ma liste" s'affiche

  
  @EX-02 @EX-97
  Scenario Outline: Un nom d'utilisateur déjà pris est refusé, sans tenir compte des majuscules
    Given un compte avec comme identifiant "alreadyexisting" existe déjà
    When je renseigne l'identifiant "<id>" et mot de passe "qaqaqaqa1"
    Then La création de compte est refusée
    And le message "Ce nom d'utilisateur est déjà pris." s'affiche

    Examples: Nom identique
      | id              | cas                              |
      | alreadyexisting | même nom, mêmes caractères       |

    @EX-92
    Examples: Majuscules différentes
      | id              | cas                              |
      | AlreadyExisting | même nom, majuscules différentes |

  @EX-94
  Scenario Outline: Le nom d'utilisateur est affiché tel qu'il a été saisi à l'inscription
    Given un compte a été créé avec l'identifiant "QA_Compte" et le mot de passe "password1"
    When je me connecte avec l'identifiant "<id_connexion>" et le mot de passe "password1"
    Then le nom d'utilisateur affiché est "QA_Compte"

    Examples:
      | id_connexion | cas                                                              |
      | QA_Compte    | connexion avec les mêmes majuscules qu'à l'inscription           |
      | qa_compte    | connexion en minuscules (EX-103) : l'affichage garde les majuscules |

  @EX-03 @EX-04 @EX-93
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
    | élodie                | refusé | lettre accentuée                                              |
    | QaCompte              | créé   | majuscules et minuscules                                      |

  @EX-96
  Scenario: Un nom d'utilisateur invalide affiche un message expliquant les règles
    When je renseigne l'identifiant "id"
    And le mot de passe "password1"
    Then le compte est refusé
    And le message "Le nom d'utilisateur doit faire de 3 à 20 caractères : lettres, chiffres et tiret bas uniquement." s'affiche

  @EX-05 @EX-06 @EX-99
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
    | 12345678é   | créé   | la seule lettre est accentuée                                      |

  @EX-101
  Scenario: Un mot de passe invalide affiche un message expliquant les règles
    When je renseigne l'identifiant "qa_account"
    And le mot de passe "azert7"
    Then le compte est refusé
    And le message "Le mot de passe doit faire au moins 8 caractères et contenir au moins une lettre et un chiffre." s'affiche

  @EX-98
  Scenario Outline: Le mot de passe fait au plus 128 caractères
    When je renseigne l'identifiant "qa_account"
    And je renseigne un mot de passe de <longueur> caractères contenant des lettres et des chiffres
    Then le compte est <state>

    Examples:
      | longueur | state  | cas                          |
      | 128      | créé   | limite haute                 |
      | 129      | refusé | un caractère au-dessus       |

  @EX-102
  Scenario: Un mot de passe trop long affiche un message
    When je renseigne l'identifiant "qa_account"
    And je renseigne un mot de passe de 129 caractères contenant des lettres et des chiffres
    Then le compte est refusé
    And le message "Le mot de passe ne doit pas dépasser 128 caractères." s'affiche

  # Les cellules d'un tableau Gherkin sont rognées : les guillemets sont dans les cellules pour garder les espaces.
  @EX-100
  Scenario Outline: Les espaces du mot de passe sont conservés, y compris en début et en fin
    Given un compte a été créé avec l'identifiant "qa_espaces" et le mot de passe "  mot de passe1  "
    When je me connecte avec l'identifiant "qa_espaces" et le mot de passe <mot_de_passe>
    Then <resultat>

    Examples:
      | mot_de_passe        | resultat                | cas                                  |
      | "  mot de passe1  " | je suis connecté        | mot de passe exact, espaces compris  |
      | "mot de passe1"     | je ne suis pas connecté | espaces de début et de fin retirés   |
