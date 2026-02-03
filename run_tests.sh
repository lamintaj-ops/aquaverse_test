#!/bin/bash
# Test Execution Script for Aquaverse Test Suite (Linux/macOS)

echo ""
echo "============================================"
echo "  Aquaverse Test Suite Runner (Linux/macOS)"
echo "============================================"
echo ""

# Check if Robot Framework is installed
echo "Checking for Robot Framework..."
python3 -m robot --version > /dev/null 2>&1

if [ $? -ne 0 ]; then
    echo "Robot Framework not found! Installing dependencies..."
    pip3 install -r requirements.txt
fi

# Create results directory if it doesn't exist
if [ ! -d "results" ]; then
    mkdir results
    echo "Created 'results' folder"
fi

echo ""
echo "Select test suite to run:"
echo ""
echo "1. Run All Tests"
echo "2. Run Smoke Tests Only"
echo "3. Run Signup Tests"
echo "4. Run Login Tests"
echo "5. Run Integration Tests"
echo "6. Run Specific Test Case"
echo "7. Run with Debug Logging"
echo "8. Run and Generate HTML Report"
echo "9. Exit"
echo ""

read -p "Enter your choice (1-9): " choice

echo ""

case $choice in
    1)
        echo "Running all test cases..."
        robot -d results test_aquaverse_signup_login.robot
        ;;
    2)
        echo "Running smoke tests only..."
        robot -d results --include smoke test_aquaverse_signup_login.robot
        ;;
    3)
        echo "Running signup tests..."
        robot -d results --include signup test_aquaverse_signup_login.robot
        ;;
    4)
        echo "Running login tests..."
        robot -d results --include login test_aquaverse_signup_login.robot
        ;;
    5)
        echo "Running integration tests..."
        robot -d results --include integration test_aquaverse_signup_login.robot
        ;;
    6)
        read -p "Enter test case name (e.g., TC001_Signup_With_Valid_Data): " testname
        echo ""
        echo "Running test: $testname"
        robot -d results --test "$testname" test_aquaverse_signup_login.robot
        ;;
    7)
        echo "Running with DEBUG logging..."
        robot -d results --loglevel DEBUG test_aquaverse_signup_login.robot
        ;;
    8)
        echo "Running all tests and generating report..."
        robot -d results test_aquaverse_signup_login.robot
        echo ""
        echo "Opening HTML Report..."
        if command -v xdg-open > /dev/null; then
            xdg-open results/report.html
        elif command -v open > /dev/null; then
            open results/report.html
        fi
        ;;
    9)
        echo "Exiting..."
        exit 0
        ;;
    *)
        echo "Invalid choice!"
        ;;
esac

echo ""
echo "Test execution completed!"
echo "Results are in the 'results' folder"
echo ""
