# 🚀 Aquaverse Test Suite - Step-by-Step Installation & Usage Guide

## ขั้นตอนที่ 1: ตรวจสอบข้อกำหนด

### 1.1 ตรวจสอบเวอร์ชัน Python
เปิด PowerShell และรันคำสั่ง:
```powershell
python --version
```
📌 ต้องเป็น Python 3.8 ขึ้นไป

### 1.2 ตรวจสอบ pip
```powershell
pip --version
```

### 1.3 ตรวจสอบ Chrome Browser
ต้องติดตั้ง Google Chrome บนเครื่องของคุณ

---

## ขั้นตอนที่ 2: ติดตั้ง Dependencies

### 2.1 เปลี่ยนไปยังโฟลเดอร์โปรเจกต์
```powershell
cd C:\work\futureskill\QA\aquaverse_test
```

### 2.2 (ไม่บังคับ) สร้าง Virtual Environment
```powershell
python -m venv venv
```

### 2.3 (ถ้าสร้าง venv) Activate Virtual Environment
```powershell
.\venv\Scripts\Activate.ps1
```
👉 หากเกิด error เกี่ยวกับ Execution Policy ให้รัน:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### 2.4 ติดตั้ง Packages จาก requirements.txt
```powershell
pip install -r requirements.txt
```
⏳ อาจใช้เวลา 2-3 นาที

### 2.5 ตรวจสอบการติดตั้ง
```powershell
robot --version
```

---

## ขั้นตอนที่ 3: ทำความเข้าใจโครงสร้างไฟล์

```
aquaverse_test/
│
├── test_aquaverse_signup_login.robot  ← ไฟล์ Test Cases หลัก ⭐
├── keywords.robot                      ← Custom Keywords
├── variables.robot                     ← ตัวแปรและ Page Locators
├── test_data.robot                     ← Test Data Library
├── requirements.txt                    ← Dependencies
├── run_tests.bat                       ← Windows Batch Runner
├── run_tests.ps1                       ← PowerShell Runner
├── robot.args                          ← Configuration
├── README.md                           ← Documentation
└── PROJECT_SUMMARY.txt                 ← Summary
```

---

## ขั้นตอนที่ 4: รัน Test ครั้งแรก

### วิธีที่ 1️⃣: ใช้ PowerShell Script (แนะนำ)

```powershell
.\run_tests.ps1
```

จะปรากฏเมนูให้เลือก:
```
Select test suite to run:
1. Run All Tests
2. Run Smoke Tests Only
3. Run Signup Tests
4. Run Login Tests
5. Run Integration Tests
6. Run Specific Test Case
7. Run with Debug Logging
8. Run and Generate HTML Report
9. Exit
```

เลือก **1** เพื่อรัน Test ทั้งหมด

### วิธีที่ 2️⃣: ใช้ Batch File (Windows)

```powershell
.\run_tests.bat
```

### วิธีที่ 3️⃣: รันโดยตรงด้วยคำสั่ง Robot Framework

```powershell
robot test_aquaverse_signup_login.robot
```

---

## ขั้นตอนที่ 5: ตรวจสอบผลลัพธ์

### 5.1 ไฟล์ผลลัพธ์
หลังจากรัน Test จะสร้างโฟลเดอร์ `results/` ที่มีไฟล์:
- `report.html` - รายงานสรุป ✅
- `log.html` - บันทึกโดยละเอียด
- `output.xml` - ข้อมูล XML

### 5.2 ดูรายงาน HTML
```powershell
.\results\report.html
```

### 5.3 ภาพหน้าจอ
ถูกบันทึกไว้ใน `results/` ด้วย

---

## ขั้นตอนที่ 6: ตัวอย่างการใช้งาน

### 📋 รัน Test ทั้งหมด
```powershell
robot test_aquaverse_signup_login.robot
```

### 🔥 รัน Smoke Tests เท่านั้น (เร็วที่สุด)
```powershell
robot --include smoke test_aquaverse_signup_login.robot
```
⏱️ ประมาณ 1-2 นาที

### 📝 รัน Signup Tests
```powershell
robot --include signup test_aquaverse_signup_login.robot
```

### 🔐 รัน Login Tests
```powershell
robot --include login test_aquaverse_signup_login.robot
```

### 🔄 รัน Integration Tests
```powershell
robot --include integration test_aquaverse_signup_login.robot
```

### 🔒 รัน Security Tests
```powershell
robot --include security test_aquaverse_signup_login.robot
```

### 🎯 รัน Test Case เดียว
```powershell
robot --test "TC001_Signup_With_Valid_Data" test_aquaverse_signup_login.robot
```

### 🐛 รัน ด้วย Debug Logging
```powershell
robot --loglevel DEBUG test_aquaverse_signup_login.robot
```
ใช้เมื่อ Test ล้มเหลวและต้องการข้อมูลโดยละเอียด

### 📊 รัน และบันทึกในโฟลเดอร์ Custom
```powershell
robot --outputdir C:\my_results test_aquaverse_signup_login.robot
```

---

## ขั้นตอนที่ 7: ทำความเข้าใจ Test Cases

### Test Categories

#### 🟢 SIGNUP Tests (TC001-TC008)
ทดสอบการสมัครสมาชิก:
- ✅ TC001: สมัครด้วยข้อมูลถูกต้อง
- ❌ TC002-TC008: ทดสอบ Input Validation

#### 🔐 LOGIN Tests (TC009-TC016)
ทดสอบการล็อคอิน:
- ✅ TC009: ล็อคอินด้วยข้อมูลถูกต้อง
- ✅ TC015: ล็อคอินพร้อม Remember Me
- ❌ TC010-TC014, TC016: ทดสอบ Validation

#### 🔄 INTEGRATION Tests (TC017-TC020)
ทดสอบ Workflow ทั้งหมด:
- TC017: Signup → Login
- TC018: Multiple failed login attempts
- TC019: Password masking verification
- TC020: Session persistence

---

## ขั้นตอนที่ 8: การแก้ไข Test Data & Locators

### ⚙️ แก้ไข URL
ไฟล์ `variables.robot` บรรทัด 2-3:
```robot
${BASE_URL}                     https://columbiapicturesaquaverse.com/
${LOGIN_URL}                    https://columbiapicturesaquaverse.com/login
```

### ⚙️ แก้ไข Test Data
ไฟล์ `variables.robot` บรรทัด 10-15:
```robot
${SIGNUP_USERNAME}              testuser123
${SIGNUP_EMAIL}                 testuser123@test.com
${SIGNUP_PASSWORD}              Test@1234Pass
```

### ⚙️ แก้ไข Page Locators (XPath)
ไฟล์ `variables.robot` บรรทัด 20+

**วิธีการหา XPath:**
1. เปิดเว็บไซต์ใน Chrome
2. กด F12 (Developer Tools)
3. คลิกขวา element → Inspect
4. คลิกขวา HTML element → Copy → Copy XPath
5. Update ใน `variables.robot`

ตัวอย่าง:
```robot
${SIGNUP_FIRST_NAME_INPUT}      xpath=//input[@name='firstName']
${SIGNUP_EMAIL_INPUT}           xpath=//input[@type='email']
```

---

## ขั้นตอนที่ 9: Tips & Tricks

### ⏱️ ปรับ Wait Time
หากเว็บตอบสนองช้า ให้เพิ่ม timeout:

ไฟล์ `variables.robot`:
```robot
${WAIT_TIME}                    15s    # เพิ่มจาก 10s
```

### 📱 เปลี่ยน Browser
ไฟล์ `variables.robot`:
```robot
${BROWSER}                      Firefox     # หรือ Edge, Safari
```

### 🎬 ดู Test ทำงาน
ใช้ keyword `Sleep` เพื่อหยุด execution:
```robot
Sleep    3s    # หยุด 3 วินาที
```

### 📸 Screenshot เพิ่มเติม
เพิ่ม keyword ในตรงไหน:
```robot
Capture Page Screenshot    my_screenshot.png
```

---

## ขั้นตอนที่ 10: CI/CD Integration

### GitHub Actions Example
สร้างไฟล์ `.github/workflows/tests.yml`:
```yaml
name: Aquaverse Tests
on: [push, pull_request]
jobs:
  test:
    runs-on: windows-latest
    steps:
      - uses: actions/checkout@v2
      - uses: actions/setup-python@v2
        with:
          python-version: '3.10'
      - run: pip install -r requirements.txt
      - run: robot --outputdir results test_aquaverse_signup_login.robot
      - uses: actions/upload-artifact@v2
        if: always()
        with:
          name: test-results
          path: results/
```

---

## ❌ Troubleshooting

### Problem: "No module named 'robot'"
**Solution:**
```powershell
pip install -r requirements.txt
```

### Problem: "ChromeDriver version mismatch"
**Solution:**
```powershell
pip install --upgrade webdriver-manager
```

### Problem: Test timeout
**Solution:** เพิ่ม timeout ใน `variables.robot`:
```robot
${WAIT_TIME}    20s
```

### Problem: Locators not found
**Solution:** อัปเดต XPath ใน `variables.robot` ด้วย DevTools

### Problem: "Cannot activate venv"
**Solution:** รัน:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

---

## 📞 Quick Reference

| Task | Command |
|------|---------|
| Run All Tests | `robot test_aquaverse_signup_login.robot` |
| Run Smoke Tests | `robot --include smoke test_aquaverse_signup_login.robot` |
| Run Signup Tests | `robot --include signup test_aquaverse_signup_login.robot` |
| Run Debug Mode | `robot --loglevel DEBUG test_aquaverse_signup_login.robot` |
| Run Interactive | `.\run_tests.ps1` |
| View Report | `.\results\report.html` |
| Install Dependencies | `pip install -r requirements.txt` |

---

## 🎉 Congratulations!

คุณได้ติดตั้ง Aquaverse Test Suite เรียบร้อยแล้ว!

**Next Steps:**
1. ✅ รัน Smoke Tests: `robot --include smoke test_aquaverse_signup_login.robot`
2. ✅ ตรวจสอบผลลัพธ์: `.\results\report.html`
3. ✅ แก้ไข Locators ถ้าจำเป็น
4. ✅ สร้าง Test Cases เพิ่มเติม

**Happy Testing! 🚀**
