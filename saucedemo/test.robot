*** Settings ***
Documentation   Web Testing for SauceDemo - Login and Checkout
Library    SeleniumLibrary
Resource   keywords.robot
Resource   variables.robot
Test Teardown    Close Browser

*** Test Cases ***
Invalid Login
    [Tags]    negative
    Given Open Browser To Login Page
    And Input Username    locked_out_user
    And Input Password    secret_sauce
    And Submit Login Button
    Then Verify Error Message

Valid Login
    [Tags]    positive
    Given Open Browser To Login Page
    And Input Username    standard_user
    And Input Password    secret_sauce
    And Submit Login Button
    Then Verify Success Message

Checkout Process
    [Tags]    checkout
    Given Open Browser To Login Page
    And Input Username    standard_user    
    And Input Password    secret_sauce
    And Submit Login Button
    When Checkout The Bagpack
    And Fill Checkout Form    Hendra    RG    12345
    Then Verify Payment Information