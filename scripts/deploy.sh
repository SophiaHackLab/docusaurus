#!/bin/bash

# Deploy Script for SophiaHackLab Docusaurus
# This script handles the complete deployment workflow:
# 1. Install dependencies
# 2. Build site for testing
# 3. Run E2E tests
# 4. Copy test reports to static directory
# 5. Build final site with test reports
#
# Usage:
#   ./scripts/deploy.sh          # For local testing
#   ./scripts/deploy.sh --ci     # For CI/CD (GitHub Actions)

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
IS_CI=false
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

# Parse arguments
for arg in "$@"; do
    case $arg in
        --ci)
            IS_CI=true
            shift
            ;;
        *)
            echo -e "${RED}Unknown argument: $arg${NC}"
            exit 1
            ;;
    esac
done

# Change to project root
cd "$PROJECT_ROOT"

echo -e "${BLUE}════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}  SophiaHackLab Docusaurus Deployment${NC}"
echo -e "${BLUE}  Mode: $([ "$IS_CI" = true ] && echo "CI/CD" || echo "Local")${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════${NC}"
echo ""

# Step 1: Install dependencies
echo -e "${YELLOW}[1/6] Installing dependencies...${NC}"
if [ "$IS_CI" = true ]; then
    npm ci
else
    npm install
fi
echo -e "${GREEN}✓ Dependencies installed${NC}"
echo ""

# Step 2: Install Playwright browsers
echo -e "${YELLOW}[2/6] Installing Playwright browsers...${NC}"
npx playwright install --with-deps
echo -e "${GREEN}✓ Playwright browsers installed${NC}"
echo ""

# Step 3: Build site for testing
echo -e "${YELLOW}[3/6] Building site for testing...${NC}"
if [ "$IS_CI" = true ]; then
    BUILD_FOR_GITHUB_PAGES=true npm run build
else
    npm run build
fi
echo -e "${GREEN}✓ Site built for testing${NC}"
echo ""

# Step 4: Run E2E tests
echo -e "${YELLOW}[4/6] Running E2E tests...${NC}"
PLAYWRIGHT_JUNIT_OUTPUT_FILE=test-results/junit.xml npx playwright test
echo -e "${GREEN}✓ E2E tests completed${NC}"
echo ""

# Step 5: Copy test reports
echo -e "${YELLOW}[5/6] Copying test reports to static directory...${NC}"
bash "$SCRIPT_DIR/copy-test-reports.sh"
echo -e "${GREEN}✓ Test reports copied${NC}"
echo ""

# Step 6: Build final site with test reports
echo -e "${YELLOW}[6/6] Building final site with test reports...${NC}"
if [ "$IS_CI" = true ]; then
    BUILD_FOR_GITHUB_PAGES=true npm run build
else
    npm run build
fi
echo -e "${GREEN}✓ Final site built with test reports${NC}"
echo ""

echo -e "${GREEN}════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  Deployment preparation completed successfully!${NC}"
echo -e "${GREEN}════════════════════════════════════════════════════════${NC}"
echo ""

if [ "$IS_CI" = false ]; then
    echo -e "${BLUE}To serve the site locally:${NC}"
    echo -e "  npm run serve"
    echo ""
    echo -e "${BLUE}Test reports available at:${NC}"
    echo -e "  http://localhost:3000/test-reports/index.html (HTML)"
    echo -e "  http://localhost:3000/test-reports/junit.xml (XML)"
fi

exit 0
