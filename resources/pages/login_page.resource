*** Settings ***
Documentation    Page locators and direct interactions for the login page.


*** Variables ***
${USERNAME_INPUT}    role=textbox[name="Username"]
${PASSWORD_INPUT}    role=textbox[name="Password"]
${LOGIN_BUTTON}      css=button[type="submit"]
${FLASH_MESSAGE}     css=#flash
${LOGOUT_BUTTON}     role=link[name="Logout"]

${VALID_USERNAME}    tomsmith
${VALID_PASSWORD}    SuperSecretPassword!


*** Keywords ***
Enter Username
    [Documentation]    Replaces the username field value with the supplied username.
    [Arguments]    ${username}
    Fill Text    ${USERNAME_INPUT}    ${username}

Enter Password
    [Documentation]    Replaces the password field value with the supplied password.
    [Arguments]    ${password}
    Fill Text    ${PASSWORD_INPUT}    ${password}

Click Login
    [Documentation]    Clicks the login submit button.
    Click    ${LOGIN_BUTTON}

Click Logout
    [Documentation]    Clicks the logout link.
    Click    ${LOGOUT_BUTTON}

Get Login Message
    [Documentation]    Reads and returns the login flash message.
    ${message}=    Get Text    ${FLASH_MESSAGE}
    RETURN    ${message}
