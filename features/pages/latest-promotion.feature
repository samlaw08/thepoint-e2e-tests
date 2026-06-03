# language: en
@ui @promotion @regression
Feature: Latest promotions page UI components
  As a QA tester
  I want to verify the latest promotions listing UI
  So that members can browse current campaigns

  Background:
    Given the The Point website base URL is "https://www.thepoint.com.hk/en"
    And I open The Point page "latest-promotion.html"

  @page-content
  Scenario: Latest promotions page UI components are visible
    Then the page title should contain "promotion"
    And the "promotions page title" should show title "The Latest Offers and Promotion"
    And the "promotions carousel" should be displayed
    And the "promotions carousel" should contain at least 1 slide
    And the standard page chrome should be visible
