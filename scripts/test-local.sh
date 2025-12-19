#!/bin/bash

# Local Testing Script for SophiaHackLab Docusaurus
# This script builds, serves, tests, and reports on the Docusaurus site locally

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
BUILD_DIR="build"
PORT=3000
SERVER_PID=""
TEST_RESULTS_DIR="test-results"
JUNIT_XML="${TEST_RESULTS_DIR}/junit.xml"
HTML_REPORT="${TEST_RESULTS_DIR}/html/index.html"

# Function to print colored output
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Function to cleanup on exit
cleanup() {
    if [ ! -z "$SERVER_PID" ]; then
        print_info "Stopping local server (PID: $SERVER_PID)..."
        kill $SERVER_PID 2>/dev/null || true
        wait $SERVER_PID 2>/dev/null || true
        print_success "Server stopped"
    fi
}

# Set up trap to cleanup on exit
trap cleanup EXIT INT TERM

# Step 1: Build Docusaurus
print_info "Step 1/5: Building Docusaurus..."
if npm run build; then
    print_success "Build completed successfully"
else
    print_error "Build failed"
    exit 1
fi

# Step 2: Serve the built site
print_info "Step 2/5: Starting local server on port ${PORT}..."
npm run serve &
SERVER_PID=$!

# Step 3: Wait for server to be ready
print_info "Step 3/5: Waiting for server to be ready..."
MAX_ATTEMPTS=30
ATTEMPT=0
SERVER_READY=false

while [ $ATTEMPT -lt $MAX_ATTEMPTS ]; do
    if curl -s "http://localhost:${PORT}" > /dev/null 2>&1; then
        SERVER_READY=true
        print_success "Server is ready at http://localhost:${PORT}"
        break
    fi
    ATTEMPT=$((ATTEMPT + 1))
    echo -n "."
    sleep 1
done

if [ "$SERVER_READY" = false ]; then
    print_error "Server failed to start after ${MAX_ATTEMPTS} seconds"
    exit 1
fi

# Step 4: Run Playwright e2e tests
print_info "Step 4/5: Running Playwright e2e tests..."
export PLAYWRIGHT_JUNIT_OUTPUT_FILE="${JUNIT_XML}"

if npx playwright test --reporter=junit,html,list; then
    print_success "All tests passed!"
    TEST_EXIT_CODE=0
else
    print_warning "Some tests failed (see report below)"
    TEST_EXIT_CODE=1
fi

# Step 5: Generate test report summary
print_info "Step 5/5: Generating test report summary..."

if [ -f "$JUNIT_XML" ]; then
    print_success "JUnit XML report generated: ${JUNIT_XML}"

    # Extract test statistics from JUnit XML
    if command -v xmllint >/dev/null 2>&1; then
        TESTS=$(xmllint --xpath 'string(//testsuites/@tests)' "$JUNIT_XML" 2>/dev/null || echo "N/A")
        FAILURES=$(xmllint --xpath 'string(//testsuites/@failures)' "$JUNIT_XML" 2>/dev/null || echo "N/A")
        ERRORS=$(xmllint --xpath 'string(//testsuites/@errors)' "$JUNIT_XML" 2>/dev/null || echo "N/A")

        echo ""
        echo "====================================="
        echo "       Test Results Summary"
        echo "====================================="
        echo "Total Tests:    $TESTS"
        echo "Failures:       $FAILURES"
        echo "Errors:         $ERRORS"
        echo "====================================="
        echo ""
    fi
else
    print_error "JUnit XML report not found at ${JUNIT_XML}"
fi

if [ -f "$HTML_REPORT" ]; then
    print_success "HTML report generated: ${HTML_REPORT}"
    print_info "View HTML report: file://$(pwd)/${HTML_REPORT}"
else
    print_warning "HTML report not found at ${HTML_REPORT}"
fi

# Final status
echo ""
if [ $TEST_EXIT_CODE -eq 0 ]; then
    print_success "✅ All tests passed! Site is ready for deployment."
else
    print_warning "⚠️  Some tests failed. Review the reports for details."
fi

exit $TEST_EXIT_CODE
