*** Comments ***


*** Settings ***
Library           RequestsLibrary
Resource          ../../resources/keywords/authentication_keywords.resource
Variables         ../../variables/api_config.py

Suite Setup       Create API Session    httpbin    ${AUTH_BASE_URL}
Suite Teardown    Delete API Session


*** Test Cases ***
Request With Bearer Token
    [Tags]    api    authentication

    ${response}=    Request With Bearer Token
    ...    httpbin
    ...    ${API_TOKEN}

    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=    Set Variable    ${response.json()}
    Should Be Equal    ${body}[authenticated]    ${True}
    Should Be Equal    ${body}[token]    ${API_TOKEN}

Request Without Bearer Token
    [Tags]    api    authentication    negative

    ${response}=    Request Without Bearer Token
    ...    httpbin

    Should Be Equal As Integers    ${response.status_code}    401
