import { test, expect } from '@playwright/test';

test.describe('Homepage', () => {
  test('should load successfully', async ({ page }) => {
    await page.goto('/');

    // Check that the page loaded
    await expect(page).toHaveTitle(/SophiaHackLab/);

    // Check for main heading or content
    const heading = page.locator('h1').first();
    await expect(heading).toBeVisible();
  });

  test('should display SophiaHackLab branding', async ({ page }) => {
    await page.goto('/');

    // Check for the navbar with SophiaHackLab title
    const navbar = page.locator('nav').first();
    await expect(navbar).toContainText('SophiaHackLab');
  });

  test('should have working navigation links', async ({ page }) => {
    await page.goto('/');

    // Check for docs link
    const docsLink = page.locator('a:has-text("Documentation")').first();
    await expect(docsLink).toBeVisible();

    // Check for blog link
    const blogLink = page.locator('a:has-text("Blog")').first();
    await expect(blogLink).toBeVisible();

    // Check for GitHub link
    const githubLink = page.locator('a[href*="github.com"]').first();
    await expect(githubLink).toBeVisible();
  });

  test('should display tagline', async ({ page }) => {
    await page.goto('/');

    // Check for the tagline about collaborative hackerspace
    await expect(page.locator('body')).toContainText('hackerspace collaboratif');
  });
});
