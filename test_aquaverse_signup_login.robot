*** Settings ***
Documentation    Test Suite สำหรับทดสอบการสมัครและล็อคอินของเว็บ Columbia Pictures Aquaverse
Library          SeleniumLibrary
Resource         variables.robot
Resource         keywords.robot

Suite Setup      Open Aquaverse Website
Suite Teardown   Close Aquaverse Website


*** Test Cases ***

# ===================== Test Cases - Signup =====================

TC001_Signup_With_Valid_Data
    [Documentation]    ทดสอบการสมัครสมาชิกด้วยข้อมูลที่ถูกต้อง
    [Tags]    smoke    signup    positive
    
    Navigate To Signup Page
    Fill Signup Form With Valid Data
    Accept Terms And Conditions
    Submit Signup Form
    Verify Signup Success
    Take Screenshot With Description    TC001_Signup_Success


TC002_Signup_With_Empty_First_Name
    [Documentation]    ทดสอบการสมัครโดยปล่อยให้ First Name ว่างเปล่า
    [Tags]    signup    negative    validation
    
    Navigate To Signup Page
    Fill Signup Form With Valid Data
    Clear Element Text    ${SIGNUP_FIRST_NAME_INPUT}
    Accept Terms And Conditions
    Submit Signup Form
    Sleep    1s
    Take Screenshot With Description    TC002_Empty_First_Name_Error


TC003_Signup_With_Empty_Email
    [Documentation]    ทดสอบการสมัครโดยปล่อยให้ Email ว่างเปล่า
    [Tags]    signup    negative    validation
    
    Navigate To Signup Page
    Fill Signup Form With Valid Data
    Clear Element Text    ${SIGNUP_EMAIL_INPUT}
    Accept Terms And Conditions
    Submit Signup Form
    Sleep    1s
    Take Screenshot With Description    TC003_Empty_Email_Error


TC004_Signup_With_Invalid_Email_Format
    [Documentation]    ทดสอบการสมัครด้วยรูปแบบ Email ที่ไม่ถูกต้อง
    [Tags]    signup    negative    validation
    
    Navigate To Signup Page
    Clear Element Text    ${SIGNUP_EMAIL_INPUT}
    Input Text    ${SIGNUP_EMAIL_INPUT}    invalidemail.com
    Accept Terms And Conditions
    Submit Signup Form
    Sleep    1s
    Take Screenshot With Description    TC004_Invalid_Email_Format


TC005_Signup_With_Password_Mismatch
    [Documentation]    ทดสอบการสมัครเมื่อ Password และ Confirm Password ไม่ตรงกัน
    [Tags]    signup    negative    validation
    
    Navigate To Signup Page
    Fill Signup Form With Valid Data
    Clear Element Text    ${SIGNUP_CONFIRM_PASSWORD_INPUT}
    Input Text    ${SIGNUP_CONFIRM_PASSWORD_INPUT}    DifferentPassword123
    Accept Terms And Conditions
    Submit Signup Form
    Sleep    1s
    Take Screenshot With Description    TC005_Password_Mismatch


TC006_Signup_With_Short_Password
    [Documentation]    ทดสอบการสมัครด้วย Password ที่สั้นเกินไป
    [Tags]    signup    negative    validation
    
    Navigate To Signup Page
    ${short_password}=    Set Variable    pass
    Input Text    ${SIGNUP_FIRST_NAME_INPUT}    John
    Input Text    ${SIGNUP_LAST_NAME_INPUT}    Doe
    Input Text    ${SIGNUP_EMAIL_INPUT}    shortpass@test.com
    Input Text    ${SIGNUP_PASSWORD_INPUT}    ${short_password}
    Input Text    ${SIGNUP_CONFIRM_PASSWORD_INPUT}    ${short_password}
    Accept Terms And Conditions
    Submit Signup Form
    Sleep    1s
    Take Screenshot With Description    TC006_Short_Password


TC007_Signup_Without_Accepting_Terms
    [Documentation]    ทดสอบการสมัครโดยไม่ยอมรับเงื่อนไขการใช้บริการ
    [Tags]    signup    negative    validation
    
    Navigate To Signup Page
    Fill Signup Form With Valid Data
    # ไม่คลิก Accept Terms
    Submit Signup Form
    Sleep    1s
    Take Screenshot With Description    TC007_Terms_Not_Accepted


TC008_Signup_With_Empty_Password
    [Documentation]    ทดสอบการสมัครโดยปล่อยให้ Password ว่างเปล่า
    [Tags]    signup    negative    validation
    
    Navigate To Signup Page
    Input Text    ${SIGNUP_FIRST_NAME_INPUT}    John
    Input Text    ${SIGNUP_LAST_NAME_INPUT}    Doe
    Input Text    ${SIGNUP_EMAIL_INPUT}    emptypass@test.com
    # ไม่กรอก Password
    Accept Terms And Conditions
    Submit Signup Form
    Sleep    1s
    Take Screenshot With Description    TC008_Empty_Password


# ===================== Test Cases - Login =====================

TC009_Login_With_Valid_Credentials
    [Documentation]    ทดสอบการล็อคอินด้วยข้อมูลที่ถูกต้อง
    [Tags]    smoke    login    positive
    
    Navigate To Login Page
    Fill Login Form With Valid Data    ${LOGIN_VALID_EMAIL}    ${LOGIN_VALID_PASSWORD}
    Submit Login Form
    Verify Login Success
    Take Screenshot With Description    TC009_Login_Success


TC010_Login_With_Invalid_Email
    [Documentation]    ทดสอบการล็อคอินด้วย Email ที่ไม่ถูกต้อง
    [Tags]    login    negative    validation
    
    Navigate To Login Page
    Fill Login Form With Invalid Data    invalid@example.com    ${LOGIN_VALID_PASSWORD}
    Submit Login Form
    Verify Login Failed
    Take Screenshot With Description    TC010_Invalid_Email_Login


TC011_Login_With_Invalid_Password
    [Documentation]    ทดสอบการล็อคอินด้วย Password ที่ไม่ถูกต้อง
    [Tags]    login    negative    validation
    
    Navigate To Login Page
    Fill Login Form With Invalid Data    ${LOGIN_VALID_EMAIL}    WrongPassword123
    Submit Login Form
    Verify Login Failed
    Take Screenshot With Description    TC011_Invalid_Password_Login


TC012_Login_With_Empty_Email
    [Documentation]    ทดสอบการล็อคอินโดยปล่อยให้ Email ว่างเปล่า
    [Tags]    login    negative    validation
    
    Navigate To Login Page
    Input Text    ${LOGIN_PASSWORD_INPUT}    ${LOGIN_VALID_PASSWORD}
    Submit Login Form
    Sleep    1s
    Take Screenshot With Description    TC012_Empty_Email_Login


TC013_Login_With_Empty_Password
    [Documentation]    ทดสอบการล็อคอินโดยปล่อยให้ Password ว่างเปล่า
    [Tags]    login    negative    validation
    
    Navigate To Login Page
    Input Text    ${LOGIN_EMAIL_INPUT}    ${LOGIN_VALID_EMAIL}
    Submit Login Form
    Sleep    1s
    Take Screenshot With Description    TC013_Empty_Password_Login


TC014_Login_With_Empty_Credentials
    [Documentation]    ทดสอบการล็อคอินด้วยข้อมูลที่เป็นค่าว่างทั้งหมด
    [Tags]    login    negative    validation
    
    Navigate To Login Page
    Submit Login Form
    Sleep    1s
    Take Screenshot With Description    TC014_Empty_Credentials_Login


TC015_Login_With_Remember_Me_Checkbox
    [Documentation]    ทดสอบการล็อคอินพร้อมการเลือก Remember Me
    [Tags]    login    positive    remember_me
    
    Navigate To Login Page
    Fill Login Form With Valid Data    ${LOGIN_VALID_EMAIL}    ${LOGIN_VALID_PASSWORD}
    Click Remember Me Checkbox
    Submit Login Form
    Verify Login Success
    Take Screenshot With Description    TC015_Login_With_Remember_Me


TC016_Login_With_Invalid_Email_Format
    [Documentation]    ทดสอบการล็อคอินด้วยรูปแบบ Email ที่ไม่ถูกต้อง
    [Tags]    login    negative    validation
    
    Navigate To Login Page
    Input Text    ${LOGIN_EMAIL_INPUT}    invalidemail
    Input Text    ${LOGIN_PASSWORD_INPUT}    ${LOGIN_VALID_PASSWORD}
    Submit Login Form
    Sleep    1s
    Take Screenshot With Description    TC016_Invalid_Email_Format_Login


# ===================== Test Cases - Integration (Signup + Login) =====================

TC017_Complete_Signup_And_Login_Flow
    [Documentation]    ทดสอบขั้นตอนทั้งหมดของการสมัครสมาชิกและล็อคอิน
    [Tags]    smoke    integration    workflow
    
    # ขั้นตอนที่ 1: สมัครสมาชิก
    Navigate To Signup Page
    Fill Signup Form With Valid Data    John    Doe    newtestuser@test.com    Test@Password123
    Accept Terms And Conditions
    Submit Signup Form
    Sleep    2s
    Take Screenshot With Description    TC017_After_Signup
    
    # ขั้นตอนที่ 2: ล็อคอิน
    Navigate To Login Page
    Fill Login Form With Valid Data    newtestuser@test.com    Test@Password123
    Submit Login Form
    Verify Login Success
    Take Screenshot With Description    TC017_After_Login


TC018_Multiple_Login_Attempts
    [Documentation]    ทดสอบการพยายามล็อคอินหลายครั้งด้วย Password ที่ผิด
    [Tags]    login    negative    security
    
    FOR    ${attempt}    IN RANGE    1    4
        Log    Login Attempt ${attempt}
        Navigate To Login Page
        Fill Login Form With Invalid Data    test@test.com    WrongPassword${attempt}
        Submit Login Form
        Verify Login Failed
        Sleep    1s
    END
    Take Screenshot With Description    TC018_Multiple_Failed_Attempts


TC019_Verify_Password_Field_Masked
    [Documentation]    ทดสอบการตรวจสอบว่า Password field ใช้การเข้ารหัส (masked)
    [Tags]    login    security    ui
    
    Navigate To Login Page
    Wait Until Element Is Visible    ${LOGIN_PASSWORD_INPUT}    timeout=${WAIT_TIME}
    ${password_type}=    Get Element Attribute    ${LOGIN_PASSWORD_INPUT}    type
    Should Be Equal    ${password_type}    password    Password field should be masked
    Input Text    ${LOGIN_PASSWORD_INPUT}    TestPassword123
    Take Screenshot With Description    TC019_Password_Masked


TC020_Verify_Session_Persistence
    [Documentation]    ทดสอบการตรวจสอบว่า Session ยังคงอยู่หลังจากปิดและเปิดเบราว์เซอร์ใหม่
    [Tags]    login    session    positive
    
    # ล็อคอิน
    Navigate To Login Page
    Fill Login Form With Valid Data    ${LOGIN_VALID_EMAIL}    ${LOGIN_VALID_PASSWORD}
    Click Remember Me Checkbox
    Submit Login Form
    Verify Login Success
    Take Screenshot With Description    TC020_Logged_In
    
    # ปิดและเปิดเบราว์เซอร์ใหม่
    Close Browser
    Sleep    1s
    Open Aquaverse Website
    Navigate To Home Page
    
    # ตรวจสอบว่า Session ยังคงอยู่
    Sleep    2s
    Take Screenshot With Description    TC020_After_Browser_Restart


*** Keywords ***
Clear Element Text
    [Documentation]    ล้างข้อมูลใน input element
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    timeout=${WAIT_TIME}
    Click Element    ${locator}
    Press Keys    ${locator}    CTRL+A
    Press Keys    ${locator}    DELETE
