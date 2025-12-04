
@feature_pad_service
Feature: PadService

  Background: 
    Given the user is logged in as a USER

  @validate_user_access_get_endpoint
  Scenario Outline: Validate USER role access to GET endpoint
    When the user navigates to the GET endpoint "<endpoint>"
    And the user clicks on the "Send" button
    And the user waits for the response from the server
    Then the user should verify the response status code
    And the user should check the response body for expected data
    And the user should measure the response time
    Then the user should log out of the application

    Examples:
      | endpoint                      |
      | /api/resource?size=1000      |

  @valid-admin-post-request
  Scenario Outline: Validate ADMIN access to POST endpoint with maximum payload
    When the user navigates to the POST endpoint "/api/resource"
    And the user enters maximum allowed data in the required fields
      | company_name          | name                   | email                 | proposal_id          | opportunity_name      | sales_engineer_name    | phone_number          | date                   | time_period            | status                |
      | <company_name>       | <name>                | <email>              | <proposal_id>       | <opportunity_name>    | <sales_engineer_name>  | <phone_number>        | <date>                | <time_period>         | <status>             |
    And the user clicks on the "Send" button to execute the POST request
    Then the server should respond with status code 201 Created
    And the response body should contain a success message
    And the user logs out of the application

    Examples:
      | company_name          | name                   | email                 | proposal_id          | opportunity_name      | sales_engineer_name    | phone_number          | date                   | time_period            | status                |
      | a * 1000              | a * 1000              | a * 1000             | a * 1000            | a * 1000              | a * 1000               | a * 1000              | a * 1000              | a * 1000              | a * 1000             |

  @feature_pad_service
  @admin_put_endpoint
  Scenario Outline: ADMIN role accesses PUT endpoint with minimum required payload
    When I navigate to the PUT endpoint /api/resource/<proposal_id>
    And I enter "<company_name>" in the company name field
    And I enter "<name>" in the name field
    And I enter "<email>" in the email field
    And I enter "<opportunity_name>" in the opportunity name field
    And I enter "<sales_engineer_name>" in the sales engineer name field
    And I enter "<phone_number>" in the phone number field
    And I enter "<date>" in the date field
    And I click on the "Send" button to execute the PUT request
    Then I should wait for the response from the server
    And I verify the response status code is 200 OK
    And I check the response body for a success message
    And I log out of the application

    Examples:
      | company_name   | name      | email               | proposal_id | opportunity_name | sales_engineer_name | phone_number | date        |
      | abcd pvt.ltd   | krishna   | krishna@gmail.com   | 231235      | ramu             | ramu                | 9876543210   | 12/5/2025   |

  @validate_404_not_found
  Scenario Outline: Validate that an ADMIN role receives a 404 Not Found response when attempting to delete a non-existent resource
    When I navigate to the DELETE endpoint "/api/resource/<non-existent-id>"
    And I click on the "Send" button to execute the DELETE request
    And I wait for the response from the server
    Then the response status code should be 404 Not Found
    And the response body should contain an error message
    And I log out of the application
    And I close the application

    Examples:
      | non-existent-id |
      | 12345           |

  @invalid_query_parameters
  Scenario Outline: Validate USER role receives 400 Bad Request response
    When the user navigates to the GET endpoint "/api/resource?invalidParam=<invalid_param>"
    And the user clicks on the "Send" button to execute the GET request
    And the user waits for the response from the server
    Then the response status code is 400 Bad Request
    And the response body contains an error message
    And the user logs out of the application
    And the user closes the application

  Examples:
    | invalid_param |
    | invalidParam  |

  @invalid_post_data
  Scenario Outline: Validate that an ADMIN role receives a 400 Bad Request response with invalid data format
    Given the user navigates to the POST endpoint
    When the user enters "<email>" in the email field
    And the user enters "<proposal_id>" in the proposal ID field
    And the user enters "<company_name>" in the company name field
    And the user enters "<contact_person_name>" in the contact person name field
    And the user enters "<date>" in the date field
    And the user enters "<phone_number>" in the phone number field
    And the user clicks on the "Send" button to execute the POST request
    Then the response status code should be 400 Bad Request
    And the response body should contain an error message
    And the user is logged out successfully

    Examples:
      | email   | proposal_id | company_name | contact_person_name | date        | phone_number |
      | abc@    | abc123      | xyz123       | abc123             | 32/13/2025  | 123abc       |

  @feature_pad_service
  @admin_update_resource
  Scenario Outline: ADMIN attempts to update a resource with an invalid ID
    When the user navigates to the PUT endpoint "<put_endpoint>"
    And the user enters valid data in the required fields
    And the user clicks on the "Send" button to execute the PUT request
    And the user waits for the response from the server
    Then the user should verify the response status code is "<status_code>"
    And the user should check the response body for "<error_message>"
    And the user logs out of the application

    Examples:
      | put_endpoint             | status_code    | error_message          |
      | /api/resource/{invalid-id} | 404            | Resource not found     |

  @invalid-resource-delete
  Scenario Outline: Validate that an ADMIN role receives a 404 Not Found response when attempting to delete a resource with an invalid ID
    When the user navigates to the DELETE endpoint "/api/resource/<invalid-id>"
    And the user clicks on the "Send" button to execute the DELETE request
    And the user waits for the response from the server
    Then the response status code should be 404 Not Found
    And the response body should contain an error message
    And the user logs out of the application
    Then the application is closed

  Examples:
    | invalid-id |
    | 12345      |

  @validate_get_endpoint
  Scenario Outline: Validate USER role access to GET endpoint
    When the user navigates to the GET endpoint "<endpoint>"
    And the user clicks on the "Send" button to execute the GET request
    And the user waits for the response from the server
    Then the user verifies the response status code
    And the user checks the response body for expected data
    And the user logs out of the application
    Then the application is closed

    Examples:
      | endpoint                              |
      | /api/resource?query=hello%20world    |

  @valid-admin-post
  Scenario Outline: Validate ADMIN Role Access to POST Endpoint with Special Characters
    When the user navigates to the POST endpoint "/api/resource"
    And the user enters "<company_name>" in the company name field
    And the user enters "<name>" in the name field
    And the user enters "<email>" in the email field
    And the user enters "<proposal_id>" in the proposal ID field
    And the user enters "<opportunity_name>" in the opportunity name field
    And the user enters "<sales_engineer_name>" in the sales engineer name field
    And the user enters "<phone_number>" in the phone number field
    And the user enters "<date>" in the date field
    And the user enters "<time_period>" in the time period field
    And the user enters "<status>" in the status field
    And the user clicks the "Send" button to execute the POST request
    Then the response is received from the server
    And the status code is 201 Created
    And the response body contains a success message
    And the user is logged out successfully

    Examples:
      | company_name          | name          | email                | proposal_id | opportunity_name | sales_engineer_name | phone_number | date       | time_period     | status    |
      | abc!@# pvt.ltd       | krishna$%^   | krishna@gmail.com    | 231235      | ramu&*()        | ramu                | 9876543210   | 12/5/2025  | 1 month ago     | contacted |

  @feature_pad_service
  @valid_put_request
  Scenario Outline: Validate ADMIN role access to PUT endpoint with special characters
    When the user navigates to the PUT endpoint "/api/resource/<proposal_id>"
    And the user enters "<company_name>" in the company name field
    And the user enters "<name>" in the name field
    And the user enters "<email>" in the email field
    And the user enters "<opportunity_name>" in the opportunity name field
    And the user enters "<sales_engineer_name>" in the sales engineer name field
    And the user enters "<phone_number>" in the phone number field
    And the user selects the date "<date>"
    And the user selects the time period "<time_period>"
    And the user selects the status "<status>"
    And the user clicks the "Send" button
    Then the user receives a response from the server
    And the response status code is 200
    And the response body contains a success message
    And the user logs out of the application

    Examples:
      | company_name      | name         | email                | proposal_id | opportunity_name | sales_engineer_name | phone_number | date        | time_period     | status      |
      | abc!@#&*()       | krishna$%^   | krishna@gmail.com    | 231235      | ramu*()          | ramu!@#             | 9876543210   | 12/5/2025   | 1 month ago    | contacted   |

  @valid_delete_request
  Scenario Outline: Validate ADMIN can access DELETE endpoint with special characters
    When the user navigates to the DELETE endpoint "/api/resource/<id-with-special-characters>"
    And the user clicks on the "Send" button to execute the DELETE request
    And the user waits for the response from the server
    Then the status code is 204 No Content
    And the response body contains a success message
    And the user logs out of the application
    Then the application is closed

    Examples:
      | id-with-special-characters |
      | resource%20ID$1           |
      | resource@ID#2              |
