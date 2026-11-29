*** Settings ***
Documentation    Shared Browser library setup and teardown for UI tests.
Library      Browser    auto_delete_passed_tracing=True
Variables    ../../variables/config.py


*** Keywords ***
Start Browser
    [Documentation]    Opens the configured browser and navigates to the login page.
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context
    ...    viewport={'width': 1280, 'height': 720}
    ...    tracing=True
    New Page    ${BASE_URL}/login

Stop Browser
    [Documentation]    Closes the active Browser instance.
    Run Keyword If Test Failed    Take Screenshot    EMBED
    Close Browser
