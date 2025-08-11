*** Settings ***
Documentation     API Testing for Reqres - GET Single User and POST Create User
Library           RequestsLibrary
Library           Collections
Resource          variables.robot
Resource          keywords.robot

*** Test Cases ***
GET - Get Single User Successfully
    [Tags]    GET
    Given Create Session To Reqres    ${BASE_URL}
    When GET Single User             ${SINGLE_USER}
    And Parse JSON Response
    Then Validate Status Code        200
    Then Should Contain Key          ${resp_json}    data

POST - Create User Successfully
    [Tags]    POST
    Given Create Session To Reqres    ${BASE_URL}
    When POST Create User            ${CREATE_USER}    ${USER_NAME}    ${USER_JOB}
    And Parse JSON Response
    Then Validate Status Code        201
    Then Should Contain Key          ${resp_json}    id
    Should Be Equal             ${resp_json["name"]}    ${USER_NAME}
    Should Be Equal             ${resp_json["job"]}     ${USER_JOB}
    