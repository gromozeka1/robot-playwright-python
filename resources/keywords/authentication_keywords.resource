*** Settings ***
Documentation    Bearer authentication request workflows.
Resource    api_keywords.resource


*** Keywords ***
Create Bearer Token Headers
    [Documentation]    Builds Authorization and Accept headers for a bearer token.
    [Arguments]    ${token}

    ${headers}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ...    Accept=application/json

    RETURN    ${headers}

Request With Bearer Token
    [Documentation]    Requests the bearer endpoint with a bearer token and returns the response.
    [Arguments]    ${alias}    ${token}

    ${headers}=    Create Bearer Token Headers    ${token}

    ${response}=    Send GET Request
    ...    ${alias}
    ...    /bearer
    ...    headers=${headers}

    RETURN    ${response}

Request Without Bearer Token
    [Documentation]    Requests the bearer endpoint without credentials and expects 401.
    [Arguments]    ${alias}

    ${response}=    Send GET Request
    ...    ${alias}
    ...    /bearer
    ...    expected_status=401

    RETURN    ${response}
