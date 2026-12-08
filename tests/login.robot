*** Settings ***
Documentation    Exemple de test de connexion utilisant le Page Object Model.
Resource         ../resources/pages/login_page.resource
Variables        ../variables/config.py
Test Setup       Skip If    not $BASE_URL    Definir BASE_URL pour executer ce test.
Test Teardown    Close All Browsers

*** Test Cases ***
User Can Log In Successfully
    Open Login Page    ${BASE_URL}    ${BROWSER}
    Login With Credentials    ${USERNAME}    ${PASSWORD}
    Wait Until Page Contains Element    ${SUCCESS_MESSAGE}
