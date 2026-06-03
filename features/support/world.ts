import { World, type IWorldOptions } from '@cucumber/cucumber';
import type { Browser, Page } from '@playwright/test';

export class CustomWorld extends World {
  browser!: Browser;
  page!: Page;
  baseURL = process.env.BASE_URL ?? 'https://www.thepoint.com.hk/en/';

  constructor(options: IWorldOptions) {
    super(options);
  }
}
