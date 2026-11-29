*** Settings ***
Documentation    Demonstrates browser login, logout, and invalid-login behavior.
Resource         ../../resources/keywords/login_keywords.resource

Test Setup       Start Browser
Test Teardown    Stop Browser
Test Tags         login
Metadata          Component    Browser UI


*** Test Cases ***
User Can Login With Valid Credentials
    [Documentation]    Logs in with valid demo credentials and verifies the success message.
    [Tags]    smoke
    Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Verify Successful Login

User Can Logout
    [Documentation]    Logs in, logs out, and verifies return to the login page.
    [Tags]    regression
    Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Verify Successful Login
    Click Logout
    Verify Successful Logout

User Cannot Login With Invalid Credentials
    [Documentation]    Attempts login with invalid credentials and verifies the error message.
    [Tags]    regression    negative
    Login With Credentials    wronguser    wrongpassword
    Verify Unsuccessful Login
