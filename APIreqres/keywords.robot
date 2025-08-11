*** Keywords ***

Create Session To Reqres
    [Arguments]    ${base_url}
    &{headers}=    Create Dictionary    x-api-key=reqres-free-v1   Content-Type=application/json
    Create Session    reqres    ${base_url}    headers=${headers}

GET Single User
    [Arguments]    ${endpoint}
    ${response}=    GET On Session    reqres    ${endpoint}
    Set Test Variable    ${response}    ${response}

POST Create User
    [Arguments]    ${endpoint}    ${name}    ${job}
    ${body}=    Create Dictionary    name=${name}    job=${job}
    ${response}=    POST On Session    reqres    ${endpoint}    json=${body}
    Set Test Variable    ${response}    ${response}

Validate Status Code
    [Arguments]    ${expected_status}
    Should Be Equal As Integers    ${response.status_code}    ${expected_status}

Parse JSON Response
    ${resp_json}=    Evaluate    $response.json()
    Set Test Variable    ${resp_json}    ${resp_json}


Should Contain Key
    [Arguments]    ${dictionary}    ${key}
    Dictionary Should Contain Key    ${dictionary}    ${key}
