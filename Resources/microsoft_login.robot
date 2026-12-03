*** Settings ***
Documentation       Agentia login via Microsoft SSO.
Library             QForce
Resource            agentia_variables.robot
Resource            agentia_common.robot


*** Keywords ***
Login To Agentia Via Microsoft
    [Documentation]    Opens Agentia login, chooses Microsoft SSO, completes
    ...                Microsoft account / Entra ID sign-in, then lands on home.
    [Arguments]         ${email}=${MS_EMAIL}    ${password}=${MS_PASSWORD}
    Open Agentia Login Page
    Click Microsoft Login Option
    Complete Microsoft Account Login    ${email}    ${password}
    Handle Allow Access If Present
    Verify Agentia Home Loaded

Click Microsoft Login Option
    [Documentation]    Clicks the Microsoft SSO button. Label text can vary by page version.
    ${continue_ms}=     Run Keyword And Return Status
    ...                 VerifyText    Continue with Microsoft    timeout=10s
    IF    ${continue_ms}
        ClickText       Continue with Microsoft
        RETURN
    END
    ${login_ms}=        Run Keyword And Return Status
    ...                 VerifyText    Log in with Microsoft    timeout=5s
    IF    ${login_ms}
        ClickText       Log in with Microsoft
        RETURN
    END
    ${sign_ms}=         Run Keyword And Return Status
    ...                 VerifyText    Sign in with Microsoft    timeout=5s
    IF    ${sign_ms}
        ClickText       Sign in with Microsoft
        RETURN
    END
    ClickText           Microsoft

Complete Microsoft Account Login
    [Documentation]    Microsoft / Entra ID flow: email -> Next -> password -> Sign in.
    ...                Handles Stay signed in? and optional Work/School vs Personal picker.
    [Arguments]         ${email}    ${password}
    ${picker}=          Run Keyword And Return Status
    ...                 VerifyText    Pick an account    timeout=8s
    IF    ${picker}
        ${known}=       Run Keyword And Return Status
        ...             VerifyText    ${email}    timeout=3s
        IF    ${known}
            ClickText   ${email}
        ELSE
            ClickText   Use another account
            TypeText    Email, phone, or Skype    ${email}    timeout=${DEFAULT_TIMEOUT}
            ClickText   Next
        END
    ELSE
        ${email_label}=     Run Keyword And Return Status
        ...                 VerifyText    Email, phone, or Skype    timeout=10s
        IF    ${email_label}
            TypeText        Email, phone, or Skype    ${email}
        ELSE
            TypeText        Enter your email, phone, or Skype.    ${email}
        END
        ClickText           Next
    END

    VerifyText          Enter password    timeout=20s
    TypeSecret          Enter password    ${password}    timeout=${DEFAULT_TIMEOUT}

    ${has_signin}=      Run Keyword And Return Status
    ...                 VerifyText    Sign in    timeout=5s
    IF    ${has_signin}
        ClickText       Sign in
    ELSE
        ClickText       Next
    END
    Sleep               3s

    ${stay_signed_in}=  Run Keyword And Return Status
    ...                 VerifyText    Stay signed in?    timeout=8s
    IF    ${stay_signed_in}
        ClickText       No
    END
