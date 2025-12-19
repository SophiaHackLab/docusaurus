import { test, expect } from '@playwright/test';

test.describe('Sidebar Navigation', () => {
  test('should display sidebar on docs page', async ({ page }) => {
    await page.goto('/docs/intro');

    // Check that sidebar is visible
    const sidebar = page.locator('aside.theme-doc-sidebar-container, nav[class*="sidebar"]').first();
    await expect(sidebar).toBeVisible();
  });

  test('should have projects section in sidebar', async ({ page }) => {
    await page.goto('/docs/intro');

    // Wait for sidebar to load
    await page.waitForSelector('aside, nav[class*="sidebar"]', { timeout: 5000 });

    // Check for projects in the sidebar (French: "Projets")
    const sidebarContent = page.locator('aside, nav[class*="sidebar"]').first();
    await expect(sidebarContent).toContainText(/Projets/);
  });

  test('should navigate to project pages from sidebar', async ({ page }) => {
    await page.goto('/docs/intro');

    // Wait for sidebar
    await page.waitForSelector('aside, nav[class*="sidebar"]', { timeout: 5000 });

    // Try to find and click a project link (e.g., ROV)
    const rovLink = page.locator('a:has-text("ROV"), a:has-text("rov")').first();

    if (await rovLink.isVisible()) {
      await rovLink.click();

      // Verify we navigated to the ROV page
      await expect(page).toHaveURL(/.*rov/);
    }
  });

  test('should show nested menu structure', async ({ page }) => {
    await page.goto('/docs/intro');

    // Wait for sidebar to load
    await page.waitForSelector('aside, nav[class*="sidebar"]', { timeout: 5000 });

    // Check that there are nested items (categories)
    const categories = page.locator('ul[class*="menu__list"] > li').count();
    await expect(await categories).toBeGreaterThan(0);
  });
});
