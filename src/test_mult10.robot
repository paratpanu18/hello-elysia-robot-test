*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
# Inject the actual base URL through environment variable or configuration management
${BASE_URL}    http://localhost:3000

*** Test Cases ***

Mult10 with positive integer
    [Documentation]   Test the /mul10 endpoint with input 5
    Create Session    api    ${BASE_URL}
    ${response}=    GET On Session    api    /mul10/5
    Should Be Equal As Numbers    ${response.json()}    50

Mult10 with zero
    [Documentation]   Test the /mul10 endpoint with input 0
    Create Session    api    ${BASE_URL}
    ${response}=    GET On Session    api    /mul10/0
    Should Be Equal As Numbers    ${response.json()}    0

Mult10 with negative integer
    [Documentation]   Test the /mul10 endpoint with input -3
    Create Session    api    ${BASE_URL}
    ${response}=    GET On Session    api    /mul10/-3
    Should Be Equal As Numbers    ${response.json()}    -30

Mult10 with non-integer input
    [Documentation]   Test the /mul10 endpoint with non-integer input "abc"
    Create Session    api    ${BASE_URL}
    ${response}=    GET On Session    api    /mul10/abc       expected_status=400
    Should Be Equal As Strings    ${response.status_code}    400

Mult10 with large integer
    [Documentation]   Test the /mul10 endpoint with a large integer input 1000000
    Create Session    api    ${BASE_URL}
    ${response}=    GET On Session    api    /mul10/1000000
    Should Be Equal As Numbers    ${response.json()}    10000000

Mult10 with decimal input
    [Documentation]   Test the /mul10 endpoint with decimal input 3.14
    Create Session    api    ${BASE_URL}
    ${response}=    GET On Session    api    /mul10/3.5
    Should Be Equal As Numbers    ${response.json()}    35.0

Mult10 with no input
    [Documentation]   Test the /mul10 endpoint with no input
    Create Session    api    ${BASE_URL}
    ${response}=    GET On Session    api    /mul10/        expected_status=404

    Should Be Equal As Strings    ${response.status_code}    404