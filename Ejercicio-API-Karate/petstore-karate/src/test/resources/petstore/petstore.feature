Feature: PetStore data-driven tests (CSV & JSON)

Background:
    * url 'https://petstore.swagger.io/v2'
    * def pets = read('pets.json')
    * def firstId = pets[0].id

Scenario: Create pets from JSON
    * def pets = read('pets.json')
    * eval karate.forEach(pets, function(p){ karate.call('classpath:petstore/create-pet.feature', p); })
    * def firstId = pets[0].id

Scenario: Create pets from CSV
    * def petsCsv = read('pets.csv')
    * eval karate.forEach(petsCsv, function(p){ karate.call('classpath:petstore/create-pet.feature', p); })

Scenario: Get, update and verify a pet (using first JSON pet)
    * def id = firstId
    Given path 'pet', id
    When method get
    Then status 200
    * def currentName = response.name

    # update
    Given path 'pet'
    * eval var payload = { id: id, name: currentName + 'X', status: 'sold' }
    And request payload
    When method put
    Then status 200
    And match response.status == 'sold'

Scenario: Find pet by status sold
    Given path 'pet/findByStatus'
    And param status = 'sold'
    When method get
    Then status 200
    And match response[*].status contains 'sold'
