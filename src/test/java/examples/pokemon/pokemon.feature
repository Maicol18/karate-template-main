Feature: PokeAPI tests
  Test basic endpoints of the PokeAPI (https://pokeapi.co/)

  Background:
    * url 'https://pokeapi.co/api/v2'

  Scenario: Get details of a specific Pokémon
    Given path 'pokemon', 'pikachu'
    When method get
    Then status 200
    And match response.name == 'pikachu'
    And match response.id == 25

  Scenario: Verify Pokémon type
    Given path 'pokemon', 'charmander'
    When method get
    Then status 200
    And match response.types[0].type.name == 'fire'

  Scenario: Get a list of Pokémon
    Given path 'pokemon'
    And param limit = 10
    When method get
    Then status 200
    # Validación segura del tamaño del array
    * def resultsLength = response.results.length
    * match resultsLength == 10

  Scenario: Get Pokémon by invalid name (error 404)
    Given path 'pokemon', 'notapokemon'
    When method get
    Then status 404
