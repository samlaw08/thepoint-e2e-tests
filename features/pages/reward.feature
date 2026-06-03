# language: en
@ui @reward @regression
Feature: Rewards page UI components
  As a QA tester
  I want to verify the rewards redemption page UI
  So that members can discover how to use their points

  Background:
    Given the The Point website base URL is "https://www.thepoint.com.hk/en"
    And I open The Point page "reward.html"

  @page-content
  Scenario: Reward page UI components are visible
    Then the page title should contain "flexible"
    And the "reward page main content" should be displayed
    And at least one "reward page section heading" should be listed
    And the page should display text containing "Using The Point bonus points"
    And the page should display text containing "Spend points as cash"
    And the standard page chrome should be visible
