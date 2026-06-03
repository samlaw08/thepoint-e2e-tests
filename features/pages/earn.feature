# language: en
@ui @earn @regression
Feature: Earn points page UI components
  As a QA tester
  I want to verify the earn-points page UI
  So that members understand how to accumulate The Point points

  Background:
    Given the The Point website base URL is "https://www.thepoint.com.hk/en"
    And I open The Point page "earn.html"

  @page-content
  Scenario: Earn page UI components are visible
    Then the page title should contain "Earning"
    And the "earn page main content" should be displayed
    And at least one "earn page section heading" should be listed
    And the page should display text containing "Earning bonus points so easy"
    And the page should display text containing "Go Royal"
    And the standard page chrome should be visible
