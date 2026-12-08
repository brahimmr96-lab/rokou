*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${USERNAME_INPUT}    id=username
${PASSWORD_INPUT}    id=password
${LOGIN_BUTTON}      css=button[type="submit"]

*** Keywords ***
Open Login Page
    [Arguments]    ${url}    ${browser}=brave
    IF    '${browser}' == 'brave'
        Open Browser    ${url}    chrome    options=binary_location="/usr/bin/brave-browser"
    ELSE
        Open Browser    ${url}    ${browser}
    END

Login With Credentials
    [Arguments]    ${username}    ${password}
    Input Text    ${USERNAME_INPUT}    ${username}
    Input Password    ${PASSWORD_INPUT}    ${password}
    Click Button    ${LOGIN_BUTTON}
