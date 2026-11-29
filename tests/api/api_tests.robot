*** Settings ***
Documentation    Demonstrates REST API CRUD operations and JSON Schema validation.
Library           RequestsLibrary
Library           ../../resources/libraries/json_schema.py
Resource          ../../resources/keywords/api_keywords.resource
Resource          ../../resources/keywords/posts_keywords.resource
Variables         ../../variables/api_config.py
Variables         ../../variables/test_data.py

Suite Setup       Create API Session    jsonplaceholder    ${API_BASE_URL}
Suite Teardown    Delete API Session
Test Tags         api
Metadata          Component    REST API


*** Test Cases ***
Get Existing Post
    [Documentation]    Retrieves post 1 and verifies a successful response with the expected ID.
    [Tags]    smoke
    ${response}=    Get Post    jsonplaceholder    1
    Should Have Status    ${response}    200
    Should Have JSON Field    ${response}    id    1

Get Non Existing Post
    [Documentation]    Requests a missing post and verifies the 404 response.
    ${response}=    Get Post    jsonplaceholder    9999    expected_status=404
    Should Have Status    ${response}    404

Request Unsupported API Route
    [Documentation]    Requests an unsupported route and verifies the 404 response contract.
    [Tags]    negative
    ${response}=    Send GET Request
    ...    jsonplaceholder
    ...    /unsupported-route
    ...    expected_status=404
    Should Have Status    ${response}    404

Create Post
    [Documentation]    Creates a post and validates status and core response fields.
    [Tags]    crud

    ${response}=    Create Post    jsonplaceholder    ${CREATE_POST_PAYLOAD}

    Should Have Status    ${response}    201
    Should Have JSON Field    ${response}    title    Robot Framework Test
    Should Have JSON Field    ${response}    userId    1

Update Post
    [Documentation]    Updates post 1 and validates the updated response fields.
    [Tags]    crud

    ${response}=    Update Post
    ...    jsonplaceholder
    ...    1
    ...    ${UPDATE_POST_PAYLOAD}
    Should Have Status    ${response}    200
    Should Have JSON Field    ${response}    title    Updated Robot Framework Test
    Should Have JSON Field    ${response}    id    1

Delete Post
    [Documentation]    Deletes post 1 and verifies a successful response.
    [Tags]    crud
    ${response}=    Delete Post    jsonplaceholder    1
    Should Have Status    ${response}    200

Get Posts By User
    [Documentation]    Retrieves ten posts for user 1 and validates response headers and data.
    [Tags]    regression
    ${response}=    Get Posts By User    jsonplaceholder    1

    Should Have Status    ${response}    200
    Should Have Header    ${response}    Content-Type    application/json

    VAR    ${posts}=    ${response.json()}
    Length Should Be    ${posts}    10

    FOR    ${post}    IN    @{posts}
        Should Be Equal As Integers    ${post}[userId]    1
    END

Validate Post Response Schema
    [Documentation]    Retrieves a post and validates the response against the repository JSON Schema.
    [Tags]    schema

    ${response}=    Get Post
    ...    jsonplaceholder
    ...    1

    Should Have Status    ${response}    200

    Validate Json Schema
    ...    ${response.json()}
    ...    ${CURDIR}/../../resources/schemas/post.schema.json
