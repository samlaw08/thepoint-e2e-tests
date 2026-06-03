# language: en
@ui @journey @regression
Feature: Full site UI journey
  As a visitor exploring The Point membership programme
  I want to walk through every major page in one session
  So that all page-level UI components are verified on each section

  Background:
    Given the The Point website base URL is "https://www.thepoint.com.hk/en"

  @journey @homepage
  Scenario: Homepage
    Given I open The Point page ""
    Then the page title should contain "The Point"
    And the "homepage important notice banner" should be displayed
    And the page should display text containing "Important Notice"
    And the "homepage notice learn more link" should be displayed
    And the "site header" should be displayed
    And the "homepage site logo" should be displayed
    And the "main navigation menu" should be displayed
    And the main navigation link "Earn" should be visible
    And the main navigation link "Rewards" should be visible
    And the main navigation link "The Point Gold" should be visible
    And the main navigation link "Latest Promotions" should be visible
    And the main navigation link "Contactless Parking" should be visible
    And the main navigation link "Join Us" should be visible
    And the "language switcher" should be displayed
    And the "homepage main content" should be displayed
    And the "homepage hero banner" should be displayed
    And the "homepage hero carousel" should be displayed
    And the "homepage hero carousel" should contain at least 1 slide
    And the "homepage carousel pagination" should be displayed
    And the "homepage carousel next button" should be displayed
    And the "homepage carousel prev button" should be displayed
    And the "homepage about section" should be displayed
    And the page should display text containing "About The Point Member Reward Program"
    And the "homepage earn points section" should be displayed
    And the "homepage earn section title" should be displayed
    And the page should display text containing "Earn 1 point for every"
    And the "homepage redeem section" should be displayed
    And the "homepage redeem section title" should be displayed
    And the page should display text containing "Using points is as fast and easy as earning"
    And the "homepage rewards highlights section" should be displayed
    And the standard page chrome should be visible

  @journey @earn
  Scenario: Earn points
    Given I open The Point page "earn.html"
    Then the "earn page main content" should be displayed
    And the page should display text containing "Earning bonus points"
    And the standard page chrome should be visible

  @journey @reward
  Scenario: Rewards
    Given I open The Point page "reward.html"
    Then the "reward page main content" should be displayed
    And the page should display text containing "Spend points as cash"
    And the standard page chrome should be visible

  @journey @gold
  Scenario: Gold privileges
    Given I open The Point page "Gold-privileges.html"
    Then the "Gold privileges main content" should be displayed
    And at least one "Gold tier content block" should be listed
    And the standard page chrome should be visible

  @journey @promotion
  Scenario: Latest promotions
    Given I open The Point page "latest-promotion.html"
    Then the "promotions page title" should show title "The Latest Offers and Promotion"
    And the "promotions carousel" should be displayed
    And the standard page chrome should be visible

  @journey @parking
  Scenario: Contactless parking
    Given I open The Point page "contactless-parking.html"
    Then the "parking page main content" should be displayed
    And the page should display text containing "Smart Parking"
    And the standard page chrome should be visible

  @journey @registration
  Scenario: Membership registration
    Given I open The Point page "new-registration.html"
    Then the "registration page title" should show title "Member Registration"
    And the "registration form wrapper" should be displayed
    And the standard page chrome should be visible

  @journey @faq
  Scenario: FAQ
    Given I open The Point page "faq.html"
    Then the "FAQ main content" should be displayed
    And the page should display text containing "forget"
    And the standard page chrome should be visible

  @journey @privacy
  Scenario: Privacy policy
    Given I open The Point page "privacy-policy.html"
    Then the "privacy policy page title" should show title "Privacy Policy Statement"
    And the "privacy policy main content" should be displayed
    And the standard page chrome should be visible

  @journey @terms
  Scenario: Terms and conditions
    Given I open The Point page "terms-and-conditions.html"
    Then the "terms main content" should be displayed
    And the page should display text containing "Terms"
    And the standard page chrome should be visible
