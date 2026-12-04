Feature: Student Enrollment and Rules
  As a student, I want to enroll in courses respecting credit limits and prerequisites.

  Background:
    Given the system is running with seeded data

  Scenario Outline: Registering for courses within and outside policy limits
    # US-1.1 through US-1.6 examples including room-splitting rules
    Given student "<student_id>" has completed prerequisite status for "<course_code>"
    When student "<student_id>" attempts to enroll in "<course_code>"
    Then they are told "<expected_outcome>"

    Examples:
      | student_id | course_code | expected_outcome |
      | S13        | CIS350      | enrolled         |
      | S13        | SE413       | prerequisite     |
      | S14        | CIS350      | credit limit     |
      | S13        | MTH201      | enrolled         |