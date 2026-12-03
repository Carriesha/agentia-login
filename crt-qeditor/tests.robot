*** Settings ***
Documentation       Agentia login coverage for Salesforce, Google, and Microsoft SSO.
...                 Paste these sibling files into CRT QEditor under All Files.

Library             QForce
Resource            agentia_variables.robot
Resource            agentia_common.robot
Resource            Salesforce Login.robot
Resource            Google Login.robot
Resource            Microsoft Login.robot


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
