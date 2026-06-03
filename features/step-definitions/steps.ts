import { defineStep, Given, Then } from '@cucumber/cucumber';
import { expect } from '@playwright/test';
import { ThePointPage } from '../../pages/ThePointPage';
import { CustomWorld } from '../support/world';
import { PAGE_TITLE_CHECKS, resolveComponent } from './page-components';

function thePointPage(this: CustomWorld) {
  return new ThePointPage(this.page);
}

Given('the The Point website base URL is {string}', function (this: CustomWorld, url: string) {
  this.baseURL = url.endsWith('/') ? url : `${url}/`;
});

async function openPage(this: CustomWorld, path: string): Promise<void> {
  const normalized = path.startsWith('/') ? path.slice(1) : path;
  const url = normalized ? `${this.baseURL}${normalized}` : this.baseURL;
  await this.page.goto(url, { waitUntil: 'domcontentloaded' });
}

defineStep('I open The Point page {string}', async function (this: CustomWorld, path: string) {
  await openPage.call(this, path);
  await thePointPage.call(this).dismissLoadingMask();
});

Then('the {string} should be displayed', async function (this: CustomWorld, name: string) {
  const selector = resolveComponent(name);
  const section = this.page.locator(selector).first();
  await thePointPage.call(this).dismissLoadingMask();
  await section.scrollIntoViewIfNeeded();
  await expect(section).toBeVisible({ timeout: 20_000 });
});

Then('the {string} should show title {string}', async function (this: CustomWorld, titleName: string, text: string) {
  const check = PAGE_TITLE_CHECKS[titleName];
  if (!check?.exact) {
    throw new Error(`Unknown page title check "${titleName}".`);
  }
  await expect(this.page.locator(check.selector).filter({ hasText: check.exact }).first()).toBeVisible();
});

Then('at least one {string} should be listed', async function (this: CustomWorld, name: string) {
  const selector = resolveComponent(name);
  expect(await this.page.locator(selector).count()).toBeGreaterThan(0);
});

Then('the {string} should contain at least {int} slide', async function (this: CustomWorld, name: string, count: number) {
  const selector = resolveComponent(name);
  expect(await this.page.locator(`${selector} .swiper-slide`).count()).toBeGreaterThanOrEqual(count);
});

Then('the standard page chrome should be visible', async function (this: CustomWorld) {
  await thePointPage.call(this).expectStandardChrome();
});

Then('the main navigation link {string} should be visible', async function (this: CustomWorld, label: string) {
  await expect(
    this.page.locator('.menu-content, .site-header').getByRole('link', { name: new RegExp(label) }).first(),
  ).toBeVisible();
});

Then('the page should display text containing {string}', async function (this: CustomWorld, text: string) {
  await expect(this.page.getByText(text, { exact: false }).first()).toBeVisible();
});

Then('the page title should contain {string}', async function (this: CustomWorld, text: string) {
  await expect(this.page).toHaveTitle(new RegExp(text, 'i'));
});

Then('the {string} should be hidden', async function (this: CustomWorld, name: string) {
  const selector = resolveComponent(name);
  const mask = this.page.locator(selector);
  if ((await mask.count()) === 0) {
    return;
  }
  await expect(mask).toBeHidden({ timeout: 30_000 });
});
