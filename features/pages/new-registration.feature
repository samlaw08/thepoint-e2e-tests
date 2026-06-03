# language: en
@ui @registration @regression
Feature: Membership registration page UI components
  As a QA tester
  I want to verify the membership sign-up page UI
  So that new users can complete registration

  Background:
    Given the The Point website base URL is "https://www.thepoint.com.hk/en"
    And I open The Point page "new-registration.html"

  @page-content
  Scenario: Registration page UI components are visible
    Then the page title should contain "Registration"
    And the "registration page title" should show title "Member Registration"
    And the "registration form wrapper" should be displayed
    And the "registration step container" should be displayed
    And the page should display text containing "Personal Information"
    And the standard page chrome should be visible
