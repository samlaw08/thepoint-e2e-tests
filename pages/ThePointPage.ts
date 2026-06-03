import { expect, type Page } from '@playwright/test';

/** Shared helpers for https://www.thepoint.com.hk/en/ */
export class ThePointPage {
  constructor(readonly page: Page) {}

  private async waitForLoadingOverlays(): Promise<void> {
    for (const selector of ['#loading', '.page-loading']) {
      const overlay = this.page.locator(selector);
      if ((await overlay.count()) === 0) {
        continue;
      }
      await overlay
        .first()
        .waitFor({ state: 'hidden', timeout: 30_000 })
        .catch(() => overlay.first().waitFor({ state: 'detached', timeout: 5_000 }).catch(() => undefined));
    }
  }

  async dismissCookieBanner(): Promise<void> {
    const agree = this.page.locator('.cookie_btn').filter({ hasText: 'Agree' }).first();
    if (await agree.isVisible().catch(() => false)) {
      await agree.click({ timeout: 5_000 }).catch(() => undefined);
    }
  }

  async dismissLoadingMask(): Promise<void> {
    await this.waitForLoadingOverlays();
    await this.dismissCookieBanner();
    await this.waitForLoadingOverlays();
    await this.page.locator('.site-main, .module-main').first().waitFor({ state: 'visible', timeout: 20_000 });
  }

  async expectMainNavigation(): Promise<void> {
    const labels = ['Earn', 'Rewards', 'Latest Promotions', 'Contactless Parking', 'Join Us'];
    for (const label of labels) {
      await expect(
        this.page.locator('.menu-content, .site-header').getByRole('link', { name: new RegExp(label) }).first(),
      ).toBeVisible();
    }
  }

  async expectLanguageSwitcher(): Promise<void> {
    const langList = this.page.locator('.lang-list');
    if (!(await langList.isVisible().catch(() => false))) {
      const langToggle = this.page.locator('.lang-toggle, .btn-lang, [class*="lang"]').first();
      if (await langToggle.isVisible().catch(() => false)) {
        await langToggle.click();
      }
    }
    const langs = this.page.locator('.lang-list, .site-header');
    for (const label of ['EN', '繁', '简']) {
      await expect(langs.getByText(label, { exact: true }).first()).toBeAttached();
    }
  }

  async expectStandardChrome(): Promise<void> {
    await expect(this.page.locator('.site-header')).toBeVisible();
    await expect(this.page.locator('.site-footer')).toBeVisible();
    await this.expectMainNavigation();
    await this.expectLanguageSwitcher();
  }
}
