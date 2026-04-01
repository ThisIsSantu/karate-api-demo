Feature: Auth — reusable token generator

  # Called via karate.callSingle() in karate-config.js
  # Token is obtained once per test run and shared across all features

  Scenario: Obtain auth token
    Given url baseUrl + '/auth/token'
    And request { username: 'testuser', password: '#(password)' }
    When method POST
    Then status 200
    * def token = response.access_token
