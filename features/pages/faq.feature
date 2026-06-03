# language: en
@ui @faq @regression
Feature: FAQ page UI components
  As a QA tester
  I want to verify the frequently asked questions page UI
  So that members can find answers to common enquiries

  Background:
    Given the The Point website base URL is "https://www.thepoint.com.hk/en"
    And I open The Point page "faq.html"

  @page-content
  Scenario: FAQ page UI components are visible
    Then the page title should contain "FAQ"
    And the "FAQ main content" should be displayed
    And the page should display text containing "FAQ"
    And the page should display text containing "point registration"
    And the page should display text containing "forget"
    And the standard page chrome should be visible
