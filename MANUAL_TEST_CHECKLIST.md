📋 AQUAVERSE TEST SUITE - MANUAL TEST CHECKLIST
================================================

## เล่มที่ 1: Signup Functionality Testing

### TC001: Signup with Valid Data ✅
**Objective:** ทดสอบการสมัครสมาชิกด้วยข้อมูลที่ถูกต้อง
**Precondition:** User ยังไม่ได้สมัครสมาชิก

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to signup page | Signup form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Enter First Name: "John" | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Enter Last Name: "Doe" | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 4 | Enter Email: "john.doe@test.com" | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 5 | Enter Password: "Test@1234Pass" | ข้อมูลป้อนสำเร็จ (ตัวอักษรบดบัง) | | ☐ Pass ☐ Fail |
| 6 | Enter Confirm Password: "Test@1234Pass" | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 7 | Check Terms checkbox | Checkbox checked ✓ | | ☐ Pass ☐ Fail |
| 8 | Click Submit button | Signup successful message | | ☐ Pass ☐ Fail |
| 9 | Verify page navigation | Redirect to confirmation/login page | | ☐ Pass ☐ Fail |

---

### TC002: Signup with Empty First Name ❌
**Objective:** ทดสอบการสมัครด้วย First Name ว่างเปล่า

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to signup page | Signup form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Leave First Name empty | Field ว่างเปล่า | | ☐ Pass ☐ Fail |
| 3 | Fill other fields with valid data | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 4 | Click Submit button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Verify error message | "First Name is required" หรือ similar | | ☐ Pass ☐ Fail |

---

### TC003: Signup with Empty Email ❌
**Objective:** ทดสอบการสมัครด้วย Email ว่างเปล่า

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to signup page | Signup form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Fill all fields except Email | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Leave Email field empty | Field ว่างเปล่า | | ☐ Pass ☐ Fail |
| 4 | Click Submit button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Verify error message | "Email is required" หรือ similar | | ☐ Pass ☐ Fail |

---

### TC004: Signup with Invalid Email Format ❌
**Objective:** ทดสอบการสมัครด้วย Email ที่ไม่ถูกต้อง

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to signup page | Signup form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Fill all fields except Email | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Enter invalid email: "invalidemail.com" | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 4 | Click Submit button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Verify error message | "Invalid email format" หรือ similar | | ☐ Pass ☐ Fail |

---

### TC005: Signup with Password Mismatch ❌
**Objective:** ทดสอบการสมัครเมื่อ Password ไม่ตรงกัน

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to signup page | Signup form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Fill all fields | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Enter Password: "Test@1234Pass" | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 4 | Enter Confirm Password: "Different@Pass123" | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 5 | Click Submit button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 6 | Verify error message | "Passwords do not match" หรือ similar | | ☐ Pass ☐ Fail |

---

### TC006: Signup with Short Password ❌
**Objective:** ทดสอบการสมัครด้วย Password ที่สั้นเกินไป

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to signup page | Signup form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Fill all fields | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Enter short password: "pass" | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 4 | Click Submit button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Verify error message | "Password must be at least 8 characters" | | ☐ Pass ☐ Fail |

---

### TC007: Signup Without Accepting Terms ❌
**Objective:** ทดสอบการสมัครโดยไม่ยอมรับเงื่อนไข

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to signup page | Signup form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Fill all fields with valid data | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Leave Terms checkbox unchecked | Checkbox ☐ (unchecked) | | ☐ Pass ☐ Fail |
| 4 | Click Submit button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Verify error message | "Please accept terms and conditions" | | ☐ Pass ☐ Fail |

---

### TC008: Signup with Empty Password ❌
**Objective:** ทดสอบการสมัครด้วย Password ว่างเปล่า

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to signup page | Signup form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Fill all fields except Password | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Leave Password field empty | Field ว่างเปล่า | | ☐ Pass ☐ Fail |
| 4 | Click Submit button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Verify error message | "Password is required" หรือ similar | | ☐ Pass ☐ Fail |

---

## เล่มที่ 2: Login Functionality Testing

### TC009: Login with Valid Credentials ✅
**Objective:** ทดสอบการล็อคอินด้วยข้อมูลที่ถูกต้อง
**Precondition:** User ได้สมัครสมาชิกแล้ว

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to login page | Login form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Enter email: "testuser@test.com" | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Enter password: "ValidPass@123" | ข้อมูลป้อนสำเร็จ (บดบัง) | | ☐ Pass ☐ Fail |
| 4 | Click Login button | Login successful | | ☐ Pass ☐ Fail |
| 5 | Verify redirect to dashboard/home | User ถูก redirect ไปยังหน้าหลัก | | ☐ Pass ☐ Fail |
| 6 | Verify user information displayed | ชื่อ/อีเมล ของ user ปรากฏขึ้น | | ☐ Pass ☐ Fail |

---

### TC010: Login with Invalid Email ❌
**Objective:** ทดสอบการล็อคอินด้วย Email ที่ไม่มีในระบบ

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to login page | Login form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Enter email: "nonexistent@test.com" | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Enter valid password | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 4 | Click Login button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Verify error message | "Invalid email or password" | | ☐ Pass ☐ Fail |

---

### TC011: Login with Invalid Password ❌
**Objective:** ทดสอบการล็อคอินด้วย Password ที่ผิด

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to login page | Login form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Enter valid email | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Enter wrong password: "WrongPassword123" | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 4 | Click Login button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Verify error message | "Invalid email or password" | | ☐ Pass ☐ Fail |

---

### TC012: Login with Empty Email ❌
**Objective:** ทดสอบการล็อคอินด้วย Email ว่างเปล่า

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to login page | Login form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Leave Email field empty | Field ว่างเปล่า | | ☐ Pass ☐ Fail |
| 3 | Enter password | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 4 | Click Login button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Verify error message | "Email is required" หรือ similar | | ☐ Pass ☐ Fail |

---

### TC013: Login with Empty Password ❌
**Objective:** ทดสอบการล็อคอินด้วย Password ว่างเปล่า

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to login page | Login form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Enter email | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Leave Password field empty | Field ว่างเปล่า | | ☐ Pass ☐ Fail |
| 4 | Click Login button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Verify error message | "Password is required" หรือ similar | | ☐ Pass ☐ Fail |

---

### TC014: Login with Empty Credentials ❌
**Objective:** ทดสอบการล็อคอินด้วยข้อมูลว่างเปล่าทั้งหมด

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to login page | Login form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Leave Email empty | Field ว่างเปล่า | | ☐ Pass ☐ Fail |
| 3 | Leave Password empty | Field ว่างเปล่า | | ☐ Pass ☐ Fail |
| 4 | Click Login button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Verify error messages | "Email is required" และ "Password is required" | | ☐ Pass ☐ Fail |

---

### TC015: Login with Remember Me Checkbox ✅
**Objective:** ทดสอบการล็อคอินพร้อมการเลือก Remember Me

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to login page | Login form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Enter valid email | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Enter valid password | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 4 | Check Remember Me checkbox | Checkbox checked ✓ | | ☐ Pass ☐ Fail |
| 5 | Click Login button | Login successful | | ☐ Pass ☐ Fail |
| 6 | Close browser | Browser ปิดลง | | ☐ Pass ☐ Fail |
| 7 | Reopen browser & visit site | User ยังคงเข้าสู่ระบบ (auto-login) | | ☐ Pass ☐ Fail |

---

### TC016: Login with Invalid Email Format ❌
**Objective:** ทดสอบการล็อคอินด้วยรูปแบบ Email ไม่ถูกต้อง

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to login page | Login form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Enter invalid email: "invalidemail" | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Enter password | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 4 | Click Login button | Error message ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Verify error message | "Invalid email format" หรือ similar | | ☐ Pass ☐ Fail |

---

## เล่มที่ 3: Integration & Security Tests

### TC017: Complete Signup and Login Flow 🔄
**Objective:** ทดสอบขั้นตอนทั้งหมดของการสมัครและล็อคอิน

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to signup page | Signup form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Complete signup with valid data | Signup successful | | ☐ Pass ☐ Fail |
| 3 | Verify confirmation message/email | Confirmation ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 4 | Navigate to login page | Login form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 5 | Enter newly created credentials | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 6 | Click Login button | Login successful | | ☐ Pass ☐ Fail |
| 7 | Verify dashboard/home page | User dashboard ปรากฏขึ้น | | ☐ Pass ☐ Fail |

---

### TC018: Multiple Login Attempts 🔒
**Objective:** ทดสอบการพยายามล็อคอินหลายครั้งด้วย Password ผิด

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to login page | Login form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Enter valid email | ข้อมูลป้อนสำเร็จ | | ☐ Pass ☐ Fail |
| 3 | Attempt 1: Enter wrong password | Error message | | ☐ Pass ☐ Fail |
| 4 | Attempt 2: Enter wrong password | Error message | | ☐ Pass ☐ Fail |
| 5 | Attempt 3: Enter wrong password | Error message / Account locked? | | ☐ Pass ☐ Fail |
| 6 | Verify system behavior | No brute force possible | | ☐ Pass ☐ Fail |

---

### TC019: Password Field Masking 🔐
**Objective:** ทดสอบการตรวจสอบว่า Password field ใช้การเข้ารหัส (masked)

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to login page | Login form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Click on password field | Field active | | ☐ Pass ☐ Fail |
| 3 | Type password: "TestPass123" | Characters บดบัง (•••••••••••) | | ☐ Pass ☐ Fail |
| 4 | Inspect HTML element | Input type = "password" | | ☐ Pass ☐ Fail |
| 5 | Verify browser DevTools | Characters hidden ✓ | | ☐ Pass ☐ Fail |

---

### TC020: Session Persistence 💾
**Objective:** ทดสอบการตรวจสอบว่า Session ยังคงอยู่หลังจากปิด Browser

| Step | Action | Expected Result | Actual | Status |
|------|--------|-----------------|--------|--------|
| 1 | Navigate to login page | Login form ปรากฏขึ้น | | ☐ Pass ☐ Fail |
| 2 | Login with valid credentials | Login successful | | ☐ Pass ☐ Fail |
| 3 | Check Remember Me checkbox | Checkbox checked ✓ | | ☐ Pass ☐ Fail |
| 4 | Close browser completely | Browser ปิดลง | | ☐ Pass ☐ Fail |
| 5 | Wait 30 seconds | น้อมทำ | | ☐ Pass ☐ Fail |
| 6 | Reopen browser | Browser เปิดขึ้น | | ☐ Pass ☐ Fail |
| 7 | Navigate to website | ตรวจสอบสถานะ | | ☐ Pass ☐ Fail |
| 8 | Verify auto-login or dashboard | User dashboard ปรากฏขึ้น | | ☐ Pass ☐ Fail |

---

## สรุปผลการทดสอบ

**วันที่ทดสอบ:** _______________  
**ชื่อผู้ทดสอบ:** _______________  
**เวิร์ชัน Application:** _______________

### คะแนนรวม
- ✅ **Passed:** _____ / 20
- ❌ **Failed:** _____ / 20
- ⏸️ **Skipped:** _____ / 20
- **Success Rate:** _____%

### ประเด็นที่พบ (Issues Found)
1. ___________________________________________________
2. ___________________________________________________
3. ___________________________________________________

### Recommendations
___________________________________________________________
___________________________________________________________
___________________________________________________________

### ลายเซ็นผู้ทดสอบ
___________________  (ลงชื่อ)  
___________________  (วันที่)

---

**หมายเหตุ:** ใช้เอกสารนี้ระหว่างการทดสอบ manual เพื่อติดตามและบันทึกผลลัพธ์
