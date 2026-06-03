# language: en
@ui @terms @regression
Feature: Terms and conditions page UI components
  As a QA tester
  I want to verify the terms and conditions page UI
  So that programme rules are published correctly

  Background:
    Given the The Point website base URL is "https://www.thepoint.com.hk/en"
    And I open The Point page "terms-and-conditions.html"

  @page-content
  Scenario: Terms and conditions page UI components are visible
    Then the page title should contain "Terms"
    And the "terms main content" should be displayed
    And the page should display text containing "Terms"
    And the standard page chrome should be visible
