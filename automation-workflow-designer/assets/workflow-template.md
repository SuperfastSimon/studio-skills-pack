# Workflow Template (with HITL + Automatic Feedback Loops + Autonomous Error Handling)

## EXPANDED PROMPT
[constrained expansion ≤ 400 tokens]

## PROMPT OUTCOMES
[concrete results]

## CRITICAL ASSUMPTIONS (HITL)
1. ...
   A) ...
   B) ...
   C) ...
   D) Other (please specify)

[STOP — wait for human answers]

## AUTO-CRITIQUE FINDINGS
[phantom mechanisms, missing feedback points, missing autonomous error paths]

## DESIGN
### Architecture
### Automatic Feedback Loops (mandatory)
  - Loop name / metric / threshold / action
### Autonomous Error Handling (mandatory)
  - Error taxonomy
  - Per-class policy (retry / circuit-breaker / compensation / dead-letter)
  - Escalation rule (only after autonomous exhaustion or safety-critical)
  - file:line enforcement points
### Agent Roles
### File Ownership
### Safety Invariants (with file:line requirements)
### Golden-set Requirements (including failure modes)
### Assumption Log

## PLANNING
### Task Breakdown
### Gates (including feedback gates + error-handling gates)
### Parallelization Map
### Review Plan
### Resilience Strategy

## BUILD
### Subagent Briefs (including error-handling contracts)
### File Lists
### Pinning Tests (including failure-path tests)
### Acceptance Criteria
### Final Assumption Log

## FEEDBACK LOOP SPECIFICATION
[runtime intake format + skill re-invocation pattern]

## AUTONOMOUS ERROR HANDLING CONTRACT
[classification, logging, retry, compensation, escalation rules]

## HANDOVER
[zero-context summary including Assumption Log, feedback intake, and error-handling contract]
