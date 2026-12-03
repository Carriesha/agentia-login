*** Variables ***
# --- General ---
# Docs also use https://login.copado.com; app.copado.com/login redirects to the same flow.
${AGENTIA_LOGIN_URL}            https://app.copado.com/login
${BROWSER}                      chrome
${DEFAULT_TIMEOUT}              40s

# --- Salesforce login page element locators ---
${USERNAME_WEBELEMENT}          //input[@id\="username"]
${PASSWORD_WEBELEMENT}          //input[@id\="password"]

# --- Salesforce SSO (set on the CRT job; mark secrets as sensitive) ---
${SF_USERNAME}                  ${EMPTY}
${SF_PASSWORD}                  ${EMPTY}
${SF_MFA_SECRET}                ${EMPTY}

# --- Google SSO ---
${GOOGLE_EMAIL}                 ${EMPTY}
${GOOGLE_PASSWORD}              ${EMPTY}

# --- Microsoft SSO ---
${MS_EMAIL}                     ${EMPTY}
${MS_PASSWORD}                  ${EMPTY}

# --- Optional email-verification mailbox (Salesforce email MFA) ---
# Do not hardcode mailbox passwords in scripts. Set on the CRT job.
${MAIL_READER_EMAIL}            ${EMPTY}
${MAIL_READER_APP_PASSWORD}     ${EMPTY}

# --- Post-login landing check ---
# Agentia home shows product tiles after a successful sign-in.
${AGENTIA_HOME_TEXT}            Pipeline
