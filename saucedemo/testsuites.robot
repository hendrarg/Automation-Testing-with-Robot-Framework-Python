*** Settings ***
Library    SeleniumLibrary
Resource   keywords.robot
Resource   variables.robot
Test Teardown    Close Browser

*** Test Cases ***
Invalid Login
    Open Browser To Login Page
    Input Username    locked_out_user
    Input Password    secret_sauce
    Submit Login Button
    Verify Error Message

Valid Login
    Open Browser To Login Page
    Input Username    standard_user
    Input Password    secret_sauce
    Submit Login Button
    Verify Success Message