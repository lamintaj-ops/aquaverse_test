@echo off
REM Test Execution Script for Aquaverse Test Suite

echo.
echo ============================================
echo   Aquaverse Test Suite Runner
echo ============================================
echo.

REM ตรวจสอบว่า requirements ถูกติดตั้งแล้ว
echo Checking for Robot Framework...
python -m robot --version >nul 2>&1
if errorlevel 1 (
    echo.
    echo ERROR: Robot Framework not found!
    echo Installing dependencies...
    pip install -r requirements.txt
)

echo.
echo Select test suite to run:
echo.
echo 1. Run All Tests
echo 2. Run Smoke Tests Only
echo 3. Run Signup Tests
echo 4. Run Login Tests
echo 5. Run Integration Tests
echo 6. Run Specific Test Case
echo 7. Run with Debug Logging
echo 8. Run and Generate HTML Report
echo 9. Exit
echo.

set /p choice="Enter your choice (1-9): "

if "%choice%"=="1" (
    echo.
    echo Running all test cases...
    robot -d results test_aquaverse_signup_login.robot
) else if "%choice%"=="2" (
    echo.
    echo Running smoke tests only...
    robot -d results --include smoke test_aquaverse_signup_login.robot
) else if "%choice%"=="3" (
    echo.
    echo Running signup tests...
    robot -d results --include signup test_aquaverse_signup_login.robot
) else if "%choice%"=="4" (
    echo.
    echo Running login tests...
    robot -d results --include login test_aquaverse_signup_login.robot
) else if "%choice%"=="5" (
    echo.
    echo Running integration tests...
    robot -d results --include integration test_aquaverse_signup_login.robot
) else if "%choice%"=="6" (
    set /p testname="Enter test case name (e.g., TC001_Signup_With_Valid_Data): "
    echo.
    echo Running test: %testname%
    robot -d results --test "%testname%" test_aquaverse_signup_login.robot
) else if "%choice%"=="7" (
    echo.
    echo Running with DEBUG logging...
    robot -d results --loglevel DEBUG test_aquaverse_signup_login.robot
) else if "%choice%"=="8" (
    echo.
    echo Running all tests and generating report...
    robot -d results test_aquaverse_signup_login.robot
    echo.
    echo Opening HTML Report...
    start results\report.html
) else if "%choice%"=="9" (
    echo Exiting...
    exit /b 0
) else (
    echo Invalid choice!
)

echo.
echo Test execution completed!
echo Results are in the 'results' folder
echo.
pause
