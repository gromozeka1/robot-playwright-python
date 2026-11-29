*** Settings ***
Documentation    Shared Browser library setup and teardown for UI tests.
Library      Browser
Variables    ../../variables/config.py


*** Keywords ***
Start Browser
    [Documentation]    Opens the configured browser and navigates to the login page.
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Page    ${BASE_URL}/login

Stop Browser
    [Documentation]    Closes the active Browser instance.
    Close Browser
