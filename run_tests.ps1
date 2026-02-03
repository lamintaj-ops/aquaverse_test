# Test Execution Script for Aquaverse Test Suite (PowerShell)

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Aquaverse Test Suite Runner (PowerShell)" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# ตรวจสอบว่า Robot Framework ถูกติดตั้งแล้ว
Write-Host "Checking for Robot Framework..." -ForegroundColor Yellow
$robotCheck = python -m robot --version 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host "Robot Framework not found! Installing dependencies..." -ForegroundColor Red
    pip install -r requirements.txt
}

# ตรวจสอบและสร้างโฟลเดอร์ results
if (-not (Test-Path "results")) {
    New-Item -ItemType Directory -Path "results" | Out-Null
    Write-Host "Created 'results' folder" -ForegroundColor Green
}

Write-Host ""
Write-Host "Select test suite to run:" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Run All Tests" -ForegroundColor White
Write-Host "2. Run Smoke Tests Only" -ForegroundColor White
Write-Host "3. Run Signup Tests" -ForegroundColor White
Write-Host "4. Run Login Tests" -ForegroundColor White
Write-Host "5. Run Integration Tests" -ForegroundColor White
Write-Host "6. Run Specific Test Case" -ForegroundColor White
Write-Host "7. Run with Debug Logging" -ForegroundColor White
Write-Host "8. Run and Generate HTML Report" -ForegroundColor White
Write-Host "9. Exit" -ForegroundColor White
Write-Host ""

$choice = Read-Host "Enter your choice (1-9)"

Write-Host ""

switch ($choice) {
    "1" {
        Write-Host "Running all test cases..." -ForegroundColor Yellow
        robot -d results test_aquaverse_signup_login.robot
    }
    "2" {
        Write-Host "Running smoke tests only..." -ForegroundColor Yellow
        robot -d results --include smoke test_aquaverse_signup_login.robot
    }
    "3" {
        Write-Host "Running signup tests..." -ForegroundColor Yellow
        robot -d results --include signup test_aquaverse_signup_login.robot
    }
    "4" {
        Write-Host "Running login tests..." -ForegroundColor Yellow
        robot -d results --include login test_aquaverse_signup_login.robot
    }
    "5" {
        Write-Host "Running integration tests..." -ForegroundColor Yellow
        robot -d results --include integration test_aquaverse_signup_login.robot
    }
    "6" {
        $testname = Read-Host "Enter test case name (e.g., TC001_Signup_With_Valid_Data)"
        Write-Host "Running test: $testname" -ForegroundColor Yellow
        robot -d results --test "$testname" test_aquaverse_signup_login.robot
    }
    "7" {
        Write-Host "Running with DEBUG logging..." -ForegroundColor Yellow
        robot -d results --loglevel DEBUG test_aquaverse_signup_login.robot
    }
    "8" {
        Write-Host "Running all tests and generating report..." -ForegroundColor Yellow
        robot -d results test_aquaverse_signup_login.robot
        Write-Host ""
        Write-Host "Opening HTML Report..." -ForegroundColor Green
        Start-Process "results\report.html"
    }
    "9" {
        Write-Host "Exiting..." -ForegroundColor Green
        exit
    }
    default {
        Write-Host "Invalid choice!" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Test execution completed!" -ForegroundColor Green
Write-Host "Results are in the 'results' folder" -ForegroundColor Green
Write-Host ""
Read-Host "Press Enter to continue"
