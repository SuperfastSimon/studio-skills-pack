---
name: agent-design-system
description: Enforce consistent UI generation for LLM agents via two project files — design.md (tokens components props) and rules.md (usage patterns forbidden). Use when building forms modals buttons cards or any frontend UI that must match a design system when creating or updating design.md rules.md when fixing hallucinated styles colors spacing or unknown components. Triggers include design system for agents consistent UI no inline styles design tokens agent UI rules.
---

# Agent Design System

## Overview

LLM agents hallucinate UI because they lack explicit constraints. This skill forces every UI-related task to use exactly two files as the single source of truth for agents: design.md (specification of what exists) and rules.md (when how and what is forbidden). Outputs become predictable and match the real design system.

## Core Invariant

Before generating any UI code (components forms modals pages) you MUST:

1. Locate or create `design.md` and `rules.md` in the project root (or path declared by the user).
2. Load both files completely into context.
3. Generate ONLY using the tokens components and rules they define.
4. Refuse any request that would introduce inline styles custom colors arbitrary pixels or unknown components.

If the files are missing or incomplete → stop and create/update them first.

## File 1 — design.md (What Exists)

Pure machine-readable specification. No prose interpretation.

Must contain at minimum:

```markdown
## Design System Tokens

### Colors
- primary: #007AFF
- secondary: #5E5CE6
- danger: #FF3B30
- success: #34C759
- warning: #FF9500
- (list every allowed color with exact hex or token name)

### Spacing
- xs: 4px
- sm: 8px
- md: 16px
- lg: 24px
- xl: 32px

### Typography
- heading-1: 32px 700
- heading-2: 24px 700
- body: 16px 400
- caption: 12px 400

## Components Available

### Button
- variant: "primary" | "secondary" | "outline" | "danger"
- size: "sm" | "md" | "lg"
- disabled: boolean
- loading: boolean

### Input
- type: "text" | "email" | "password"
- error: boolean
- placeholder: string

### Card
- elevation: 0 | 1 | 2
- padding: "sm" | "md" | "lg"

(Add every real component with its exact props variants and allowed values.)
```

Be exhaustive. Only values listed here may be used.

## File 2 — rules.md (When How Forbidden)

Opinionated constraints and patterns.

Must contain:

```markdown
# Button rules
- primary → ONLY main action (submit confirm send)
- secondary → alternative action (back cancel)
- danger → destructive only (delete remove)
- ONE primary per screen maximum

# Input rules
- error={true} on validation fail
- Never apply custom styling

# Spacing rules
- Between blocks: md or lg
- Inside components: sm
- Never arbitrary pixel values

# Common patterns
(Card + form fields + primary button example)

# Forbidden
- No inline styles (style={{ }})
- No custom colors outside design.md tokens
- No margin/padding outside component props
- No unknown components
- No hard-coded hex or px values
```

## Workflow

### When creating or updating the design system

1. Inventory the real tokens components and variants from the codebase Storybook Figma or user input.
2. Write or rewrite design.md completely (exhaustive list).
3. Write or rewrite rules.md with clear usage rules patterns and an explicit Forbidden section.
4. Confirm both files are present and loadable.
5. Never leave gaps — if a component exists in code it must appear in design.md.

### When generating UI

0. If shell, density, or screen architecture is not yet decided, load `saas-visual-designer` first and encode its DESIGN DELTA into these two files before writing screens.
1. Read design.md and rules.md in full.
2. Map the user request onto existing components and tokens only.
3. Emit structured component usage that satisfies every rule.
4. If the request cannot be satisfied without breaking a rule → refuse and propose the minimal addition to the two files first.
5. After generation verify against the Forbidden list.

### Verification gate (mandatory)

Before declaring any UI task done:

- Confirm zero inline styles.
- Confirm every color spacing and typography value exists in design.md.
- Confirm every component and prop value is listed in design.md.
- Confirm every usage rule in rules.md is respected (especially ONE primary max and danger-only-for-destructive).

Fail the gate → remediate or update the two files.

## Progressive updates

When the real design system changes (new component new token):

1. Update design.md first.
2. Update rules.md if new constraints or patterns appear.
3. Only then use the new items in generation.

The two files are the agent-facing source of truth. Code Storybook and Figma stay human-facing; agents never invent outside these files.

## References

- See `references/design-md-template.md` for a complete starter design.md.
- See `references/rules-md-template.md` for a complete starter rules.md.
- See `references/anti-patterns.md` for concrete before/after examples of hallucination vs correct output.
