# Common Assumptions (Skills-as-Memory)

This file grows whenever the same assumption pattern appears twice. Agents must read it before generating new CRITICAL ASSUMPTIONS.

## Patterns (seed)

- Data ownership: single source of truth vs. eventual consistency
- Failure semantics: at-least-once vs. exactly-once delivery
- Human escalation: automatic retry vs. mandatory human approval after N failures
- Cost vs. latency priority
- Privacy boundary: closed enums vs. free-text fields

## Feedback Loop Patterns (seed)

- Metric source: internal golden-set vs. production telemetry
- Threshold type: hard fail vs. soft degrade
- Action type: automatic replan vs. escalate-to-HITL
- Loop frequency: per-batch vs. end-of-workflow vs. continuous
- Feedback destination: same skill re-invocation vs. dedicated feedback agent

## Autonomous Error Handling Patterns (seed)

- Transient vs permanent classification source (status codes / exception type / business rule)
- Retry: exponential backoff + jitter + max attempts
- Circuit-breaker: open / half-open / closed thresholds
- Compensation / saga vs compensating transaction
- Dead-letter / quarantine destination and replay policy
- Escalation trigger: only after autonomous exhaustion or safety-critical class
- Recovery semantics: progress bar (never data loss)
