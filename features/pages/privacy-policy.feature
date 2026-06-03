# language: en
@ui @policy @regression
Feature: Privacy policy page UI components
  As a QA tester
  I want to verify the privacy policy page UI
  So that legal disclosures are accessible

  Background:
    Given the The Point website base URL is "https://www.thepoint.com.hk/en"
    And I open The Point page "privacy-policy.html"

  @page-content
  Scenario: Privacy policy page UI components are visible
    Then the page title should contain "Privacy"
    And the "privacy policy page title" should show title "Privacy Policy Statement"
    And the "privacy policy main content" should be displayed
    And the standard page chrome should be visible
