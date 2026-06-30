Feature: GoRest users API assessment

  Background:
    * url baseUrl
    * configure report = { showLog: false, showAllSteps: true }
    * configure headers = { Accept: 'application/json', Content-Type: 'application/json' }

  @create-user
  Scenario: Create a new employee and verify the returned id is numeric
    * if (!accessToken) karate.fail('Missing GoRest token. Set the GOREST_TOKEN environment variable before running the tests.')
    * def Faker = Java.type('net.datafaker.Faker')
    * def faker = new Faker()
    * def employeeName = faker.name().fullName()
    * def employeeEmail = faker.internet().emailAddress()
    * def employeeGender = 'male'
    * def employeeStatus = 'active'
    Given path 'users'
    And header Authorization = 'Bearer ' + accessToken
    And request
      """
      {
        name: '#(employeeName)',
        gender: '#(employeeGender)',
        email: '#(employeeEmail)',
        status: '#(employeeStatus)'
      }
      """
    When method post
    Then status 201
    And match response ==
      """
      {
        id: '#number',
        name: '#(employeeName)',
        email: '#(employeeEmail)',
        gender: '#(employeeGender)',
        status: '#(employeeStatus)'
      }
      """

  @get-first-user
  Scenario: Verify the first user's status is active or inactive
    Given path 'users'
    And param page = 1
    And param per_page = 1
    When method get
    Then status 200
    And match response == '#[1]'
    And match response[0].status == '#? _ == "active" || _ == "inactive"'
