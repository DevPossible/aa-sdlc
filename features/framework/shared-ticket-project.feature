@framework @agent @O-30 @T-14 @G-51 @G-55 @F-096
Feature: A shared ticket project
  Where the ticket project, its workflow, or its board serve others, the framework holds it to a
  minimum and reads the rest. Steps mark the tickets they create so the project's filter selects
  them, read the states a shared workflow merges from the evidence on the ticket, and change a
  shared workflow or board only through its owner.

  Background:
    Given the project config sets conventions.ticket.filter and conventions.ticket.mark
    And the ticket project's workflow and board belong to another team

  @G-55 @R-50 @AA-1 @F-096-01
  Scenario: A created ticket carries the mark
    When "/aa-rf-plan-work" creates a story for the epic
    Then the story carries every field and value the mark sets
    And the ticket filter selects the story

  @G-51 @R-51 @AA-1 @F-096-02
  Scenario: A move within one workflow state records evidence and leaves the state
    Given the project config maps Refined and Planned to the same workflow state
    And a refined story has a plan the user has just confirmed
    When "/aa-ip-plan-implementation" makes the story Planned
    Then the confirmed plan is recorded on the story
    And the story's workflow state is not changed

  @G-51 @R-51 @AA-1 @F-096-03
  Scenario: A move to a different workflow state is made
    Given the project config maps Planned to To Do and In progress to In Progress
    When "/aa-dev-implement" starts work on a planned story
    Then the story moves to In Progress

  @R-51 @AA-1 @F-096-04
  Scenario: The next step is chosen from the evidence on a merged state
    Given the project config maps New, Refined and Planned to To Do
    And the highest-priority story in To Do links its scenarios and has no confirmed plan
    When "/aa-fw-whatsnext" chooses the next ticket
    Then it reads the story as Refined
    And it recommends "/aa-ip-plan-implementation" for that story

  @R-43 @R-51 @T-14 @AA-1 @F-096-05
  Scenario: Init lists workflow changes for the owner and offers a board of the project's own
    Given the shared workflow has fewer states than the life cycle and meets the minimum
    When "/aa-fw-init" checks the ticket project
    Then it changes nothing in the shared workflow or board
    And it lists the states and moves R-43 would add, for the workflow's owner
    And it offers to create a board of the project's own on the ticket filter
