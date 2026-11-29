*** Settings ***
Documentation    Generic RequestsLibrary session and HTTP request helpers.
Library    RequestsLibrary


*** Keywords ***
Send GET Request
    [Documentation]    Sends a GET request and returns the response. Headers and parameters are optional.
    [Arguments]    ${alias}    ${endpoint}    ${headers}=${None}    ${params}=${None}    ${expected_status}=any

    IF    $headers is None and $params is None
        ${response}=    GET On Session    ${alias}    ${endpoint}    expected_status=${expected_status}
    ELSE IF    $headers is None
        ${response}=    GET On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    params=${params}
        ...    expected_status=${expected_status}
    ELSE IF    $params is None
        ${response}=    GET On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    headers=${headers}
        ...    expected_status=${expected_status}
    ELSE
        ${response}=    GET On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    headers=${headers}
        ...    params=${params}
        ...    expected_status=${expected_status}
    END

    RETURN    ${response}

Send POST Request
    [Documentation]    Sends a JSON POST request and returns the response.
    [Arguments]    ${alias}    ${endpoint}    ${body}    ${headers}=${None}

    IF    $headers is None
        ${response}=    POST On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    json=${body}
    ELSE
        ${response}=    POST On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    json=${body}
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
        ...    json=${body}
    ELSE
        ${response}=    PUT On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    json=${body}
        ...    headers=${headers}
    END

    RETURN    ${response}

Send DELETE Request
    [Documentation]    Sends a DELETE request and returns the response.
    [Arguments]    ${alias}    ${endpoint}    ${headers}=${None}

    IF    $headers is None
        ${response}=    DELETE On Session
        ...    ${alias}
        ...    ${endpoint}
    ELSE
        ${response}=    DELETE On Session
        ...    ${alias}
        ...    ${endpoint}
        ...    headers=${headers}
    END

    RETURN    ${response}

Create API Session
    [Documentation]    Creates a named RequestsLibrary session for a base URL.
    [Arguments]    ${alias}    ${base_url}

    Create Session
    ...    ${alias}
    ...    ${base_url}

Delete API Session
    [Documentation]    Deletes all active RequestsLibrary sessions.
    Delete All Sessions
