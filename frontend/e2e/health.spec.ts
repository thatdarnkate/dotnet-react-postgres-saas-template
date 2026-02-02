import { test, expect } from '@playwright/test'

test.describe('Health Check', () => {
  test('should display landing page', async ({ page }) => {
    await page.goto('/')
    await expect(page.getByRole('heading', { name: /saas application/i })).toBeVisible()
  })

  test('should have Check Health button', async ({ page }) => {
    await page.goto('/')
    await expect(page.getByRole('button', { name: /check health/i })).toBeVisible()
  })

  test('should show health status after clicking button', async ({ page }) => {
    await page.goto('/')
    await page.getByRole('button', { name: /check health/i }).click()
    await expect(page.getByText(/healthy/i)).toBeVisible({ timeout: 10000 })
  })
})
