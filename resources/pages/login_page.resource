*** Settings ***
Library    Browser


*** Variables ***
${USERNAME_INPUT}    css=#username
${PASSWORD_INPUT}    css=#password
${LOGIN_BUTTON}      css=button[type="submit"]
${FLASH_MESSAGE}     css=#flash
${LOGOUT_BUTTON}     role=link[name="Logout"]

${VALID_USERNAME}    tomsmith
${VALID_PASSWORD}    SuperSecretPassword!


*** Keywords ***
Enter Username
    [Arguments]    ${username}
    Fill Text    ${USERNAME_INPUT}    ${username}

Enter Password
    [Arguments]    ${password}
    Fill Text    ${PASSWORD_INPUT}    ${password}

Click Login
    Click    ${LOGIN_BUTTON}

Click Logout
    Click    ${LOGOUT_BUTTON}

Get Login Message
    ${message}=    Get Text    ${FLASH_MESSAGE}
    RETURN    ${message}
