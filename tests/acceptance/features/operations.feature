Feature: Operational Acceptance
  As an administrator, I want the system to be robust and maintain state across restarts.

  Background:
    Given the system is running with seeded data

  Scenario: OAT-1 Health probe accessibility
    # OAT-1: A load balancer can check health without credentials
    When an unauthenticated client requests "/health"
    Then the response status code is 200

  Scenario: OAT-2 Persistence across system restarts
    # OAT-2: Restarting the system loses no enrollment and no waitlist place
    Given student S04 is on the SE499 waitlist
    When the system is restarted using system.restart()
    Then student S04 is still number 1 on the SE499 waitlist