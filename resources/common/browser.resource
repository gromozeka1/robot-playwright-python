*** Settings ***
Library      Browser
Variables    ../../variables/config.py


*** Keywords ***
Start Browser
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Page    ${BASE_URL}/login

Stop Browser
    Close Browser
