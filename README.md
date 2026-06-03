# The Point EN – E2E UI Automation

Browser automation for [The Point EN site](https://www.thepoint.com.hk/en/) using **Gherkin (Cucumber)** and **Playwright**.

## Prerequisites

- Node.js 18+
- Network access to `https://www.thepoint.com.hk`

## Setup

```bash
cd thepoint-e2e-tests
npm install
npx playwright install chromium
```

## Run tests

```bash
# All Gherkin scenarios
npm test

# Visible browser
npm run test:headed

# Page features only (faster)
npm run test:pages

# Full-site journey (all pages in one run)
npm run test:journey

# Open HTML report
npm run report:gherkin
```

## Gherkin coverage

| Feature file | Page | URL path |
|--------------|------|----------|
| `features/pages/homepage.feature` | Homepage | `/en/` |
| `features/pages/earn.feature` | Earn points | `earn.html` |
| `features/pages/reward.feature` | Rewards | `reward.html` |
| `features/pages/gold-privileges.feature` | The Point Gold | `Gold-privileges.html` |
| `features/pages/latest-promotion.feature` | Promotions | `latest-promotion.html` |
| `features/pages/contactless-parking.feature` | Parking | `contactless-parking.html` |
| `features/pages/new-registration.feature` | Registration | `new-registration.html` |
| `features/pages/faq.feature` | FAQ | `faq.html` |
| `features/pages/privacy-policy.feature` | Privacy | `privacy-policy.html` |
| `features/pages/terms-and-conditions.feature` | Terms | `terms-and-conditions.html` |
| `features/common/global-chrome.feature` | Shared header/footer | (all pages) |
| `features/journeys/full-site-ui-journey.feature` | Full site tour | (all pages) |

## Configuration

| Variable | Default | Description |
|----------|---------|-------------|
| `BASE_URL` | `https://www.thepoint.com.hk/en/` | Override base URL |
| `HEADED` | `0` | Set to `1` for headed browser |

## Project structure

```
thepoint-e2e-tests/
├── features/
│   ├── common/          # Global chrome (header, footer, loading)
│   ├── pages/           # One .feature per page
│   ├── journeys/        # Full-site UI journey
│   ├── step-definitions/
│   └── support/
├── pages/               # Page Object Model
└── cucumber.mjs
```
