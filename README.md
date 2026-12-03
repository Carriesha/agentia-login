# Agentia Login CRT

Copado Robotic Testing (CRT) scripts for signing into Agentia at
`https://app.copado.com/login` using Salesforce, Google, or Microsoft SSO.

## Layout

```
tests.robot                      Suite that calls each login type
Resources/
  agentia_variables.robot        URL, timeouts, credential placeholders
  agentia_common.robot           Open browser, Allow Access, home check
  salesforce_login.robot         Salesforce SSO keywords
  google_login.robot             Google SSO keywords
  microsoft_login.robot          Microsoft SSO keywords
crt-qeditor/                     Flat copies named for paste into CRT QEditor
```

Use `Resources/` + root `tests.robot` as the source of truth.
Use `crt-qeditor/` when pasting sibling files into an existing CRT QEditor project.

## CRT job variables

Set these on the test job. Mark passwords and secrets as sensitive.

| Variable | Used by |
| --- | --- |
| `SF_USERNAME` | Salesforce SSO |
| `SF_PASSWORD` | Salesforce SSO |
| `SF_MFA_SECRET` | Salesforce TOTP (optional) |
| `GOOGLE_EMAIL` | Google SSO |
| `GOOGLE_PASSWORD` | Google SSO |
| `MS_EMAIL` | Microsoft SSO |
| `MS_PASSWORD` | Microsoft SSO |
| `MAIL_READER_EMAIL` | Salesforce email verification (optional) |
| `MAIL_READER_APP_PASSWORD` | Salesforce email verification (optional) |

## Test cases

| Test | Tag | Keyword |
| --- | --- | --- |
| Login With Salesforce | `login`, `salesforce` | `Login To Agentia Via Salesforce` |
| Login With Google | `login`, `google` | `Login To Agentia Via Google` |
| Login With Microsoft | `login`, `microsoft` | `Login To Agentia Via Microsoft` |

Each case opens its own browser session and tears it down afterward.
