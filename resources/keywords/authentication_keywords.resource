*** Settings ***
Resource    api_keywords.resource


*** Keywords ***
Create Bearer Token Headers
    [Arguments]    ${token}

    ${headers}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ...    Accept=application/json

    RETURN    ${headers}

Request With Bearer Token
    [Arguments]    ${alias}    ${token}

    ${headers}=    Create Bearer Token Headers    ${token}

    ${response}=    Send GET Request
    ...    ${alias}
    ...    /bearer
    ...    headers=${headers}

    RETURN    ${response}

Request Without Bearer Token
    [Arguments]    ${alias}

    ${response}=    Send GET Request
    ...    ${alias}
    ...    /bearer
    ...    expected_status=401

    RETURN    ${response}
