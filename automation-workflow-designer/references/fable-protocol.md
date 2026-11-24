# Fable-Protocol Fixed Routine Reference

This is the non-negotiable production-grade routine used by the Automation Workflow Designer.

## Core Principles

- Orchestrator = planning + review + merges. Nothing else.
- Implementation always in subagents.
- One agent = one batch (one feature-node, explicit file-set, pre-defined gates).
- Parallel only when file-disjoint. Use worktrees for isolation.
- Trivial one-liners may be inline. Anything needing a third file → delegate.
- Verification-depth > reasoning-depth. Early human verification of assumptions is the highest-leverage gate.
- Automatic closed feedback loops are mandatory in every architecture. Observe → Evaluate → Act.
- Autonomous error handling is mandatory: recoverable errors stay autonomous; only exhausted or safety-critical errors escalate to HITL. Recovery is always a progress bar — never data loss.

## Human-in-the-Loop (HITL) Checklist

1. After Prompt Expansion + Outcomes, extract max 5 critical assumptions.
2. Present each as strict multiple-choice (A/B/C/D + Other).
3. STOP and wait for human selection or correction.
4. Never proceed to Design until HITL answers are received.
5. Record every choice and correction in the Assumption Log.
6. If a human correction invalidates a large design branch, re-design only the affected subgraph.
7. Any assumption pattern that appears twice → encode into `references/common-assumptions.md`.

## Automatic Pre-Design Critique Loop

1. After HITL answers, reconstruct verified assumptions.
2. Attack the intended architecture with the named-claims template.
3. List phantom mechanisms, missing feedback points, **and missing autonomous error paths**.
4. Adjust Design intent in one pass only.
5. Record findings under “Auto-Critique” in the Assumption Log.

## Design Checklist

1. Architecture nodes and data-flow edges.
2. **Mandatory Automatic Feedback Loops** — every critical path must contain at least one closed loop:
   - Observe (concrete metric)
   - Evaluate (threshold or golden criterion)
   - Act (adjust / retry / escalate / replan)
3. **Mandatory Autonomous Error Handling**:
   - Error taxonomy (transient / permanent / business / safety-critical)
   - Per-class policy (retry + backoff + max attempts, circuit-breaker / bulkhead, compensation / saga, dead-letter / quarantine)
   - Rule: recoverable → fully autonomous; exhausted or safety-critical → escalate to HITL
   - Recovery path = progress bar, never data loss
   - `file:line` enforcement points for every safety-related error path
4. Agent role matrix (who owns what, no overlapping writes).
5. Explicit file-set per batch.
6. Safety invariants with required `file:line` enforcement points.
7. Typed closed enums for privacy-sensitive values.
8. Golden-set / eval harness defined before any code is written (must include failure-mode cases).
9. Honest UI / status badges that are promises, not lies.
10. Assumption Log (HITL choices + Auto-Critique findings) attached.

## Planning Checklist

1. Task graph with clear dependencies.
2. Fail-first golden tests written before implementation starts (including error-injection tests).
3. Feedback gates after every batch that can trigger replan or human escalation.
4. Error-handling gates: each batch declares which error classes it handles autonomously and which escalate.
5. Cross-model review plan (author model family ≠ reviewer model family).
6. Review prompt always contains: “Attack each claim… hunt phantom mechanisms the design promises but code never implements.”
7. Payment/security roles inverted for adversarial strength.
8. Meter awareness (which token / cost meter is binding).

## Build Checklist

1. Subagent brief for every batch — complete, self-contained, zero assumed context, including the exact error-handling contract.
2. Exact list of files the subagent is allowed to create or modify.
3. Pinning tests that must pass before merge (must include failure-path tests).
4. Independent verification commands the orchestrator will re-run.
5. Runtime Feedback Intake specification (format + re-invocation pattern for this skill).
6. Autonomous Error Handling Runtime Contract (classification, logging, retry, compensation, escalation rules).
7. Handover document written for a completely different model that has never seen the conversation.
8. Final Assumption Log included.

## Ten Rules (must be respected)

1. Orchestrator plants & reviewt; agents implementeren; niemand reviewt eigen code.
2. Nooit self-reported success.
3. Andere model-family reviewt elke significante diff met named-claims attack.
4. Eis file:line van elke assumed safety mechanism.
5. Golden set groeit vóór de change. Numbers, not vibes.
6. Beloon agents die verkeerde briefs corrigeren.
7. Rules leven in bestanden die agents moeten lezen.
8. Verification-depth > reasoning-depth.
9. Route via billing topology. Ken de binding meter.
10. Handover alsof de volgende orchestrator zero context heeft.

## Review Attack Template

Always include in every adversarial review prompt:

> Attack each named claim in the design. For every mechanism the design promises, demand the exact file:line where it is enforced. Hunt phantom mechanisms — things the design describes but the code never implements. Prefer finding real gaps over confirming success. Explicitly check that every critical path has a closed automatic feedback loop with metric, threshold and action, and that autonomous error handling covers all recoverable error classes without premature human escalation.
