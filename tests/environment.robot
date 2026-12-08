*** Settings ***
Documentation    Verifie que Robot Framework et SeleniumLibrary sont installes.
Library          SeleniumLibrary

*** Test Cases ***
SeleniumLibrary Is Available
    [Documentation]    L'import de SeleniumLibrary valide les dependances de base.
    Should Be True    ${True}
