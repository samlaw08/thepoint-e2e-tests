# language: en
@ui @parking @regression
Feature: Contactless parking page UI components
  As a QA tester
  I want to verify the smart parking experience page UI
  So that members can find parking benefits and mall locations

  Background:
    Given the The Point website base URL is "https://www.thepoint.com.hk/en"
    And I open The Point page "contactless-parking.html"

  @page-content
  Scenario: Contactless parking page UI components are visible
    Then the page title should contain "Parking"
    And the "parking page main content" should be displayed
    And at least one "parking section heading" should be listed
    And the page should display text containing "Smart Parking Experience"
    And the page should display text containing "Parking Privileges"
    And the standard page chrome should be visible
