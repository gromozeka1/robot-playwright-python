*** Settings ***
Resource    api_keywords.resource


*** Keywords ***
Get Post
    [Arguments]    ${alias}    ${post_id}    ${expected_status}=any

    ${response}=    Send GET Request
    ...    ${alias}
    ...    /posts/${post_id}
    ...    expected_status=${expected_status}

    RETURN    ${response}

Create Post
    [Arguments]    ${alias}    ${body}

    ${response}=    Send POST Request
    ...    ${alias}
    ...    /posts
    ...    ${body}

    RETURN    ${response}

Create Post And Validate Response
    [Arguments]    ${payload}

    ${response}=    Create Post    jsonplaceholder    ${payload}

    Should Be Equal As Integers    ${response.status_code}    201
    Should Be Equal    ${response.json()}[title]    ${payload}[title]
    Should Be Equal As Integers    ${response.json()}[userId]    ${payload}[userId]

Update Post
    [Arguments]    ${alias}    ${post_id}    ${body}

    ${response}=    Send PUT Request
    ...    ${alias}
    ...    /posts/${post_id}
    ...    ${body}

    RETURN    ${response}

Delete Post
    [Arguments]    ${alias}    ${post_id}

    ${response}=    Send DELETE Request
    ...    ${alias}
    ...    /posts/${post_id}

    RETURN    ${response}

Get Posts By User
    [Arguments]    ${alias}    ${user_id}

    ${params}=    Create Dictionary    userId=${user_id}

    ${response}=    Send GET Request
    ...    ${alias}
    ...    /posts
    ...    params=${params}

    RETURN    ${response}
