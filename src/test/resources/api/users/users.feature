Feature: Users API

  Background:
    * url baseUrl
    * header Authorization = 'Bearer ' + authToken
    * header Content-Type = 'application/json'

  @getUser @smoke
  Scenario: Get user by ID — happy path
    Given path '/users/1'
    When method GET
    Then status 200
    And match response.id == 1
    And match response.name == '#string'
    And match response.email == '#regex .+@.+'
    And match response == read('users-schema.json')

  @createUser @regression
  Scenario: Create a new user
    Given path '/users'
    And request
      """
      {
        "name": "Santhosh Kumar",
        "username": "santhosh.sdet",
        "email": "santhosh@example.com",
        "role": "engineer"
      }
      """
    When method POST
    Then status 201
    And match response.id == '#number'
    And match response.name == 'Santhosh Kumar'

  @updateUser @regression
  Scenario: Update user details
    Given path '/users/1'
    And request { "name": "Updated Name" }
    When method PATCH
    Then status 200
    And match response.name == 'Updated Name'

  @deleteUser @regression
  Scenario: Delete a user
    Given path '/users/1'
    When method DELETE
    Then status 200

  @datadriven @regression
  Scenario Outline: Get user — data driven across multiple IDs
    Given path '/users/<userId>'
    When method GET
    Then status <expectedStatus>

    Examples:
      | userId | expectedStatus |
      | 1      | 200            |
      | 5      | 200            |
      | 10     | 200            |
      | 999    | 404            |

  @contract
  Scenario: Validate users list response schema
    Given path '/users'
    When method GET
    Then status 200
    And match each response == read('users-schema.json')
    And match response[*].email == '#[] #regex .+@.+'
