*** Settings ***
Documentation    Demonstrates template-based negative login cases.
Resource         ../../resources/keywords/login_keywords.resource

Test Setup       Start Browser
Test Teardown    Stop Browser
Test Template    Login Should Show Error
Test Tags         regression    negative
Metadata          Component    Browser UI


*** Test Cases ***
Invalid Username
    [Documentation]    Verifies that an invalid username produces the expected login error.
    wronguser    wrongpassword    Your username is invalid!
Invalid Password
    [Documentation]    Verifies that an invalid password produces the expected login error.
    tomsmith    wrongpassword    Your password is invalid!
