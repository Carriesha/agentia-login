*** Variables ***
${AGENTIA_LOGIN_URL}            https://app.copado.com/login
${BROWSER}                      chrome
${DEFAULT_TIMEOUT}              40s

${USERNAME_WEBELEMENT}          //input[@id\="username"]
${PASSWORD_WEBELEMENT}          //input[@id\="password"]

${SF_USERNAME}                  ${EMPTY}
${SF_PASSWORD}                  ${EMPTY}
${SF_MFA_SECRET}                ${EMPTY}

${GOOGLE_EMAIL}                 ${EMPTY}
${GOOGLE_PASSWORD}              ${EMPTY}

${MS_EMAIL}                     ${EMPTY}
${MS_PASSWORD}                  ${EMPTY}

${MAIL_READER_EMAIL}            ${EMPTY}
${MAIL_READER_APP_PASSWORD}     ${EMPTY}

${AGENTIA_HOME_TEXT}            Pipeline
