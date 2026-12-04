Feature: Course Waitlists
  As a student, I want to join waitlists when courses are full and get enrolled automatically when seats open.

  Background:
    Given the system is running with seeded data

  Scenario: E1-E7 Waitlist and automatic seating flow
    # US-4 examples E1-E7
    Given course SE499 is full with students S01, S02, and S03 enrolled
    When student S04 requests to join the SE499 waitlist
    Then S04 is number 1 on the SE499 waitlist
    When student S01 withdraws from SE499
    Then S04 receives a confirmation for SE499 of $300.00
    And SE499 has 3 of 3 seats taken