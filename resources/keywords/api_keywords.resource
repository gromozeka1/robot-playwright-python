*** Settings ***
Documentation    Generic RequestsLibrary session and HTTP request helpers.
Library    RequestsLibrary


*** Keywords ***
Send GET Request
    [Documentation]    Sends a GET request and returns the response. Headers and parameters are optional.
    [Arguments]    ${alias}
    ...    ${endpoint}
    ...    ${headers}=${None}
    ...    ${params}=${None}
    ...    ${expected_status}=any

    IF    $headers is None and $params is None
        ${response}=    GET On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    expected_status=${expected_status}
        ...    timeout=${API_TIMEOUT}
    ELSE IF    $headers is None
        ${response}=    GET On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    params=${params}
        ...    expected_status=${expected_status}
        ...    timeout=${API_TIMEOUT}
    ELSE IF    $params is None
        ${response}=    GET On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    headers=${headers}
        ...    expected_status=${expected_status}
        ...    timeout=${API_TIMEOUT}
    ELSE
        ${response}=    GET On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    headers=${headers}
        ...    params=${params}
        ...    expected_status=${expected_status}
        ...    timeout=${API_TIMEOUT}
    END

    RETURN    ${response}

Send POST Request
    [Documentation]    Sends a JSON POST request and returns the response.
    [Arguments]    ${alias}    ${endpoint}    ${body}    ${headers}=${None}

    IF    $headers is None
        ${response}=    POST On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    json=${body}    timeout=${API_TIMEOUT}
    ELSE
        ${response}=    POST On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    json=${body}    timeout=${API_TIMEOUT}
        ...    headers=${headers}
    END

    RETURN    ${response}

Send PUT Request
    [Documentation]    Sends a JSON PUT request and returns the response.
    [Arguments]    ${alias}    ${endpoint}    ${body}    ${headers}=${None}

    IF    $headers is None
        ${response}=    PUT On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    json=${body}    timeout=${API_TIMEOUT}
    ELSE
        ${response}=    PUT On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    json=${body}    timeout=${API_TIMEOUT}
        ...    headers=${headers}
    END

    RETURN    ${response}

Send DELETE Request
    [Documentation]    Sends a DELETE request and returns the response.
    [Arguments]    ${alias}    ${endpoint}    ${headers}=${None}

    IF    $headers is None
        ${response}=    DELETE On Session
        ...    ${alias}
        ...    ${endpoint}    timeout=${API_TIMEOUT}
    ELSE
        ${response}=    DELETE On Session
        ...    ${alias}
        ...    ${endpoint}    timeout=${API_TIMEOUT}
        ...    headers=${headers}
    END

    RETURN    ${response}

Create API Session
    [Documentation]    Creates a named RequestsLibrary session for a base URL.
    [Arguments]    ${alias}    ${base_url}

    Create Session
    ...    ${alias}
    ...    ${base_url}
    ...    max_retries=${API_MAX_RETRIES}
    ...    verify=${True}

Delete API Session
    [Documentation]    Deletes all active RequestsLibrary sessions.
    Delete All Sessions

Should Have Status
    [Documentation]    Fails unless the response has the expected HTTP status code.
    [Arguments]    ${response}    ${expected_status}
    Should Be Equal As Integers    ${response.status_code}    ${expected_status}

Should Have JSON Field
    [Documentation]    Fails unless a JSON field equals the expected value.
    [Arguments]    ${response}    ${field_name}    ${expected_value}
    VAR    ${value}=    ${response.json()}[${field_name}]
    Should Be Equal As Strings    ${value}    ${expected_value}

Should Complete Within
    [Documentation]    Fails unless the response completes within the configured maximum seconds.
    [Arguments]    ${response}    ${maximum_seconds}=10
    VAR    ${elapsed_seconds}=    ${response.elapsed.total_seconds()}
    Should Be True    ${elapsed_seconds} <= ${maximum_seconds}

Should Have Header
    [Documentation]    Fails unless a response header contains the expected value.
    [Arguments]    ${response}    ${header_name}    ${expected_value}
    Should Contain    ${response.headers}[${header_name}]    ${expected_value}
