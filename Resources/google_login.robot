*** Settings ***
Documentation       Agentia login via Google SSO.
Library             QForce
Resource            agentia_variables.robot
Resource            agentia_common.robot


*** Keywords ***
Login To Agentia Via Google
    [Documentation]    Opens Agentia login, chooses Google SSO, completes Google
    ...                account sign-in, then lands on Agentia home.
    [Arguments]         ${email}=${GOOGLE_EMAIL}    ${password}=${GOOGLE_PASSWORD}
    Open Agentia Login Page
    Click Google Login Option
    Complete Google Account Login    ${email}    ${password}
    Handle Allow Access If Present
    Verify Agentia Home Loaded

Click Google Login Option
    [Documentation]    Clicks the Google SSO button. Label text can vary by page version.
    ${continue_g}=      Run Keyword And Return Status
    ...                 VerifyText    Continue with Google    timeout=10s
    IF    ${continue_g}
        ClickText       Continue with Google
        RETURN
    END
    ${login_g}=         Run Keyword And Return Status
    ...                 VerifyText    Log in with Google    timeout=5s
    IF    ${login_g}
        ClickText       Log in with Google
        RETURN
    END
    ${sign_g}=          Run Keyword And Return Status
    ...                 VerifyText    Sign in with Google    timeout=5s
    IF    ${sign_g}
        ClickText       Sign in with Google
        RETURN
    END
    ClickText           Google

Complete Google Account Login
    [Documentation]    Standard Google identity flow: email -> Next -> password -> Next.
    ...                Account chooser and consent screens are handled when present.
    [Arguments]         ${email}    ${password}
    ${chooser}=         Run Keyword And Return Status
    ...                 VerifyText    Choose an account    timeout=8s
    IF    ${chooser}
        ${known}=       Run Keyword And Return Status
        ...             VerifyText    ${email}    timeout=3s
        IF    ${known}
            ClickText   ${email}
        ELSE
            ClickText   Use another account
            TypeText    Email or phone    ${email}    timeout=${DEFAULT_TIMEOUT}
            ClickText   Next
        END
    ELSE
        VerifyText      Email or phone    timeout=${DEFAULT_TIMEOUT}
        TypeText        Email or phone    ${email}
        ClickText       Next
    END

    VerifyText          Enter your password    timeout=20s
    TypeSecret          Enter your password    ${password}    timeout=${DEFAULT_TIMEOUT}
    ClickText           Next
    Sleep               3s

    ${continue}=        Run Keyword And Return Status
    ...                 VerifyText    Continue    timeout=5s
    IF    ${continue}
        ClickText       Continue
    END
