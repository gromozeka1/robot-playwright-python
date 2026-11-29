*** Comments ***


*** Settings ***
Resource    ../common/browser.resource
Resource    ../pages/login_page.resource


*** Keywords ***
Login With Credentials
    [Arguments]    ${username}    ${password}
    Enter Username    ${username}
    Enter Password    ${password}
    Click Login

Verify Successful Login
    ${message}=    Get Login Message
    Should Contain    ${message}    You logged into a secure area!

Verify Unsuccessful Login
    ${message}=    Get Login Message
    Should Contain    ${message}    Your username is invalid!

Verify Successful Logout
    ${url}=    Get Url
    Should Contain    ${url}    /login

Login Should Show Error
    [Arguments]    ${username}    ${password}    ${expected_message}
    Login With Credentials    ${username}    ${password}
    ${message}=    Get Login Message
    Should Contain    ${message}    ${expected_message}
