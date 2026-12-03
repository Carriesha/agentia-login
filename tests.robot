*** Settings ***
Documentation       Agentia login coverage for Salesforce, Google, and Microsoft SSO.
...                 Each case opens a fresh browser, runs one provider login, then closes.
...
...                 In CRT QEditor, either keep this Resources/ layout or paste each
...                 resource into sibling files named Salesforce Login / Google Login /
...                 Microsoft Login and update the Resource paths below to match.

Library             QForce
Resource            Resources/agentia_variables.robot
Resource            Resources/agentia_common.robot
Resource            Resources/salesforce_login.robot
Resource            Resources/google_login.robot
Resource            Resources/microsoft_login.robot


*** Test Cases ***
Login With Salesforce
    [Documentation]    Signs into Agentia using Salesforce SSO.
    [Tags]              login    salesforce
    [Teardown]          Close Browser Session
    Login To Agentia Via Salesforce

Login With Google
    [Documentation]    Signs into Agentia using Google SSO.
    [Tags]              login    google
    [Teardown]          Close Browser Session
    Login To Agentia Via Google

Login With Microsoft
    [Documentation]    Signs into Agentia using Microsoft SSO.
    [Tags]              login    microsoft
    [Teardown]          Close Browser Session
    Login To Agentia Via Microsoft
