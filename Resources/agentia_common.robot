*** Settings ***
Documentation       Shared Agentia login helpers used by Salesforce, Google, and Microsoft flows.
Library             QForce
Resource            agentia_variables.robot


*** Keywords ***
Open Agentia Login Page
    [Documentation]    Opens a browser and navigates to the Agentia login URL.
    SetConfig           DefaultTimeout    ${DEFAULT_TIMEOUT}
    OpenBrowser         about:blank       ${BROWSER}
    GoTo                ${AGENTIA_LOGIN_URL}
    LogScreenshot

Verify Agentia Home Loaded
    [Documentation]    Confirms the Agentia home / product chooser is visible after login.
    VerifyText          ${AGENTIA_HOME_TEXT}    timeout=120s
    LogScreenshot

Handle Allow Access If Present
    [Documentation]    Clicks Allow on OAuth consent when shown (anchored on Deny).
    ${allow_visible}=   Run Keyword And Return Status
    ...                 VerifyText    Allow Access?    timeout=15s
    IF    ${allow_visible}
        ClickText       Allow    anchor=Deny    partial_match=false
    ELSE
        ${allow_btn}=   Run Keyword And Return Status
        ...             VerifyText    Allow    timeout=5s
        IF    ${allow_btn}
            ClickText   Allow    anchor=Deny
        END
    END

Close Browser Session
    CloseAllBrowsers
