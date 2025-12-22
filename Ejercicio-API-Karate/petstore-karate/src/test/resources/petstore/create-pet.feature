Feature: Create a pet (reusable)

Background:
    * url 'https://petstore.swagger.io/v2'

Scenario: create-pet
    * def pet = __arg
    Given path 'pet'
    And request pet
    When method post
    Then status 200
    And match response.name == pet.name
    And match response.status == pet.status
