*** Settings ***
Documentation    Login workflows and assertions built from page-level keywords.
Resource    ../common/browser.resource
Resource    ../pages/login_page.resource


*** Keywords ***
Login With Credentials
    [Documentation]    Enters credentials and submits the login form.
    [Arguments]    ${username}    ${password}
    Enter Username    ${username}
    Enter Password    ${password}
    Click Login

Verify Successful Login
    [Documentation]    Verifies the standard successful-login flash message.
    ${message}=    Get Login Message
    Should Contain    ${message}    You logged into a secure area!

Verify Unsuccessful Login
    [Documentation]    Verifies the standard invalid-username flash message.
    ${message}=    Get Login Message
    Should Contain    ${message}    Your username is invalid!
    Verify Login Page

Verify Login Page
    [Documentation]    Verifies URL and username field state for a clean login page.
    ${url}=    Get Url
    Should Contain    ${url}    /login
    ${username_type}=    Get Attribute    ${USERNAME_INPUT}    type
    Should Be Equal    ${username_type}    text

Verify Successful Logout
    [Documentation]    Verifies navigation back to the login page after logout.
    Verify Login Page

Login Should Show Error
    [Documentation]    Performs login and verifies the supplied expected error message.
    [Arguments]    ${username}    ${password}    ${expected_message}
    Login With Credentials    ${username}    ${password}
    ${message}=    Get Login Message
    Should Contain    ${message}    ${expected_message}
