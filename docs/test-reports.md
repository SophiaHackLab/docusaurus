---
sidebar_position: 100
---

# Test Reports

This page provides access to automated test reports for the SophiaHackLab documentation site.

## Overview

We use [Playwright](https://playwright.dev/) for end-to-end testing across multiple browsers (Chromium, Firefox, and WebKit). Tests run automatically on every push to the main branch and for all pull requests.

## Latest Test Reports

### GitHub Actions Artifacts

The most recent test reports are available as artifacts in GitHub Actions:

1. Visit the [Actions tab](https://github.com/SophiaHackLab/docusaurus/actions)
2. Click on the latest workflow run
3. Download artifacts:
   - **test-results-junit** - JUnit XML format for CI integration
   - **test-results-html** - Interactive HTML report with screenshots
   - **test-screenshots** - Screenshots from failed tests (if any)

### Viewing Reports Locally

To generate and view test reports on your local machine:

```bash
# Run full test suite
npm run test:local

# View HTML report
npm run test:report
```

## Test Coverage

Our e2e test suite includes:

### Homepage Tests (4 tests × 3 browsers)
- Page loading and title verification
- SophiaHackLab branding display
- Navigation links functionality
- Tagline display

### Sidebar Navigation Tests (4 tests × 3 browsers)
- Sidebar visibility and structure
- Projects section presence
- Navigation functionality
- Nested menu structure

### Project Pages Tests (18 tests × 3 browsers)
- All project pages (ROV, Triviak Real, Triviak Mini, Fête de la Science)
- Page loading and content display
- CONTRIBUTING and TODO pages
- Markdown rendering validation

**Total:** 69 tests × 3 browsers = 207 test executions per run

## Test Environments

Tests run in multiple environments:

| Environment | Trigger | Reports |
|-------------|---------|---------|
| **GitHub Actions** | Push to main, Pull requests | GitHub Actions Artifacts |
| **Local Development** | `npm run test:local` | `test-results/html/index.html` |
| **CI/CD** | Automated via GitHub Actions | JUnit XML + HTML |

## Understanding Test Results

### Test Status Indicators

- ✅ **Passed** - Test executed successfully
- ❌ **Failed** - Test assertion failed
- ⚠️ **Flaky** - Test passed on retry
- ⏭️ **Skipped** - Test was skipped

### JUnit XML Format

The JUnit XML report (`test-results/junit.xml`) contains:
- Test suite summary (total, passed, failed, skipped)
- Individual test results with execution time
- Error messages and stack traces for failures
- Compatible with most CI/CD platforms

### HTML Report

The HTML report (`test-results/html/index.html`) provides:
- Interactive test results browser
- Screenshots of test execution
- Detailed error messages and stack traces
- Performance metrics and timing
- Filterable and searchable results

## Continuous Integration

### Automated Testing Workflow

Every code change triggers:

1. **Build Verification** - Docusaurus builds successfully
2. **E2E Testing** - Full test suite across 3 browsers
3. **Report Generation** - JUnit XML and HTML reports
4. **Artifact Upload** - Reports saved for 30 days
5. **Summary Display** - Test results in GitHub Actions UI

### Pull Request Checks

All pull requests must pass:
- ✅ Build without errors
- ✅ E2E tests (minimum 95% pass rate)
- ✅ No broken links
- ✅ Proper markdown formatting

## Troubleshooting

### Test Failures

If tests fail:

1. **Check the HTML report** - Detailed error messages and screenshots
2. **Run locally** - `npm run test:local` to reproduce
3. **Review screenshots** - Available in test-results directory
4. **Check browser compatibility** - Test may fail in specific browser

### Common Issues

| Issue | Solution |
|-------|----------|
| Timeout errors | Increase timeout in `playwright.config.ts` |
| Selector not found | Update page selectors in test files |
| Server not starting | Check port 3000 is available |
| Tests flaky | Add explicit waits or retry logic |

## Contributing

When adding new features, please:

1. Add corresponding e2e tests
2. Run `npm run test:local` before committing
3. Ensure all tests pass in pull request checks
4. Update test documentation if needed

## Resources

- [Playwright Documentation](https://playwright.dev/)
- [Writing E2E Tests Guide](https://playwright.dev/docs/writing-tests)
- [Test Configuration](https://github.com/SophiaHackLab/docusaurus/blob/main/playwright.config.ts)
- [GitHub Actions Workflows](https://github.com/SophiaHackLab/docusaurus/tree/main/.github/workflows)

---

**Questions?** Contact the SophiaHackLab team at crew@shl.contact
