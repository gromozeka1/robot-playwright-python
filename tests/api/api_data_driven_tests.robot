*** Settings ***
Documentation    Demonstrates template-based API data-driven post creation.
Resource          ../../resources/keywords/api_keywords.resource
Resource          ../../resources/keywords/posts_keywords.resource
Variables         ../../variables/api_config.py
Variables         ../../variables/test_data.py

Suite Setup       Create API Session    jsonplaceholder    ${API_BASE_URL}
Suite Teardown    Delete API Session
Test Template     Create Post And Validate Response
Test Tags         api    crud    data-driven
Metadata          Component    REST API


*** Test Cases ***
Create First API Post
    [Documentation]    Creates a post using the first payload and validates the response.
    ${CREATE_POST_TEST_CASES}[0]

Create Second API Post
    [Documentation]    Creates a post using the second payload and validates the response.
    ${CREATE_POST_TEST_CASES}[1]

Create Third API Post
    [Documentation]    Creates a post using the third payload and validates the response.
    ${CREATE_POST_TEST_CASES}[2]
