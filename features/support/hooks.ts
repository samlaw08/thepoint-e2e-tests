import {
  After,
  AfterAll,
  Before,
  BeforeAll,
  setDefaultTimeout,
  setWorldConstructor,
  type ITestCaseHookParameter,
} from '@cucumber/cucumber';
import { chromium, type Browser } from '@playwright/test';
import { CustomWorld } from './world';

setDefaultTimeout(60_000);
setWorldConstructor(CustomWorld);

Before({ tags: '@journey' }, () => {
  setDefaultTimeout(20 * 60 * 1000);
});

let browser: Browser;

const isHeaded =
  process.env.HEADED === '1' ||
  process.env.HEADED === 'true' ||
  process.env.PWDEBUG === '1';

BeforeAll(async () => {
  browser = await chromium.launch({
    headless: !isHeaded,
    slowMo: isHeaded ? 100 : 0,
  });
});

AfterAll(async () => {
  await browser?.close();
});

Before(async function (this: CustomWorld) {
  this.browser = browser;
  this.page = await browser.newPage({
    viewport: { width: 1280, height: 900 },
    locale: 'en-HK',
  });
});

After(async function (this: CustomWorld, scenario: ITestCaseHookParameter) {
  if (this.page) {
    const url = this.page.url();
    const title = await this.page.title().catch(() => '(unknown)');
    const status = scenario.result?.status ?? 'UNKNOWN';

    await this.attach(
      [
        `Scenario: ${scenario.pickle.name}`,
        `Status: ${status}`,
        `URL: ${url}`,
        `Page title: ${title}`,
        `Base URL: ${this.baseURL}`,
      ].join('\n'),
      'text/plain',
    );

    const screenshot = await this.page.screenshot({ fullPage: true });
    await this.attach(screenshot, 'image/png');
  }

  await this.page?.close();
});
