*** Variables ***
# URL
${BASE_URL}                     https://columbiapicturesaquaverse.com/
${LOGIN_URL}                    https://columbiapicturesaquaverse.com/login

# Browser
${BROWSER}                      Chrome
${WAIT_TIME}                    10s

# Test Data - Signup
${SIGNUP_USERNAME}              testuser123
${SIGNUP_EMAIL}                 testuser123@test.com
${SIGNUP_PASSWORD}              Test@1234Pass
${SIGNUP_CONFIRM_PASSWORD}      Test@1234Pass
${SIGNUP_FIRST_NAME}            John
${SIGNUP_LAST_NAME}             Doe

# Test Data - Login
${LOGIN_VALID_EMAIL}            ${SIGNUP_EMAIL}
${LOGIN_VALID_PASSWORD}         ${SIGNUP_PASSWORD}
${LOGIN_INVALID_EMAIL}          invalid@test.com
${LOGIN_INVALID_PASSWORD}       WrongPassword123

# Page Locators - Home Page
${HOME_SIGNUP_BUTTON}           xpath=//a[contains(text(), 'Sign Up')] | xpath=//button[contains(text(), 'Sign Up')]
${HOME_LOGIN_BUTTON}            xpath=//a[contains(text(), 'Log In')] | xpath=//button[contains(text(), 'Log In')]

# Page Locators - Signup Page
${SIGNUP_FIRST_NAME_INPUT}      xpath=//input[@name='firstName'] | xpath=//input[@placeholder='First Name']
${SIGNUP_LAST_NAME_INPUT}       xpath=//input[@name='lastName'] | xpath=//input[@placeholder='Last Name']
${SIGNUP_EMAIL_INPUT}           xpath=//input[@type='email'][@name='email'] | xpath=//input[@type='email']
${SIGNUP_PASSWORD_INPUT}        xpath=//input[@type='password'][@name='password'] | xpath=//input[@type='password'][1]
${SIGNUP_CONFIRM_PASSWORD_INPUT}    xpath=//input[@type='password'][@name='confirmPassword'] | xpath=//input[@type='password'][2]
${SIGNUP_USERNAME_INPUT}        xpath=//input[@name='username'] | xpath=//input[@placeholder='Username']
${SIGNUP_SUBMIT_BUTTON}         xpath=//button[@type='submit'][contains(text(), 'Sign Up')] | xpath=//button[contains(text(), 'Create Account')]
${SIGNUP_TERMS_CHECKBOX}        xpath=//input[@type='checkbox'][@name='agreeTerms'] | xpath=//input[@type='checkbox']
${SIGNUP_SUCCESS_MESSAGE}       xpath=//*[contains(text(), 'successfully')] | xpath=//*[contains(text(), 'Success')]

# Page Locators - Login Page
${LOGIN_EMAIL_INPUT}            xpath=//input[@type='email']
${LOGIN_PASSWORD_INPUT}         xpath=//input[@type='password']
${LOGIN_SUBMIT_BUTTON}          xpath=//button[@type='submit'][contains(text(), 'Log In')] | xpath=//button[contains(text(), 'Login')]
${LOGIN_SUCCESS_MESSAGE}        xpath=//*[contains(text(), 'Welcome')] | xpath=//*[contains(text(), 'Dashboard')]
${LOGIN_ERROR_MESSAGE}          xpath=//*[contains(text(), 'Invalid')] | xpath=//*[contains(text(), 'error')]
${LOGIN_REMEMBER_ME_CHECKBOX}   xpath=//input[@type='checkbox'][@name='rememberMe']

# Error Messages
${ERROR_INVALID_EMAIL}          xpath=//*[contains(text(), 'invalid')] | xpath=//*[contains(text(), 'email')]
${ERROR_PASSWORD_MISMATCH}      xpath=//*[contains(text(), 'password')] | xpath=//*[contains(text(), 'match')]
${ERROR_SHORT_PASSWORD}         xpath=//*[contains(text(), 'password')] | xpath=//*[contains(text(), 'character')]
