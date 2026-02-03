*** Settings ***
Documentation    Test Data for Aquaverse Signup and Login Tests

*** Variables ***

# ==================== Valid Test Data ====================
${VALID_FIRST_NAME}             John
${VALID_LAST_NAME}              Doe
${VALID_EMAIL}                  john.doe.test@example.com
${VALID_USERNAME}               johndoe_test
${VALID_PASSWORD}               SecurePass@123
${VALID_CONFIRM_PASSWORD}       SecurePass@123

# ==================== Invalid Test Data ====================
${INVALID_EMAIL_NO_AT}          invalidemail.com
${INVALID_EMAIL_NO_DOMAIN}      test@
${INVALID_EMAIL_SPACES}         test @example.com
${INVALID_PASSWORD_SHORT}       Pass1
${INVALID_PASSWORD_NO_UPPER}    password123@
${INVALID_PASSWORD_NO_LOWER}    PASSWORD123@
${INVALID_PASSWORD_NO_NUMBER}   Password@abc
${INVALID_PASSWORD_NO_SPECIAL}  Password123

# ==================== Special Characters ====================
${SPECIAL_CHARS_STRING}         !@#$%^&*()_+-=[]{}|;:',.<>?/~`
${SQL_INJECTION_TEST}           ' OR '1'='1
${SCRIPT_INJECTION_TEST}        <script>alert('XSS')</script>

# ==================== Boundary Test Data ====================
${VERY_LONG_EMAIL}              verylongemailaddresswithtoomanycharactersfortestingpurposesonly@verylongdomainname.com
${VERY_LONG_NAME}               ThisIsAVeryLongNameWithManyCharactersThatShouldBeTestedForBoundaryConditionsAndLimits
${VERY_LONG_PASSWORD}           VeryLongPasswordWith123!@#456$%^789&*()_+-=[]{}|;:',.<>?/~`VeryLongPasswordWith123!@#456$%^789&*()
${VERY_SHORT_NAME}              A
${VERY_SHORT_PASSWORD}          a1@

# ==================== Whitespace Test Data ====================
${SPACES_ONLY}                  ${SPACE}${SPACE}${SPACE}
${TAB_CHARACTER}                \t
${NEWLINE_CHARACTER}            \n

# ==================== Numeric Test Data ====================
${NUMERIC_FIRST_NAME}           12345
${NUMERIC_EMAIL}                test123@test123.com
${NUMERIC_PASSWORD}             123456789

# ==================== Unicode/International Test Data ====================
${THAI_NAME}                    ชื่อสกุลไทย
${THAI_EMAIL}                   ไทย@example.com
${CHINESE_NAME}                 王小名
${ARABIC_NAME}                  محمد علي
${EMOJI_STRING}                 😀😃😄😁
${MIXED_LANGUAGE}               John ชื่อ สกุล Lee
