*** Settings ***
Documentation    Demonstrates bearer-token authentication success and failure behavior.
Library           RequestsLibrary
Resource          ../../resources/keywords/authentication_keywords.resource
Variables         ../../variables/api_config.py

Suite Setup       Create API Session    httpbin    ${AUTH_BASE_URL}
Suite Teardown    Delete API Session
Test Tags         api    authentication
Metadata          Component    Authentication


*** Test Cases ***
Request With Bearer Token
    [Documentation]    Sends a bearer token and verifies authenticated response fields.
    ${response}=    Request With Bearer Token
    ...    httpbin
    ...    ${API_TOKEN}

    Should Be Equal As Integers    ${response.status_code}    200

    VAR    ${body}=    ${response.json()}
    Should Be Equal    ${body}[authenticated]    ${True}
    Should Be Equal    ${body}[token]    ${API_TOKEN}

Request Without Bearer Token
    [Documentation]    Sends a request without a bearer token and verifies 401 unauthorized.
    ${response}=    Request Without Bearer Token
    ...    httpbin

    Should Be Equal As Integers    ${response.status_code}    401
