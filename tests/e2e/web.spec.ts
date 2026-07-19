/**
 * End-to-End Test Example
 * Testing complete user flows
 */

import { test, expect } from '@playwright/test';

test.describe('AIONEX E2E Tests', () => {
  test.beforeEach(async ({ page }) => {
    // Navigate to the application
    await page.goto('http://localhost:3000');
  });

  test('should complete login flow', async ({ page }) => {
    // Click login button
    await page.click('text=Sign In');
    
    // Fill login form
    await page.fill('input[type="email"]', 'test@example.com');
    await page.fill('input[type="password"]', 'Test123!');
    
    // Submit form
    await page.click('button[type="submit"]');
    
    // Wait for redirect
    await page.waitForURL('**/dashboard');
    
    // Verify dashboard loaded
    await expect(page.locator('h1')).toContainText('Dashboard');
  });

  test('should register new user', async ({ page }) => {
    // Navigate to registration
    await page.click('text=Sign Up');
    
    // Fill registration form
    await page.fill('input[name="email"]', 'newuser@example.com');
    await page.fill('input[name="password"]', 'Test123!');
    await page.fill('input[name="firstName"]', 'New');
    await page.fill('input[name="lastName"]', 'User');
    
    // Submit form
    await page.click('button[type="submit"]');
    
    // Wait for verification email
    await expect(page.locator('text=Verify your email')).toBeVisible();
  });

  test('should create and view AI prediction', async ({ page }) => {
    // Login first
    await page.click('text=Sign In');
    await page.fill('input[type="email"]', 'test@example.com');
    await page.fill('input[type="password"]', 'Test123!');
    await page.click('button[type="submit"]');
    await page.waitForURL('**/dashboard');
    
    // Navigate to AI section
    await page.click('text=AI Services');
    
    // Select model
    await page.selectOption('select[name="model"]', 'sentiment-analysis');
    
    // Enter input
    await page.fill('textarea[name="input"]', 'This product is amazing!');
    
    // Submit prediction request
    await page.click('button:text("Predict")');
    
    // Wait for results
    await page.waitForSelector('.prediction-result');
    
    // Verify results
    const result = await page.locator('.prediction-result').textContent();
    expect(result).toContain('Positive');
    expect(result).toContain('Confidence:');
  });

  test('should upload and manage files', async ({ page }) => {
    // Login
    await page.click('text=Sign In');
    await page.fill('input[type="email"]', 'test@example.com');
    await page.fill('input[type="password"]', 'Test123!');
    await page.click('button[type="submit"]');
    await page.waitForURL('**/dashboard');
    
    // Navigate to files
    await page.click('text=Files');
    
    // Upload file
    const fileInput = await page.input[type="file"];
    await fileInput?.setInputFiles('test-file.txt');
    
    // Wait for upload completion
    await page.waitForSelector('.file-upload-success');
    
    // Verify file appears in list
    const fileItem = await page.locator('text=test-file.txt');
    await expect(fileItem).toBeVisible();
    
    // Delete file
    await page.click('.delete-file-button');
    await page.click('button:text("Confirm")');
    
    // Verify file removed
    await expect(fileItem).not.toBeVisible();
  });

  test('should handle responsive design', async ({ page }) => {
    // Test mobile viewport
    await page.setViewportSize({ width: 375, height: 812 });
    await page.goto('http://localhost:3000');
    
    // Mobile menu should be visible
    await expect(page.locator('.mobile-menu-button')).toBeVisible();
    
    // Test tablet viewport
    await page.setViewportSize({ width: 768, height: 1024 });
    await page.goto('http://localhost:3000');
    
    // Tablet layout should be visible
    await expect(page.locator('.tablet-layout')).toBeVisible();
    
    // Test desktop viewport
    await page.setViewportSize({ width: 1280, height: 800 });
    await page.goto('http://localhost:3000');
    
    // Desktop layout should be visible
    await expect(page.locator('.desktop-layout')).toBeVisible();
  });
});
