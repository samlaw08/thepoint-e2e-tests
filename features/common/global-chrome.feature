# language: en
@ui @chrome @regression
Feature: Global UI chrome (all pages)
  As a QA tester
  I want to verify shared UI components on every The Point EN page
  So that navigation, branding, and footer remain consistent

  Background:
    Given the The Point website base URL is "https://www.thepoint.com.hk/en"

  @header
  Scenario Outline: Header and navigation on each main page
    When I open The Point page "<path>"
    Then the "site header" should be displayed
    And the "main navigation menu" should be displayed
    And the "language switcher" should be displayed
    And the main navigation link "Earn" should be visible
    And the main navigation link "Rewards" should be visible
    And the main navigation link "Latest Promotions" should be visible
    And the main navigation link "Contactless Parking" should be visible
    And the main navigation link "Join Us" should be visible

    Examples:
      | path                      |
      |                           |
      | earn.html                 |
      | reward.html               |
      | Gold-privileges.html      |
      | latest-promotion.html     |
      | contactless-parking.html  |
      | new-registration.html     |
      | faq.html                  |
      | privacy-policy.html       |
      | terms-and-conditions.html |

  @footer
  Scenario Outline: Footer is visible on each main page
    When I open The Point page "<path>"
    Then the "site footer" should be displayed
    And the page should display text containing "The Point App"

    Examples:
      | path                      |
      |                           |
      | earn.html                 |
      | reward.html               |
      | latest-promotion.html     |
      | faq.html                  |
      | privacy-policy.html       |

  @loading
  Scenario Outline: Page loading mask is dismissed after load
    When I open The Point page "<path>"
    Then the "page loading mask" should be hidden

    Examples:
      | path                  |
      |                       |
      | earn.html             |
      | reward.html           |
      | latest-promotion.html |
