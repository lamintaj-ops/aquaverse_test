# Aquaverse Signup & Login Test Suite
## โปรเจกต์ทดสอบ Columbia Pictures Aquaverse

การทดสอบอัตโนมัติ (Automated Testing) สำหรับฟังก์ชันการสมัครสมาชิก และการล็อคอินของเว็บไซต์ Columbia Pictures Aquaverse ที่ใช้ Robot Framework และ Selenium

---

## 📋 สารบัญ

- [ข้อมูลโปรเจกต์](#ข้อมูลโปรเจกต์)
- [Test Scenarios](#test-scenarios)
- [การติดตั้ง](#การติดตั้ง)
- [วิธีการใช้งาน](#วิธีการใช้งาน)
- [โครงสร้างไฟล์](#โครงสร้างไฟล์)
- [Test Cases ที่มี](#test-cases-ที่มี)

---

## ข้อมูลโปรเจกต์

**เว็บไซต์ที่ทดสอบ:** https://columbiapicturesaquaverse.com/

**Framework:** Robot Framework 7.0

**Testing Library:** SeleniumLibrary 6.1.0

**Browser:** Google Chrome (สามารถเปลี่ยนได้ใน variables.robot)

**Test Environment:** Windows PowerShell / Windows / Linux / macOS

---

## Test Scenarios

โปรเจกต์นี้ครอบคลุม **20 Test Cases** ที่แบ่งออกเป็น 3 ประเภท:

### 1️⃣ Signup Tests (8 Test Cases)
- ✅ การสมัครด้วยข้อมูลที่ถูกต้อง
- ❌ การสมัครด้วยฟิลด์ที่ว่างเปล่า (First Name, Email, Password)
- ❌ รูปแบบ Email ไม่ถูกต้อง
- ❌ Password ที่ไม่ตรงกัน
- ❌ Password สั้นเกินไป
- ❌ ไม่ยอมรับเงื่อนไขการใช้บริการ

### 2️⃣ Login Tests (8 Test Cases)
- ✅ การล็อคอินด้วยข้อมูลที่ถูกต้อง
- ❌ Email ไม่ถูกต้อง
- ❌ Password ไม่ถูกต้อง
- ❌ ฟิลด์ว่างเปล่า (Email, Password, ทั้งสอง)
- ❌ รูปแบบ Email ไม่ถูกต้อง
- ✅ การล็อคอินพร้อม Remember Me

### 3️⃣ Integration & Security Tests (4 Test Cases)
- 🔄 ขั้นตอนทั้งหมดของการสมัครและล็อคอิน
- 🔒 การพยายามล็อคอินหลายครั้ง
- 🔐 การตรวจสอบ Password Masking
- 💾 การตรวจสอบ Session Persistence

---

## การติดตั้ง

### ขั้นตอนที่ 1: ติดตั้ง Python
ตรวจสอบว่า Python 3.8+ ถูกติดตั้งแล้ว:
```powershell
python --version
```

### ขั้นตอนที่ 2: โคลนโปรเจกต์หรือสร้างโฟลเดอร์
```powershell
cd C:\work\futureskill\QA\aquaverse_test
```

### ขั้นตอนที่ 3: สร้าง Virtual Environment (ไม่บังคับแต่แนะนำ)
```powershell
python -m venv venv
.\venv\Scripts\Activate.ps1
```

### ขั้นตอนที่ 4: ติดตั้ง Dependencies
```powershell
pip install -r requirements.txt
```

### ขั้นตอนที่ 5: ดาวน์โหลด ChromeDriver
ChromeDriver ถูกดาวน์โหลดอัตโนมัติผ่าน `webdriver-manager`

ตรวจสอบการติดตั้ง:
```powershell
robot --version
```

---

## วิธีการใช้งาน

### ▶️ รันทุก Test Cases
```powershell
cd C:\work\futureskill\QA\aquaverse_test
robot test_aquaverse_signup_login.robot
```

### ▶️ รัน Test Cases ตามแท็ก
```powershell
# รัน Smoke Tests เท่านั้น
robot --include smoke test_aquaverse_signup_login.robot

# รัน Signup Tests
robot --include signup test_aquaverse_signup_login.robot

# รัน Login Tests
robot --include login test_aquaverse_signup_login.robot

# รัน Integration Tests
robot --include integration test_aquaverse_signup_login.robot

# รัน Positive Tests
robot --include positive test_aquaverse_signup_login.robot

# รัน Negative Tests
robot --include negative test_aquaverse_signup_login.robot
```

### ▶️ รัน Test Cases เฉพาะตัว
```powershell
# รัน TC001 เท่านั้น
robot --test "TC001_Signup_With_Valid_Data" test_aquaverse_signup_login.robot

# รัน TC009 เท่านั้น
robot --test "TC009_Login_With_Valid_Credentials" test_aquaverse_signup_login.robot
```

### ▶️ รันพร้อม Log ที่ละเอียด
```powershell
robot --loglevel DEBUG test_aquaverse_signup_login.robot
```

### ▶️ บันทึกผลลัพธ์ในไดเรกทอรี่เฉพาะ
```powershell
robot --outputdir .\results test_aquaverse_signup_login.robot
```

---

## โครงสร้างไฟล์

```
aquaverse_test/
├── test_aquaverse_signup_login.robot    # Test Cases หลัก (20 Test Cases)
├── keywords.robot                        # Custom Keywords
├── variables.robot                       # ตัวแปร และ Page Locators
├── requirements.txt                      # Dependencies
├── README.md                             # ไฟล์นี้
└── results/                             # ผลลัพธ์ Test (สร้างขึ้นหลังจากรัน)
    ├── log.html
    ├── report.html
    └── output.xml
```

### 📄 รายละเอียดไฟล์

#### `test_aquaverse_signup_login.robot`
ไฟล์หลักที่เก็บ Test Cases ทั้งหมด 20 ตัว แบ่งออกเป็น:
- Signup Tests (TC001-TC008)
- Login Tests (TC009-TC016)
- Integration & Security Tests (TC017-TC020)

#### `keywords.robot`
Custom Keywords ที่ใช้บ่อยเพื่อลดการเขียน Code ซ้ำซ้อน:
- Browser Setup: `Open Aquaverse Website`, `Close Aquaverse Website`
- Navigation: `Navigate To Home Page`, `Navigate To Login Page`, `Navigate To Signup Page`
- Signup Flow: `Fill Signup Form With Valid Data`, `Accept Terms And Conditions`, `Submit Signup Form`, `Verify Signup Success`
- Login Flow: `Fill Login Form With Valid Data`, `Fill Login Form With Invalid Data`, `Submit Login Form`, `Verify Login Success`, `Verify Login Failed`
- Utilities: `Take Screenshot With Description`, `Clear All Form Fields`, `Wait For Element And Click`

#### `variables.robot`
ไฟล์เก็บตัวแปรและ Page Locators:
- Base URLs
- Test Data (ชื่อ อีเมล รหัสผ่าน ฯลฯ)
- XPath Locators สำหรับ HTML Elements
- Wait Times

#### `requirements.txt`
รายชื่อ Python Packages ที่จำเป็น:
```
robotframework==7.0
robotframework-seleniumlibrary==6.1.0
selenium==4.15.0
webdriver-manager==4.0.1
```

---

## Test Cases ที่มี

### 🟢 Signup Test Cases

| ID | Test Name | ประเภท | คำอธิบาย |
|---|---|---|---|
| TC001 | Signup With Valid Data | Smoke/Positive | สมัครด้วยข้อมูลถูกต้อง |
| TC002 | Signup With Empty First Name | Negative | ชื่อแรกว่างเปล่า |
| TC003 | Signup With Empty Email | Negative | อีเมลว่างเปล่า |
| TC004 | Signup With Invalid Email Format | Negative | รูปแบบอีเมลไม่ถูกต้อง |
| TC005 | Signup With Password Mismatch | Negative | รหัสผ่านไม่ตรงกัน |
| TC006 | Signup With Short Password | Negative | รหัสผ่านสั้นเกินไป |
| TC007 | Signup Without Accepting Terms | Negative | ไม่ยอมรับเงื่อนไข |
| TC008 | Signup With Empty Password | Negative | รหัสผ่านว่างเปล่า |

### 🔐 Login Test Cases

| ID | Test Name | ประเภท | คำอธิบาย |
|---|---|---|---|
| TC009 | Login With Valid Credentials | Smoke/Positive | ล็อคอินด้วยข้อมูลถูกต้อง |
| TC010 | Login With Invalid Email | Negative | อีเมลไม่ถูกต้อง |
| TC011 | Login With Invalid Password | Negative | รหัสผ่านไม่ถูกต้อง |
| TC012 | Login With Empty Email | Negative | อีเมลว่างเปล่า |
| TC013 | Login With Empty Password | Negative | รหัสผ่านว่างเปล่า |
| TC014 | Login With Empty Credentials | Negative | ทั้งสองฟิลด์ว่างเปล่า |
| TC015 | Login With Remember Me Checkbox | Positive | ล็อคอินพร้อม Remember Me |
| TC016 | Login With Invalid Email Format | Negative | รูปแบบอีเมลไม่ถูกต้อง |

### 🔄 Integration & Security Test Cases

| ID | Test Name | ประเภท | คำอธิบาย |
|---|---|---|---|
| TC017 | Complete Signup And Login Flow | Workflow | ขั้นตอนทั้งหมด |
| TC018 | Multiple Login Attempts | Security | หลายครั้งล้มเหลว |
| TC019 | Verify Password Field Masked | Security | ตรวจสอบ Password Masking |
| TC020 | Verify Session Persistence | Positive | ตรวจสอบ Session Persistence |

---

## 🔍 เอาต์พุตและรายงาน

หลังจากรัน Test Suite จะสร้างผลลัพธ์ในโฟลเดอร์ `results/`:

1. **log.html** - บันทึกโดยละเอียดของการทำงาน
2. **report.html** - สรุปผลการทดสอบ (ดูที่เบราว์เซอร์)
3. **output.xml** - ข้อมูล XML สำหรับการประมวลผลเพิ่มเติม
4. **screenshots/** - ภาพหน้าจอที่จับ (ถ้ามี)

เปิดรายงาน:
```powershell
.\results\report.html
```

---

## 🛠️ การแก้ไข Locators

หากเว็บไซต์เปลี่ยน UI ให้อัปเดต Locators ใน `variables.robot`:

```robot
${SIGNUP_FIRST_NAME_INPUT}      xpath=//input[@name='firstName']
${SIGNUP_EMAIL_INPUT}           xpath=//input[@type='email']
# เปลี่ยน XPath ตามโครงสร้าง HTML ใหม่
```

ใช้ Browser DevTools (F12) เพื่อหา XPath:
1. คลิกขวาบน Element → Inspect
2. คลิกขวาบน HTML → Copy → Copy XPath

---

## 📞 การสนับสนุน

หากมีปัญหา:

1. ตรวจสอบ ChromeDriver เข้ากันได้กับ Chrome Version
2. ดูบันทึก Log ที่ละเอียด: `robot --loglevel DEBUG test_aquaverse_signup_login.robot`
3. ตรวจสอบว่า Locators ยังถูกต้อง
4. ลองปรับ `${WAIT_TIME}` หากเว็บตอบสนองช้า

---

## 📚 อ้างอิง

- [Robot Framework Documentation](https://robotframework.org/)
- [SeleniumLibrary Documentation](https://robotframework.org/SeleniumLibrary/)
- [Selenium Documentation](https://www.selenium.dev/)
- [XPath Guide](https://www.w3schools.com/xml/xpath_intro.asp)

---

**สร้างโดย:** QA Test Suite
**วันที่สร้าง:** 2026
**เวอร์ชัน:** 1.0
