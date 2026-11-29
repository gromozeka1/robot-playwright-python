*** Settings ***
Library           RequestsLibrary
Library           ../../resources/libraries/json_schema.py
Resource          ../../resources/keywords/api_keywords.resource
Resource          ../../resources/keywords/posts_keywords.resource
Variables         ../../variables/api_config.py
Variables         ../../variables/test_data.py

Suite Setup       Create API Session    jsonplaceholder    ${API_BASE_URL}
Suite Teardown    Delete API Session


*** Variables ***
${BASE_URL}    ${API_BASE_URL}


*** Test Cases ***
Create First Post
    [Tags]    api    crud    data-driven
    Create Post And Validate Response    ${CREATE_POST_TEST_CASES}[0]

Create Second Post
    [Tags]    api    crud    data-driven
    Create Post And Validate Response    ${CREATE_POST_TEST_CASES}[1]

Create Third Post
    [Tags]    api    crud    data-driven
    Create Post And Validate Response    ${CREATE_POST_TEST_CASES}[2]

Get Existing Post
    ${response}=    Get Post    jsonplaceholder    1
    Should Be Equal As Integers    ${response.status_code}    200
    Should Be Equal As Integers    ${response.json()}[id]    1

Get Non Existing Post
    ${response}=    Get Post    jsonplaceholder    9999    expected_status=404
    Should Be Equal As Integers    ${response.status_code}    404

Create Post
    [Tags]    api    crud

    ${response}=    Create Post    jsonplaceholder    ${CREATE_POST_PAYLOAD}

    Should Be Equal As Integers    ${response.status_code}    201
    Should Be Equal    ${response.json()}[title]    Robot Framework Test
    Should Be Equal As Integers    ${response.json()}[userId]    1

Update Post
    [Tags]    api    crud

    ${response}=    Update Post
    ...    jsonplaceholder
    ...    1
    ...    ${UPDATE_POST_PAYLOAD}
    Should Be Equal As Integers    ${response.status_code}    200
    Should Be Equal    ${response.json()}[title]    Updated Robot Framework Test
    Should Be Equal As Integers    ${response.json()}[id]    1

Delete Post
    [Tags]    api    crud
    ${response}=    Delete Post    jsonplaceholder    1
    Should Be Equal As Integers    ${response.status_code}    200

Get Posts By User
    [Tags]    api    regression

    &{params}=    Create Dictionary    userId=1
    &{headers}=    Create Dictionary    Accept=application/json

    ${response}=    Get Posts By User    jsonplaceholder    1

    Should Be Equal As Integers    ${response.status_code}    200
    Should Contain    ${response.headers}[Content-Type]    application/json

    ${posts}=    Set Variable    ${response.json()}
    Length Should Be    ${posts}    10

    FOR    ${post}    IN    @{posts}
        Should Be Equal As Integers    ${post}[userId]    1
    END

Validate Post Response Schema
    [Tags]    api    schema

    ${response}=    Get Post
    ...    jsonplaceholder
    ...    1

    Should Be Equal As Integers    ${response.status_code}    200

    Validate Json Schema
    ...    ${response.json()}
    ...    ${CURDIR}/../../resources/schemas/post.schema.json
