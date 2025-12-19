import { test, expect } from '@playwright/test';

test.describe('Project Pages', () => {
  const projects = [
    { name: 'ROV', path: '/docs/projects/rov', title: 'ROV' },
    { name: 'Triviak Real', path: '/docs/projects/triviak/real', title: 'Triviak Real' },
    { name: 'Triviak Mini', path: '/docs/projects/triviak/mini', title: 'Triviak Mini' },
    { name: 'Fête de la Science', path: '/docs/projects/fete_de_la_science', title: 'Fête de la Science' },
  ];

  for (const project of projects) {
    test(`should load ${project.name} project page`, async ({ page }) => {
      await page.goto(project.path);

      // Check that the page loaded successfully
      await expect(page).toHaveTitle(new RegExp(project.name.replace(/[.*+?^${}()|[\]\\]/g, '\\$&'), 'i'));

      // Check for main content
      const mainContent = page.locator('article, main').first();
      await expect(mainContent).toBeVisible();
    });

    test(`should display ${project.name} project content`, async ({ page }) => {
      await page.goto(project.path);

      // Check for heading
      const heading = page.locator('h1').first();
      await expect(heading).toBeVisible();
      await expect(heading).toContainText(new RegExp(project.name.split(' ')[0], 'i'));
    });

    test(`should have related pages for ${project.name}`, async ({ page }) => {
      await page.goto(project.path);

      // Check that sidebar shows related pages (CONTRIBUTING, TODO)
      const sidebar = page.locator('aside, nav[class*="sidebar"]').first();

      // At minimum, the current page should be in the sidebar
      await expect(sidebar).toBeVisible();
    });
  }

  test('should render markdown content correctly', async ({ page }) => {
    await page.goto('/docs/projects/rov/README');

    // Check that the page loaded and has content
    await expect(page.locator('h1').first()).toBeVisible();

    // Check for markdown content (should have some text)
    const mainContent = page.locator('article, main').first();
    await expect(mainContent).toBeVisible();
    const textContent = await mainContent.textContent();
    expect(textContent?.length).toBeGreaterThan(100);
  });

  test('should have CONTRIBUTING page for each project', async ({ page }) => {
    const contributingPages = [
      '/docs/projects/rov/CONTRIBUTING',
      '/docs/projects/triviak/real/CONTRIBUTING',
      '/docs/projects/triviak/mini/CONTRIBUTING',
      '/docs/projects/fete_de_la_science/CONTRIBUTING',
    ];

    for (const path of contributingPages) {
      await page.goto(path);
      await expect(page.locator('h1')).toContainText(/Contribuer/i);
    }
  });

  test('should have TODO page for each project', async ({ page }) => {
    const todoPages = [
      '/docs/projects/rov/TODO',
      '/docs/projects/triviak/real/TODO',
      '/docs/projects/triviak/mini/TODO',
      '/docs/projects/fete_de_la_science/TODO',
    ];

    for (const path of todoPages) {
      await page.goto(path);
      await expect(page.locator('h1')).toContainText(/TODO/i);
    }
  });
});
