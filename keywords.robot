*** Settings ***
Library    SeleniumLibrary
Library    String
Resource   variables.robot

*** Keywords ***
# ==================== Browser Setup ====================
Open Aquaverse Website
    [Documentation]    เปิดเว็บไซต์ Aquaverse
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    xpath=//*    timeout=${WAIT_TIME}

Close Aquaverse Website
    [Documentation]    ปิดเบราว์เซอร์
    Close Browser

# ==================== Navigation ====================
Navigate To Home Page
    [Documentation]    นำทางไปยังหน้าแรก
    Go To    ${BASE_URL}
    Wait Until Page Loads

Navigate To Login Page
    [Documentation]    นำทางไปยังหน้า Login
    Go To    ${LOGIN_URL}
    Wait Until Page Loads

Navigate To Signup Page
    [Documentation]    นำทางไปยังหน้า Signup
    Go To    ${BASE_URL}/signup
    Wait Until Page Loads

Wait Until Page Loads
    [Documentation]    รอจนกว่าหน้าจะโหลดเสร็จ
    Sleep    2s

# ==================== Signup Keywords ====================
Fill Signup Form With Valid Data
    [Documentation]    กรอกแบบฟอร์ม Signup ด้วยข้อมูลที่ถูกต้อง
    [Arguments]    ${first_name}=${SIGNUP_FIRST_NAME}    ${last_name}=${SIGNUP_LAST_NAME}    ${email}=${SIGNUP_EMAIL}    ${password}=${SIGNUP_PASSWORD}
    
    # กรอก First Name
    Wait Until Element Is Visible    ${SIGNUP_FIRST_NAME_INPUT}    timeout=${WAIT_TIME}
    Input Text    ${SIGNUP_FIRST_NAME_INPUT}    ${first_name}
    
    # กรอก Last Name
    Input Text    ${SIGNUP_LAST_NAME_INPUT}    ${last_name}
    
    # กรอก Email
    Input Text    ${SIGNUP_EMAIL_INPUT}    ${email}
    
    # กรอก Password
    Input Text    ${SIGNUP_PASSWORD_INPUT}    ${password}
    
    # กรอก Confirm Password
    Input Text    ${SIGNUP_CONFIRM_PASSWORD_INPUT}    ${password}
    
    # กรอก Username (ถ้ามี)
    ${username_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${SIGNUP_USERNAME_INPUT}
    Run Keyword If    ${username_visible}    Input Text    ${SIGNUP_USERNAME_INPUT}    testuser123

Accept Terms And Conditions
    [Documentation]    ยอมรับเงื่อนไขการใช้บริการ
    ${checkbox_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${SIGNUP_TERMS_CHECKBOX}
    Run Keyword If    ${checkbox_visible}    Click Element    ${SIGNUP_TERMS_CHECKBOX}

Submit Signup Form
    [Documentation]    ส่งแบบฟอร์ม Signup
    Wait Until Element Is Enabled    ${SIGNUP_SUBMIT_BUTTON}    timeout=${WAIT_TIME}
    Click Element    ${SIGNUP_SUBMIT_BUTTON}
    Wait Until Page Loads

Verify Signup Success
    [Documentation]    ตรวจสอบว่า Signup สำเร็จ
    Sleep    2s
    Page Should Contain    success | confirmation | welcome | verify email
    # หรือตรวจสอบการเปลี่ยนแปลง URL
    Location Should Contain    confirm | verify | login | success

# ==================== Login Keywords ====================
Fill Login Form With Valid Data
    [Documentation]    กรอกแบบฟอร์ม Login ด้วยข้อมูลที่ถูกต้อง
    [Arguments]    ${email}=${LOGIN_VALID_EMAIL}    ${password}=${LOGIN_VALID_PASSWORD}
    
    Wait Until Element Is Visible    ${LOGIN_EMAIL_INPUT}    timeout=${WAIT_TIME}
    Input Text    ${LOGIN_EMAIL_INPUT}    ${email}
    Input Text    ${LOGIN_PASSWORD_INPUT}    ${password}

Fill Login Form With Invalid Data
    [Documentation]    กรอกแบบฟอร์ม Login ด้วยข้อมูลที่ไม่ถูกต้อง
    [Arguments]    ${email}=${LOGIN_INVALID_EMAIL}    ${password}=${LOGIN_INVALID_PASSWORD}
    
    Wait Until Element Is Visible    ${LOGIN_EMAIL_INPUT}    timeout=${WAIT_TIME}
    Input Text    ${LOGIN_EMAIL_INPUT}    ${email}
    Input Text    ${LOGIN_PASSWORD_INPUT}    ${password}

Click Remember Me Checkbox
    [Documentation]    คลิก Remember Me checkbox
    ${remember_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${LOGIN_REMEMBER_ME_CHECKBOX}
    Run Keyword If    ${remember_visible}    Click Element    ${LOGIN_REMEMBER_ME_CHECKBOX}

Submit Login Form
    [Documentation]    ส่งแบบฟอร์ม Login
    Wait Until Element Is Enabled    ${LOGIN_SUBMIT_BUTTON}    timeout=${WAIT_TIME}
    Click Element    ${LOGIN_SUBMIT_BUTTON}
    Sleep    2s

Verify Login Success
    [Documentation]    ตรวจสอบว่า Login สำเร็จ
    Sleep    1s
    ${location}=    Get Location
    Should Not Contain    ${location}    /login
    # ตรวจสอบข้อความสำเร็จหรือการปรากฏตัวขององค์ประกอบที่แสดง user เข้าสู่ระบบแล้ว
    Page Should Contain    dashboard | profile | home | welcome | logout

Verify Login Failed
    [Documentation]    ตรวจสอบว่า Login ล้มเหลว
    Sleep    1s
    Page Should Contain    error | invalid | incorrect | failed | wrong

# ==================== Utility Keywords ====================
Take Screenshot With Description
    [Documentation]    จับภาพหน้าจอพร้อมคำอธิบาย
    [Arguments]    ${description}
    Capture Page Screenshot    ${description}.png

Clear All Form Fields
    [Documentation]    ล้างข้อมูลในทุก input field
    [Arguments]    @{locators}
    FOR    ${locator}    IN    @{locators}
        Clear Element Text    ${locator}
    END

Verify Element Text
    [Documentation]    ตรวจสอบข้อความขององค์ประกอบ
    [Arguments]    ${locator}    ${expected_text}
    Element Should Contain    ${locator}    ${expected_text}

Wait For Element And Click
    [Documentation]    รอให้องค์ประกอบปรากฏและคลิก
    [Arguments]    ${locator}    ${timeout}=${WAIT_TIME}
    Wait Until Element Is Visible    ${locator}    timeout=${timeout}
    Click Element    ${locator}
