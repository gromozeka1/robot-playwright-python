*** Settings ***
Documentation    Post-specific REST API workflows.
Resource    api_keywords.resource


*** Keywords ***
Get Post
    [Documentation]    Retrieves a post by ID and allows an expected status override.
    [Arguments]    ${alias}    ${post_id}    ${expected_status}=any

    ${response}=    Send GET Request
    ...    ${alias}
    ...    /posts/${post_id}
    ...    expected_status=${expected_status}

    RETURN    ${response}

Create Post
    [Documentation]    Creates a post from the supplied payload and returns the response.
    [Arguments]    ${alias}    ${body}

    ${response}=    Send POST Request
    ...    ${alias}
    ...    /posts
    ...    ${body}

    RETURN    ${response}

Create Post And Validate Response
    [Documentation]    Creates a post and validates status, title, and user ID.
    [Arguments]    ${payload}

    ${response}=    Create Post    jsonplaceholder    ${payload}

    Should Have Status    ${response}    201
    Should Have JSON Field    ${response}    title    ${payload}[title]
    Should Have JSON Field    ${response}    userId    ${payload}[userId]
    Should Complete Within    ${response}    ${API_TIMEOUT}

Update Post
    [Documentation]    Updates a post with the supplied payload and returns the response.
    [Arguments]    ${alias}    ${post_id}    ${body}

    ${response}=    Send PUT Request
    ...    ${alias}
    ...    /posts/${post_id}
    ...    ${body}

    RETURN    ${response}

Delete Post
    [Documentation]    Deletes a post by ID and returns the response.
    [Arguments]    ${alias}    ${post_id}

    ${response}=    Send DELETE Request
    ...    ${alias}
    ...    /posts/${post_id}

    RETURN    ${response}

Get Posts By User
    [Documentation]    Retrieves posts filtered by user ID.
    [Arguments]    ${alias}    ${user_id}

    VAR    &{params}=    userId=${user_id}

    ${response}=    Send GET Request
    ...    ${alias}
    ...    /posts
    ...    params=${params}

    RETURN    ${response}
