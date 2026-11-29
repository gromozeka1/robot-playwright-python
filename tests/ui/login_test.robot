*** Comments ***


*** Settings ***
Resource         ../../resources/keywords/login_keywords.resource

Test Setup       Start Browser
Test Teardown    Stop Browser


*** Test Cases ***
User Can Login With Valid Credentials
    [Tags]    smoke    login
    Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Verify Successful Login

User Can Logout
    [Tags]    regression    login
    Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Verify Successful Login
    Click Logout
    Verify Successful Logout

User Cannot Login With Invalid Credentials
    [Tags]    regression    negative
    Login With Credentials    wronguser    wrongpassword
    Verify Unsuccessful Login
