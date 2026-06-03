# language: en
@ui @gold @regression
Feature: Gold privileges page UI components
  As a QA tester
  I want to verify The Point Gold tier benefits UI
  So that members see exclusive Gold privileges content

  Background:
    Given the The Point website base URL is "https://www.thepoint.com.hk/en"
    And I open The Point page "Gold-privileges.html"

  @page-content
  Scenario: Gold privileges page UI components are visible
    Then the page title should contain "Gold"
    And the "Gold privileges main content" should be displayed
    And at least one "Gold tier content block" should be listed
    And the standard page chrome should be visible
