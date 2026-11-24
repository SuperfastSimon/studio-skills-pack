---
name: automation-workflow-designer
description: Trigger on any English-language user question that ends exactly with ??. Expand the raw question into a rich detailed prompt, surface critical assumptions as multiple-choice HITL questions, wait for human verification, then design plan and build a complete automation workflow that always includes automatic closed feedback loops and autonomous error handling following the fixed Fable-Protocol routine.
---

# Automation Workflow Designer

## Overview

When a user question in English ends with `??`, this skill activates. It expands the question, forces early human verification of assumptions via multiple-choice, then produces a production-grade automation workflow using the three-phase Fable-Protocol routine (Design → Planning → Build). Every generated workflow must contain:

- Automatic closed feedback loops (Observe → Evaluate → Act)
- **Autonomous Error Handling** (error taxonomy, retry/circuit-breaker/compensation, dead-letter, escalation only after autonomous exhaustion)

The skill itself also runs an internal automatic critique loop before final Design. Human-in-the-loop remains the primary quality lever for assumptions; autonomous error handling + feedback loops are the primary resilience levers.

## Trigger Detection

- The user message must be primarily English.
- The message must end with exactly two question marks `??` (no more, no trailing text after).
- Ignore any preceding Dutch or other-language context; only the English question ending `??` triggers.

## Phase 0 — Prompt Expansion + Assumption Extraction

1. Strip the trailing `??` from the raw English question.
2. Expand it into a constrained detailed prompt that includes only:
   - Explicit goal and measurable success criteria
   - Hard constraints (tools, latency, cost, safety, privacy)
   - Required inputs and expected outputs
   - Top edge cases and failure modes
   - Preferred architecture style
3. Label the result **EXPANDED PROMPT**.
4. Immediately reason through the expanded prompt. Capture concrete outcomes and decisions. Label **PROMPT OUTCOMES**.
5. From the expansion and outcomes, extract the 3–5 highest-impact assumptions that, if wrong, would invalidate large parts of the later design. Present them as **CRITICAL ASSUMPTIONS (HITL)** in strict multiple-choice format:

```
### CRITICAL ASSUMPTIONS (HITL) — select one option per item or reply with corrections

1. [Assumption statement]
   A) ...
   B) ...
   C) ...
   D) Other (please specify)

2. ...
```

6. **STOP HERE.** Do not proceed to Design, Planning or Build. Wait for the human response that selects options or supplies corrections. Only after receiving the human answers continue.

## Phase 0.5 — Automatic Pre-Design Critique Loop (internal, after HITL)

After human answers are received:

1. Reconstruct the verified assumptions.
2. Run a named-claims attack on the intended high-level architecture that would follow from those assumptions.
3. Explicitly list any phantom mechanisms, missing feedback points, **or missing autonomous error paths**.
4. Adjust the Design intent accordingly before writing Phase 1.
5. Record the critique findings in the Assumption Log under “Auto-Critique”.

This loop is automatic, non-interactive, and mandatory. It enforces verification-depth before any Design document is emitted.

## Phase 1 — Design (Orchestrator only, after HITL + auto-critique)

Incorporate the human-verified assumptions and auto-critique findings. Produce a Design document containing:

- High-level architecture (nodes, edges, data flow)
- **Mandatory Automatic Feedback Loops** — at least one closed loop of the form:
  Observe (metric) → Evaluate (threshold / golden criterion) → Act (adjust / retry / escalate / replan)
  Every critical path must have an explicit feedback edge. Document the loop with its metric, threshold, and action.
- **Mandatory Autonomous Error Handling** section:
  - Error taxonomy (transient / permanent / business / safety-critical)
  - Per-class policy: retry (with backoff + max attempts), circuit-breaker / bulkhead, compensation / saga, dead-letter / quarantine
  - Explicit rule: recoverable errors stay fully autonomous; only exhausted or safety-critical errors escalate to HITL
  - Recovery path treated as progress bar — never data loss
  - Required `file:line` enforcement points for each safety-related error path
- Agent roles and responsibilities (one agent = one batch)
- Explicit file-set ownership and isolation strategy
- Safety invariants with required `file:line` enforcement points
- Interface contracts (typed inputs/outputs)
- Golden-set / eval requirements that must exist before any implementation (must include failure-mode cases)
- Assumption Log (HITL choices + Auto-Critique findings)

Reference `references/fable-protocol.md` for the exact Design checklist.

## Phase 2 — Planning

Produce a Planning document containing:

- Ordered task breakdown into atomic batches
- Pre-defined gates for each batch (fail-first golden tests, including error-injection tests)
- **Feedback gates** after every batch that can trigger replan or human escalation
- **Error-handling gates**: each batch must declare which error classes it handles autonomously and which escalate
- Parallelization map (only file-disjoint work)
- Review plan (Opus author → Codex adversarial review → remediate → independent verify)
- Recovery and resilience strategy that uses the automatic feedback loops + autonomous error handling
- Billing / meter awareness notes

## Phase 3 — Build

Produce a Build plan containing:

- Concrete subagent briefs (one brief per batch, zero assumed context)
  - Each brief must include the exact error-handling contract the subagent must implement
- Exact file lists each subagent may touch
- Pinning tests and verification commands (must include failure-path tests)
- **Runtime Feedback Intake specification** — exact format and endpoint (or skill re-invocation pattern) by which production outcomes or human observations are fed back into a new iteration of this skill
- **Autonomous Error Handling Runtime Contract** — how errors are classified, logged, retried, compensated, and when escalation is allowed
- Final acceptance criteria
- Updated Assumption Log

## Output Format (after HITL confirmation + auto-critique)

Always emit in this exact order:

1. **EXPANDED PROMPT**
2. **PROMPT OUTCOMES**
3. **CRITICAL ASSUMPTIONS (HITL)** + human answers received
4. **AUTO-CRITIQUE FINDINGS**
5. **DESIGN** (must contain explicit Automatic Feedback Loops **and** Autonomous Error Handling)
6. **PLANNING**
7. **BUILD**
8. **FEEDBACK LOOP SPECIFICATION**
9. **AUTONOMOUS ERROR HANDLING CONTRACT**
10. **HANDOVER** (zero-context summary for the next orchestrator, including Assumption Log, feedback intake, and error-handling contract)

Use clear Markdown headings. Be concrete. Never self-report success; every claim must be backed by an explicit mechanism or gate.

## Efficiency Rules

- Keep the expanded prompt under 400 tokens. Prefer precision over verbosity.
- Never generate more than 5 critical assumptions. Rank by impact.
- Multiple-choice only; open questions are forbidden in the HITL step.
- If the human corrects an assumption, re-run only the affected parts of Design; do not restart from scratch.
- The auto-critique loop must not exceed one pass; it is a gate, not an unbounded search.
- Encode any assumption pattern that appears twice into `references/common-assumptions.md` (Skills-as-Memory).
- Encode any feedback-loop or error-handling pattern that appears twice into the same file.

## Hard Rules

- Orchestrator plans and reviews only. Implementation belongs to subagents.
- Never allow an agent to review its own code.
- Golden-set grows before the change (must include failure modes).
- Demand `file:line` for every safety invariant and every safety-related error path claimed.
- Human verification of critical assumptions is mandatory before Design.
- Every generated workflow must contain at least one automatic closed feedback loop with explicit metric, threshold and action.
- Every generated workflow must contain autonomous error handling: recoverable errors are handled without human intervention; only exhausted or safety-critical errors escalate.
- Recovery is always a progress bar — never data loss.
- Write every handover as if the next reader is a completely different model with zero prior context.
