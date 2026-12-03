*** Settings ***
Documentation       Agentia login via Salesforce SSO.
...                 Reuses classic vs identity-first username/password handling,
...                 plus optional MFA or email verification from the starter block.
Library             QForce
Resource            agentia_variables.robot
Resource            agentia_common.robot


*** Keywords ***
Login To Agentia Via Salesforce
    [Documentation]    Opens Agentia login, chooses Salesforce SSO, completes
    ...                username/password (and MFA/email if shown), then lands on home.
    [Arguments]         ${org_username}=${SF_USERNAME}    ${org_password}=${SF_PASSWORD}    ${org_mfa}=${SF_MFA_SECRET}
    Open Agentia Login Page
    Click Salesforce Login Option
    Complete Salesforce Username Password Login    ${org_username}    ${org_password}
    Handle Salesforce MFA Or Email Verification    ${org_username}    ${org_mfa}
    Handle Allow Access If Present
    Verify Agentia Home Loaded

Click Salesforce Login Option
    [Documentation]    Clicks the Salesforce SSO button. Label text can vary by page version.
    ${continue_sf}=     Run Keyword And Return Status
    ...                 VerifyText    Continue with Salesforce    timeout=10s
    IF    ${continue_sf}
        ClickText       Continue with Salesforce
        RETURN
    END
    ${connect_sf}=      Run Keyword And Return Status
    ...                 VerifyText    Connect with Salesforce    timeout=5s
    IF    ${connect_sf}
        ClickText       Connect with Salesforce
        RETURN
    END
    ${login_sf}=        Run Keyword And Return Status
    ...                 VerifyText    Log in with Salesforce    timeout=5s
    IF    ${login_sf}
        ClickText       Log in with Salesforce
        RETURN
    END
    ClickText           Salesforce

Switch To Username Login If Email Login Shown
    [Documentation]    Some Salesforce identity pages start with email-only login.
    ...                Switch to username login when that option is offered.
    ${use_username}=    Run Keyword And Return Status
    ...                 VerifyText    Log in with a username    timeout=3s
    IF    ${use_username}
        ClickText       Log in with a username
        RETURN
    END
    ${username_link}=   Run Keyword And Return Status
    ...                 VerifyText    Use username instead    timeout=2s
    IF    ${username_link}
        ClickText       Use username instead
    END

Complete Salesforce Username Password Login
    [Documentation]    Handles classic (username+password together) and identity-first
    ...                split-screen (username -> Next/Log In -> password) flows.
    [Arguments]         ${org_username}    ${org_password}
    Switch To Username Login If Email Login Shown
    VerifyElement       ${USERNAME_WEBELEMENT}    timeout=${DEFAULT_TIMEOUT}
    TypeText            ${USERNAME_WEBELEMENT}    ${org_username}    timeout=${DEFAULT_TIMEOUT}

    ${is_classic}=      Run Keyword And Return Status
    ...                 VerifyElement    ${PASSWORD_WEBELEMENT}    timeout=3s

    IF    not ${is_classic}
        ${has_next}=        Run Keyword And Return Status
        ...                 VerifyText    Next    timeout=2s
        ${has_sandbox}=     Run Keyword And Return Status
        ...                 VerifyText    Log In to Sandbox    timeout=2s
        IF    ${has_next}
            ClickText       Next
        ELSE IF    ${has_sandbox}
            ClickText       Log In to Sandbox
        ELSE
            ClickText       Log In
        END
        VerifyElement       ${PASSWORD_WEBELEMENT}    timeout=15s
    END

    TypeSecret          ${PASSWORD_WEBELEMENT}    ${org_password}    timeout=${DEFAULT_TIMEOUT}
    ${has_sandbox_final}=   Run Keyword And Return Status
    ...                     VerifyText    Log In to Sandbox    timeout=2s
    IF    ${has_sandbox_final}
        ClickText           Log In to Sandbox
    ELSE
        ClickText           Log In
    END
    Sleep               5s

Handle Salesforce MFA Or Email Verification
    [Documentation]    Prefers TOTP MFA when ``org_mfa`` is set; otherwise tries
    ...                mailbox verification when mail-reader vars are configured.
    [Arguments]         ${org_username}    ${org_mfa}=${EMPTY}
    ${mfa_field}=       Run Keyword And Return Status
    ...                 VerifyText    Verification Code    timeout=15s
    IF    not ${mfa_field}
        RETURN
    END

    ${has_mfa_secret}=  Evaluate    '''${org_mfa}''' not in ('', '${EMPTY}', 'None')
    IF    ${has_mfa_secret}
        ${otp}=         GetOTP    ${org_username}    ${org_mfa}
        TypeText        Verification Code    ${otp}
        ClickText       Verify
        ${bad_code}=    Run Keyword And Return Status
        ...             VerifyText    Error:    timeout=2s
        IF    ${bad_code}
            Sleep       40s
            ${otp2}=    GetOTP    ${org_username}    ${org_mfa}
            TypeText    Verification Code    ${otp2}
            ClickText   Verify
        END
        RETURN
    END

    ${has_mail}=        Evaluate    '''${MAIL_READER_EMAIL}''' not in ('', '${EMPTY}', 'None') and '''${MAIL_READER_APP_PASSWORD}''' not in ('', '${EMPTY}', 'None')
    IF    ${has_mail}
        ${verification_code}=   Get Verification Code
        ...                     ${MAIL_READER_EMAIL}
        ...                     ${MAIL_READER_APP_PASSWORD}
        ...                     ${org_username}
        Log                     ${verification_code}    console=true
        TypeText                Verification Code    ${verification_code}
        ClickText               Verify    timeout=10s
    ELSE
        Fail    Salesforce asked for a verification code but neither SF_MFA_SECRET nor mail-reader variables were set.
    END
