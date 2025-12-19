---
sidebar_position: 99
title: Contributing Guide
description: Learn how to contribute to the SophiaHackLab documentation
---

# Contributing to SophiaHackLab Documentation

Welcome to the SophiaHackLab documentation repository! We're excited that you want to contribute. This guide will help you get started.

## About SophiaHackLab

SophiaHackLab is a collaborative hackerspace for engineers, artists, scientists, entrepreneurs, and other creative people who share a workspace and socialization space in Sophia-Antipolis, France. This documentation site reflects our diverse community and projects.

**Website:** https://www.shl.contact/
**Location:** Space Antipolis, Building 9, Sophia-Antipolis
**Contact:** crew@shl.contact

## Table of Contents

- [Getting Started](#getting-started)
- [Development Workflow](#development-workflow)
- [How to Contribute](#how-to-contribute)
- [Adding New Projects](#adding-new-projects)
- [Documentation Standards](#documentation-standards)
- [Testing Requirements](#testing-requirements)
- [Pull Request Process](#pull-request-process)
- [Code of Conduct](#code-of-conduct)
- [Getting Help](#getting-help)

---

## Getting Started

### Prerequisites

- **Node.js** 18+ (recommend version 20)
- **npm** 9+
- **Git**
- Basic knowledge of Markdown

### Initial Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/SophiaHackLab/docusaurus.git
   cd docusaurus
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Start the development server:**
   ```bash
   npm start
   ```
   The site will open at `http://localhost:3000`

4. **Install Playwright browsers:**
   ```bash
   npx playwright install --with-deps
   ```
   This installs:
   - Chromium browser
   - Firefox browser
   - WebKit browser
   - System dependencies required for browser automation

5. **Verify everything works:**
   ```bash
   npm run test:local
   ```

---

## Development Workflow

### Local Development

Start the development server for live editing:

```bash
npm start
```

Changes to markdown files and code will automatically reload in your browser.

### Building for Production

Test the production build locally:

```bash
npm run build    # Build the site
npm run serve    # Serve the production build
```

### Running Tests

Always run tests before submitting a pull request:

```bash
# Run full test suite (recommended)
npm run test:local

# Or run tests individually
npm run build          # Build site
npm run serve &        # Serve in background
npm run test:e2e       # Run e2e tests
npm run test:report    # View HTML report
```

**Test Requirements:**
- All tests must pass (minimum 95% pass rate)
- Tests run across 3 browsers: Chromium, Firefox, WebKit
- Test reports are generated automatically

---

## How to Contribute

### Types of Contributions

We welcome contributions in many forms:

- **Documentation improvements** - Fix typos, clarify instructions, add examples
- **Project documentation** - Add or update project pages
- **New features** - Improve the site functionality
- **Bug fixes** - Fix broken links, formatting issues
- **Testing** - Add new tests or improve test coverage
- **Design** - Improve styling and user experience

### Quick Contribution Guide

1. **Create a new branch:**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes:**
   - Edit markdown files in `docs/`
   - Add images to `static/img/`
   - Update configuration if needed

3. **Test your changes:**
   ```bash
   npm start              # Verify locally
   npm run test:local     # Run full test suite
   ```

4. **Commit your changes:**
   ```bash
   git add .
   git commit -m "Description of your changes"
   ```

5. **Push to GitHub:**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create a Pull Request:**
   - Go to the repository on GitHub
   - Click "New Pull Request"
   - Select your branch
   - Fill in the PR template
   - Submit for review

### Contribution Workflow Diagram

```mermaid
graph TD
    A[Start: Fork Repository] --> B[Clone to Local]
    B --> C[Create Feature Branch]
    C --> D[Make Changes]
    D --> E[Test Locally]
    E --> F{Tests Pass?}
    F -->|No| D
    F -->|Yes| G[Commit Changes]
    G --> H[Push to GitHub]
    H --> I[Create Pull Request]
    I --> J[CI Tests Run]
    J --> K{Tests Pass?}
    K -->|No| L[Fix Issues]
    L --> D
    K -->|Yes| M[Code Review]
    M --> N{Approved?}
    N -->|Changes Requested| D
    N -->|Yes| O[Merge to Main]
    O --> P[Deploy to GitHub Pages]
    P --> Q[End: Contribution Complete]
```

---

## Adding New Projects

To add a new project to the documentation:

### 1. Create Project Directory

```bash
mkdir -p docs/projects/your-project-name
```

### 2. Create Required Files

Each project should have these two files:

**README.md** - Main project documentation:
```markdown
# Your Project Name

## Overview
Brief description of the project.

## Description
Detailed information about the project, its goals, and current status.

## Technologies
List of technologies, tools, and frameworks used.

## Team
Project leads and main contributors.

## Getting Involved
How SHL members can join and contribute.

## Resources
- Links to repositories
- Documentation
- External resources

## Contact
How to reach the project team.
```

**CONTRIBUTING.md** - Project-specific contribution guide:
```markdown
# Contributing to Your Project Name

## How to Contribute
Specific instructions for contributing to this project.

## Development Setup
Project-specific setup instructions.

## Project Structure
Overview of project files and directories.

## Coding Standards
Project-specific standards and conventions.

## Testing
How to test this project.
```


### 3. Verify in Sidebar

The sidebar automatically generates from the filesystem. Start the dev server to verify your project appears:

```bash
npm start
```

Navigate to your project page and verify all files are accessible.

### 4. Add Tests

Add tests for your new project in `tests/projects.spec.ts`:

```typescript
test('should load Your Project page', async ({ page }) => {
  await page.goto('/docs/projects/your-project-name');
  await expect(page).toHaveTitle(/Your Project Name/);
  const mainContent = page.locator('article, main').first();
  await expect(mainContent).toBeVisible();
});
```

---

## Documentation Standards

### Markdown Guidelines

- Use **clear, concise language**
- Use **headings** to organize content (H1 for title, H2 for sections, H3 for subsections)
- Use **code blocks** with language syntax highlighting
- Use **lists** for steps and bullet points
- Use **links** for references (relative for internal, absolute for external)
- Use **images** sparingly, store in `static/img/`

### File Naming

- Use **lowercase** with **hyphens** for directory names: `your-project-name`
- Use **UPPERCASE** for standard files: `README.md`, `CONTRIBUTING.md`
- Use **descriptive names** for other markdown files: `installation-guide.md`

### Frontmatter

Add frontmatter to control page metadata and sidebar ordering:

```markdown
---
sidebar_position: 1
title: Custom Page Title
description: Page description for SEO
---

# Page Content
```

### Code Examples

Always include:
- **Language identifier** for syntax highlighting
- **Comments** for complex code
- **Complete examples** that can be copy-pasted

Example:
```bash
# Install dependencies
npm install

# Start development server
npm start
```

### Links

- **Internal links:** Use relative paths
  ```markdown
  [README](./README.md)
  [Project](../projects/rov/README.md)
  ```

- **External links:** Use absolute URLs
  ```markdown
  [Docusaurus](https://docusaurus.io/)
  [SHL Website](https://www.shl.contact/)
  ```

---

## Testing Requirements

### Playwright Configuration

Our testing setup uses Playwright with the following configuration:

**Browsers Tested:**
- Chromium (Desktop Chrome)
- Firefox (Desktop Firefox)
- WebKit (Desktop Safari)

**Configuration Details** (`playwright.config.ts`):
- **Test Directory:** `./tests`
- **Base URL:** `http://localhost:3000`
- **Parallel Execution:** Tests run in parallel (except on CI)
- **Retries:** 2 retries on CI, 0 locally
- **Screenshots:** Captured on test failure
- **Trace:** Collected on first retry
- **Reporters:**
  - HTML report: `test-results/html/index.html`
  - JUnit XML: `test-results/junit.xml`
  - List (console output)

**Web Server:**
- Automatically starts dev server before tests
- Runs on port 3000
- 120 second timeout for server startup
- Reuses existing server in development

**Installing Browsers:**
If you haven't already, install Playwright browsers:
```bash
npx playwright install --with-deps
```

### Before Submitting a PR

You MUST run the full test suite and ensure tests pass:

```bash
npm run test:local
```

This will:
1. Build the production site
2. Serve it locally
3. Run 69 tests across 3 browsers
4. Generate test reports

### Expected Results

- **Minimum pass rate:** 95% (66/69 tests)
- **All browsers:** Tests should pass on Chromium, Firefox, and WebKit
- **No build errors:** Build should complete without errors
- **No broken links:** All internal links should work

### Test Reports

After running tests, view the HTML report:

```bash
npm run test:report
```

This opens an interactive report showing:
- Test results per browser
- Screenshots of failures
- Detailed error messages

### Adding New Tests

If you add new pages or features, add corresponding tests in `tests/`:

```typescript
import { test, expect } from '@playwright/test';

test.describe('Your Feature', () => {
  test('should work as expected', async ({ page }) => {
    await page.goto('/your-page');
    await expect(page).toHaveTitle(/Expected Title/);
    // Add more assertions
  });
});
```

---

## Pull Request Process

### Before Creating a PR

1. **Sync with main branch:**
   ```bash
   git checkout main
   git pull origin main
   git checkout your-branch
   git rebase main
   ```

2. **Run tests locally:**
   ```bash
   npm run test:local
   ```

3. **Review your changes:**
   ```bash
   git diff main
   ```

### Creating a Pull Request

1. **Push your branch:**
   ```bash
   git push origin your-branch
   ```

2. **Open PR on GitHub:**
   - Click "New Pull Request"
   - Select `main` as base branch
   - Select your branch as compare branch

3. **Fill in PR template:**
   - **Title:** Clear, descriptive summary
   - **Description:** What changes you made and why
   - **Testing:** Confirm you ran tests locally
   - **Screenshots:** Add if you changed UI/styling

4. **Submit for review**

### PR Requirements

Your PR must:
- ✅ Pass all automated tests (GitHub Actions)
- ✅ Have a clear description
- ✅ Reference related issues (if any)
- ✅ Follow documentation standards
- ✅ Not introduce broken links
- ✅ Build successfully

### Review Process

1. **Automated checks** run via GitHub Actions:
   - Build verification
   - E2E tests (69 tests × 3 browsers)
   - Test report generation

2. **Manual review** by maintainers:
   - Code quality
   - Documentation clarity
   - Consistency with project standards

3. **Feedback incorporation:**
   - Address review comments
   - Push updates to your branch
   - Request re-review

4. **Merge:**
   - Once approved, your PR will be merged
   - Site will automatically deploy to GitHub Pages

---

## Code of Conduct

### Our Values

As a collaborative hackerspace, SophiaHackLab values:

- **Inclusivity** - Welcome people from all backgrounds
- **Respect** - Treat everyone with kindness and consideration
- **Collaboration** - Work together, share knowledge
- **Creativity** - Encourage experimentation and innovation
- **Openness** - Share ideas and resources freely

### Expected Behavior

- Be respectful and considerate in all interactions
- Provide constructive feedback
- Help others learn and grow
- Credit others for their contributions
- Welcome newcomers and help them get started

### Unacceptable Behavior

- Harassment or discrimination of any kind
- Disrespectful or inflammatory comments
- Personal attacks or trolling
- Publishing others' private information
- Other conduct inappropriate for a professional setting

### Reporting Issues

If you experience or witness unacceptable behavior:
- Contact: crew@shl.contact
- Maintainers will review and take appropriate action
- All reports will be handled confidentially

---

## Getting Help

### Documentation Resources

- **[README.md](https://github.com/SophiaHackLab/docusaurus/blob/main/README.md)** - Main project documentation
- **[DEPLOYMENT.md](https://github.com/SophiaHackLab/docusaurus/blob/main/DEPLOYMENT.md)** - Deployment instructions
- **[PROJECT_SUMMARY.md](https://github.com/SophiaHackLab/docusaurus/blob/main/PROJECT_SUMMARY.md)** - Complete project overview

### External Resources

- **[Docusaurus Documentation](https://docusaurus.io/docs)** - Official Docusaurus docs
- **[Playwright Documentation](https://playwright.dev/)** - Testing framework docs
- **[GitHub Actions Documentation](https://docs.github.com/en/actions)** - CI/CD docs
- **[Markdown Guide](https://www.markdownguide.org/)** - Markdown syntax reference

### Getting Support

**For Documentation Questions:**
- Open an issue on GitHub
- Ask in SHL Slack/Discord
- Email: crew@shl.contact

**For Technical Issues:**
- Check existing GitHub issues
- Review troubleshooting in [DEPLOYMENT.md](https://github.com/SophiaHackLab/docusaurus/blob/main/DEPLOYMENT.md)
- Check Docusaurus documentation
- Ask maintainers for help

**For SophiaHackLab Questions:**
- Visit: https://www.shl.contact/
- Email: crew@shl.contact
- Visit us: Space Antipolis, Building 9, Sophia-Antipolis

---

## Project Structure Reference

```
docusaurus/
├── .github/workflows/       # GitHub Actions CI/CD
│   ├── deploy.yml          # Automated deployment
│   └── test.yml            # E2E testing
├── docs/                   # Documentation markdown files
│   ├── intro.md            # Introduction page
│   ├── test-reports.md     # Test reports documentation
│   └── projects/           # Project documentation
│       ├── fete_de_la_science/
│       ├── rov/
│       └── triviak/
│           ├── mini/
│           └── real/
├── blog/                   # Blog posts (optional)
├── src/                    # React components
│   ├── components/         # Custom React components
│   ├── css/               # Global styles
│   └── pages/             # Custom pages
├── static/                 # Static assets
│   ├── img/               # Images
│   └── test-reports/      # Test reports (GitHub Pages)
├── tests/                  # Playwright e2e tests
│   ├── homepage.spec.ts
│   ├── sidebar.spec.ts
│   └── projects.spec.ts
├── scripts/                # Utility scripts
│   ├── test-local.sh      # Local testing script
│   └── copy-test-reports.sh
├── docusaurus.config.ts    # Docusaurus configuration
├── playwright.config.ts    # Playwright configuration
├── sidebars.ts            # Sidebar configuration
└── package.json           # Dependencies and scripts
```

---

## Quick Reference

### Common Commands

```bash
# Development
npm start              # Start dev server
npm run build          # Build for production
npm run serve          # Serve production build

# Testing
npm run test:e2e       # Run e2e tests
npm run test:local     # Full test suite
npm run test:report    # View test report

# Maintenance
npm run clear          # Clear Docusaurus cache
npm install            # Install/update dependencies
```

### Useful Git Commands

```bash
# Branch management
git checkout main           # Switch to main
git pull origin main        # Update main branch
git checkout -b feature/x   # Create new branch
git branch -d feature/x     # Delete branch

# Making changes
git status                  # Check status
git add .                   # Stage all changes
git commit -m "message"     # Commit changes
git push origin branch      # Push to GitHub

# Syncing
git fetch origin           # Fetch updates
git rebase main            # Rebase on main
git pull --rebase          # Pull with rebase
```

---

## Questions?

If you have any questions about contributing:

1. Check the documentation resources above
2. Search existing GitHub issues
3. Ask in SHL community channels
4. Email crew@shl.contact

**Thank you for contributing to SophiaHackLab!** 🚀

---

**Website:** https://www.shl.contact/
**Repository:** https://github.com/SophiaHackLab/docusaurus
**Live Site:** https://sophiahacklab.github.io/docusaurus/
