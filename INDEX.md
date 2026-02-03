# 🎯 AQUAVERSE TEST SUITE - MAIN INDEX

Welcome to the Columbia Pictures Aquaverse Test Suite! 

ยินดีต้อนรับเข้าสู่ Aquaverse Test Suite สำหรับการทดสอบการสมัครและล็อคอินของเว็บไซต์ Columbia Pictures Aquaverse

---

## 📚 Documentation Files (ไฟล์เอกสาร)

### 🚀 Getting Started
1. **[INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md)** ⭐ เริ่มต้นจากนี่
   - Step-by-step installation
   - วิธีติดตั้ง Python, Robot Framework, Dependencies
   - วิธีรัน Test ครั้งแรก
   - Troubleshooting

2. **[README.md](README.md)** 
   - Project overview
   - Test scenarios breakdown
   - Usage examples
   - Best practices

### 📖 Reference & Documentation
3. **[PROJECT_SUMMARY.txt](PROJECT_SUMMARY.txt)**
   - Project structure
   - Test cases breakdown
   - Quick reference
   - Troubleshooting guide

4. **[MANUAL_TEST_CHECKLIST.md](MANUAL_TEST_CHECKLIST.md)**
   - Detailed checklist สำหรับ Manual Testing
   - Test case steps & expected results
   - Report template

---

## 📁 Test Files

### Core Test Files
- **test_aquaverse_signup_login.robot** - Main test suite (20 Test Cases) ⭐
- **keywords.robot** - Custom Keywords library
- **variables.robot** - Variables & Page Locators
- **test_data.robot** - Test Data library

### Configuration & Scripts
- **requirements.txt** - Python dependencies
- **robot.args** - Robot Framework configuration
- **run_tests.ps1** - PowerShell runner (Windows)
- **run_tests.bat** - Batch runner (Windows)
- **run_tests.sh** - Shell runner (Linux/macOS)

---

## 🎯 Quick Start (ด่วน!)

### Option 1️⃣: Using PowerShell (Windows) - RECOMMENDED
```powershell
# Navigate to folder
cd C:\work\futureskill\QA\aquaverse_test

# Install dependencies (first time only)
pip install -r requirements.txt

# Run interactive test runner
.\run_tests.ps1
```

### Option 2️⃣: Using Command Line (Windows)
```powershell
# Run all tests
robot test_aquaverse_signup_login.robot

# Run only smoke tests (fast)
robot --include smoke test_aquaverse_signup_login.robot

# Run only signup tests
robot --include signup test_aquaverse_signup_login.robot

# Run only login tests
robot --include login test_aquaverse_signup_login.robot
```

### Option 3️⃣: Using Linux/macOS
```bash
chmod +x run_tests.sh
./run_tests.sh
```

---

## 📊 Test Coverage

### Total Test Cases: 20 ✅

**Signup Tests (8 cases)** 📝
- TC001: Valid data ✅
- TC002-TC008: Validation tests ❌

**Login Tests (8 cases)** 🔐
- TC009: Valid credentials ✅
- TC010-TC016: Validation tests ❌

**Integration & Security (4 cases)** 🔄
- TC017: Complete workflow
- TC018: Multiple login attempts
- TC019: Password masking
- TC020: Session persistence

---

## 📋 Test Scenarios at a Glance

| # | Test Name | Type | Tags | Status |
|---|-----------|------|------|--------|
| TC001 | Signup With Valid Data | ✅ Positive | smoke, signup | Automated ✓ |
| TC002 | Signup Empty First Name | ❌ Negative | signup | Automated ✓ |
| TC003 | Signup Empty Email | ❌ Negative | signup | Automated ✓ |
| TC004 | Signup Invalid Email | ❌ Negative | signup | Automated ✓ |
| TC005 | Signup Password Mismatch | ❌ Negative | signup | Automated ✓ |
| TC006 | Signup Short Password | ❌ Negative | signup | Automated ✓ |
| TC007 | Signup No Terms Accept | ❌ Negative | signup | Automated ✓ |
| TC008 | Signup Empty Password | ❌ Negative | signup | Automated ✓ |
| TC009 | Login Valid Credentials | ✅ Positive | smoke, login | Automated ✓ |
| TC010 | Login Invalid Email | ❌ Negative | login | Automated ✓ |
| TC011 | Login Invalid Password | ❌ Negative | login | Automated ✓ |
| TC012 | Login Empty Email | ❌ Negative | login | Automated ✓ |
| TC013 | Login Empty Password | ❌ Negative | login | Automated ✓ |
| TC014 | Login Empty Credentials | ❌ Negative | login | Automated ✓ |
| TC015 | Login With Remember Me | ✅ Positive | login | Automated ✓ |
| TC016 | Login Invalid Email Format | ❌ Negative | login | Automated ✓ |
| TC017 | Complete Signup & Login | 🔄 Workflow | integration | Automated ✓ |
| TC018 | Multiple Failed Attempts | 🔒 Security | security | Automated ✓ |
| TC019 | Password Field Masked | 🔐 Security | security | Automated ✓ |
| TC020 | Session Persistence | 💾 Session | session | Automated ✓ |

---

## 🎓 Learning Resources

### Robot Framework
- [Official Documentation](https://robotframework.org/)
- [Built-in Keywords](https://robotframework.org/robotframework/latest/libraries/BuiltIn.html)

### SeleniumLibrary
- [SeleniumLibrary Documentation](https://robotframework.org/SeleniumLibrary/)
- [Keyword Documentation](https://robotframework.org/SeleniumLibrary/SeleniumLibrary.html)

### Selenium
- [Selenium Official Site](https://www.selenium.dev/)
- [WebDriver Documentation](https://www.selenium.dev/webdriver/)

### XPath
- [XPath Tutorial](https://www.w3schools.com/xml/xpath_intro.asp)
- [XPath Cheatsheet](https://devhints.io/xpath)

---

## 🛠️ Customization Guide

### Update Test Data
Edit `variables.robot`:
```robot
${SIGNUP_EMAIL}                 newemail@test.com
${SIGNUP_PASSWORD}              NewPassword@123
${LOGIN_VALID_EMAIL}            newemail@test.com
```

### Update Page Locators
Edit `variables.robot` with new XPath:
```robot
${SIGNUP_EMAIL_INPUT}           xpath=//input[@name='email']
${LOGIN_EMAIL_INPUT}            xpath=//input[@id='login-email']
```

### Add New Test Case
Edit `test_aquaverse_signup_login.robot`:
```robot
TC021_New_Test_Case
    [Documentation]    Description of test
    [Tags]    smoke    signup
    
    # Test steps here
    Navigate To Signup Page
    Fill Signup Form With Valid Data
```

### Create New Keyword
Edit `keywords.robot`:
```robot
My Custom Keyword
    [Documentation]    What this keyword does
    [Arguments]    ${arg1}    ${arg2}
    
    # Keyword implementation
    Log    ${arg1}
```

---

## 📊 Test Reports

After running tests, check results in `results/` folder:
- **report.html** - Visual test report
- **log.html** - Detailed execution log
- **output.xml** - XML data for CI/CD
- **screenshots/** - Captured screenshots

Open report in browser:
```powershell
.\results\report.html
```

---

## 🔄 Execution Tags

### Run by Category
```powershell
# Smoke tests
robot --include smoke test_aquaverse_signup_login.robot

# Signup tests
robot --include signup test_aquaverse_signup_login.robot

# Login tests
robot --include login test_aquaverse_signup_login.robot

# Integration tests
robot --include integration test_aquaverse_signup_login.robot

# Security tests
robot --include security test_aquaverse_signup_login.robot

# Positive tests
robot --include positive test_aquaverse_signup_login.robot

# Negative tests
robot --include negative test_aquaverse_signup_login.robot
```

### Run Specific Test
```powershell
robot --test "TC001_Signup_With_Valid_Data" test_aquaverse_signup_login.robot
```

---

## ⚙️ Configuration Options

### Adjust Wait Time (in variables.robot)
```robot
${WAIT_TIME}    20s    # Increase if website is slow
```

### Change Browser (in variables.robot)
```robot
${BROWSER}    Firefox    # Options: Chrome, Firefox, Edge, Safari
```

### Enable Debug Logging
```powershell
robot --loglevel DEBUG test_aquaverse_signup_login.robot
```

### Custom Output Directory
```powershell
robot --outputdir C:\custom\path test_aquaverse_signup_login.robot
```

---

## 🐛 Common Issues & Solutions

| Issue | Solution |
|-------|----------|
| Robot Framework not found | `pip install -r requirements.txt` |
| ChromeDriver version mismatch | `pip install --upgrade webdriver-manager` |
| Test timeout | Increase `${WAIT_TIME}` in variables.robot |
| Locators not found | Update XPath using browser DevTools |
| Cannot activate venv | `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser` |
| Email already exists | Use new email in test data |

---

## 📞 Next Steps

1. ✅ Read **INSTALLATION_GUIDE.md** to set up
2. ✅ Run **Smoke Tests** first: `robot --include smoke test_aquaverse_signup_login.robot`
3. ✅ Check **report.html** in results folder
4. ✅ Update **Locators** if website structure changed
5. ✅ Run **Full Test Suite**: `robot test_aquaverse_signup_login.robot`
6. ✅ Integrate with **CI/CD Pipeline**

---

## 📞 Support

- Check **README.md** for detailed documentation
- Review **INSTALLATION_GUIDE.md** for step-by-step setup
- See **MANUAL_TEST_CHECKLIST.md** for manual testing reference
- Check **PROJECT_SUMMARY.txt** for quick reference

---

## 📝 File Checklist

```
aquaverse_test/
├── 📖 INSTALLATION_GUIDE.md ............. Setup guide
├── 📖 README.md ........................ Complete documentation
├── 📖 PROJECT_SUMMARY.txt ............. Project overview
├── 📖 MANUAL_TEST_CHECKLIST.md ........ Manual testing checklist
├── 📖 INDEX.md ........................ This file
│
├── ⭐ test_aquaverse_signup_login.robot ... Main test suite (20 tests)
├── 🔧 keywords.robot .................. Custom keywords
├── 📋 variables.robot ................. Variables & locators
├── 📊 test_data.robot ................. Test data library
│
├── ⚙️ requirements.txt ................. Dependencies
├── ⚙️ robot.args ...................... Config file
├── 🖥️ run_tests.ps1 ................... PowerShell runner
├── 🖥️ run_tests.bat ................... Batch runner
└── 🖥️ run_tests.sh .................... Shell runner

```

---

## 🎉 Ready to Go!

```
╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║   AQUAVERSE TEST SUITE IS READY TO USE                  ║
║                                                           ║
║   Next: Read INSTALLATION_GUIDE.md                       ║
║   Then: Run .\run_tests.ps1                              ║
║                                                           ║
║   Happy Testing! 🚀                                       ║
║                                                           ║
╚═══════════════════════════════════════════════════════════╝
```

---

**Version:** 1.0  
**Created:** 2026  
**Status:** ✅ Ready for Testing  
**Framework:** Robot Framework 7.0  
**Library:** SeleniumLibrary 6.1.0  

---

📞 **Questions?** Check the documentation files above!
