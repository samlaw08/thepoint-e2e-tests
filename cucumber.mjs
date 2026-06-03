const common = {
  import: ['features/support/hooks.ts', 'features/step-definitions/steps.ts'],
  format: [
    'progress',
    'message:cucumber-report/messages.ndjson',
    'html:cucumber-report/index.html',
    'junit:cucumber-report/junit.xml',
    'json:cucumber-report/results.json',
  ],
  formatOptions: {
    html: { externalAttachments: true },
  },
  tags: 'not @wip',
};

/** @type {import('@cucumber/cucumber').IConfiguration} */
export default {
  ...common,
  paths: ['features/**/*.feature'],
  parallel: 1,
};

export const pages = {
  ...common,
  paths: ['features/pages/**/*.feature', 'features/common/**/*.feature'],
  parallel: 1,
};

export const journey = {
  ...common,
  paths: ['features/journeys/full-site-ui-journey.feature'],
  parallel: 1,
};
