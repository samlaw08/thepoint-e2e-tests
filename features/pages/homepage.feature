# language: en
@ui @homepage @regression
Feature: Homepage UI components
  As a QA tester
  I want to verify homepage-specific UI on The Point EN site
  So that visitors see promotions, programme overview, and reward highlights

  Background:
    Given the The Point website base URL is "https://www.thepoint.com.hk/en"
    And I open The Point page ""

  @page-content
  Scenario: Homepage sections are visible
    Then the "homepage main content" should be displayed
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
    And the "homepage rewards section title" should be displayed
    And the page should display text containing "Explore more extraordinary privileges"
    And the "homepage discover more link" should be displayed
    And the page should display text containing "Explore more"

  @top-of-page
  Scenario: Top of page UI components are visible
    Then the "homepage important notice banner" should be displayed
    And the page should display text containing "Important Notice"
    And the page should display text containing "phishing"
    And the "homepage notice learn more link" should be displayed
    And the "site header" should be displayed
    And the "homepage site logo" should be displayed
    And the "main navigation menu" should be displayed
    And the main navigation link "Earn" should be visible
    And the main navigation link "Rewards" should be visible
    And the main navigation link "The Point Gold" should be visible
    And the main navigation link "Latest Promotions" should be visible
    And the main navigation link "Contactless Parking" should be visible
    And the main navigation link "Questionmark icon" should be visible
    And the main navigation link "Join Us" should be visible
    And the "language switcher" should be displayed
