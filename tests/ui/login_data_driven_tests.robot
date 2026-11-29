*** Settings ***
Resource         ../../resources/keywords/login_keywords.resource

Test Setup       Start Browser
Test Teardown    Stop Browser
Test Template    Login Should Show Error


*** Test Cases ***
Invalid Username
    [Tags]    regression    negative
    wronguser    wrongpassword    Your username is invalid!
Invalid Password
    [Tags]    regression    negative
    tomsmith    wrongpassword    Your password is invalid!
