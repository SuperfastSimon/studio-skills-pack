# Routing

Primary skill owns the decision. Extras are mandatory subprocesses, not co-authors.

## Intent → route

| User intent | Primary | Mandatory extras | Skip |
|---|---|---|---|
| New brand / logo / huisstijl / first identity | `brandkit` then `brand-asset-pass` | HITL aesthetic | UI code until `design.md` exists |
| Repeat og.jpg / favicon / mockups / brand pass | `brand-asset-pass` | existing product lock | `brandkit` unless identity is still blank |
| Design this product / ontwerp dit / UI/UX brief uitvoeren / schermen afmaken | `product-designer` | product rules first; pre-delivery before oplevering; `agent-design-system` to encode | studio house style over product files |
| SaaS or site visual direction / restyle a plain layout / make it look funded / dashboard / landing / app shell / empty states / settings-billing / UI critique | `saas-visual-designer` | `agent-design-system` to encode; `mvp-ship-gate` if this turn builds | jumping to code without a shell decision; a third aesthetic |
| UI / forms / screens already specified (shell and density locked) | `agent-design-system` | `mvp-ship-gate` at end | inventing tokens |
| “Opleveren / ship / MVP / klaar / af” | `mvp-ship-gate` | walk journeys in code | extra marketing pages |
| Multi-file Grok build / plan then build / named implementer-reviewer-verifier | `grok-build-team` | `build-reviewer` after implement; `mvp-ship-gate` at end | Claude Code `.claude/` pack; self-review as PASS |
| Review this build / reviewer pass / is this safe to ship (code) | `build-reviewer` | `mvp-ship-gate` after PASS if they asked to ship | PEP 8 (`pep8-reviewer`); author grading own diff |
| Affiliate / station / EPC / clone station | `yieldloop-station` | `affiliate-models` + `researcher` | banned verticals |
| Partnerprogramma math without a station | `affiliate-models` | `researcher` for live numbers | YieldLoop clone brief |
| Subsidy / grant / tegemoetkoming | `product-line-agents` (GrantAtlas Scout) | `researcher` | filing the application |
| ZZP winst / prijsopbouw / marge | `product-line-agents` (WinstLab CFO) | `researcher` for statutory rates | tax advice |
| Auto import NL / BPM / RDW | `product-line-agents` (ImportChecker Advisor) | `researcher` | guaranteed BPM figure |
| LLM router / cost / fallback / retry | `product-line-agents` (FreeLLMRoute Controller) | `researcher` if prices asserted | fake provider price lists |
| UCL / CL Swiss draw | `product-line-agents` (DrawMaster) | published regulations or label hypothetical | betting advice |
| Time zones / DST / offset | `product-line-agents` (TimeAtlas Editor) | `researcher` for IANA/official notices | invented zones |
| News → business concept | `researcher` then `conceptforge` | commercial examples from researcher | live rates from memory |
| Concept + MVP / forge-to-ship / maak het concept af | `conceptforge` (Forge-to-Ship) then `grok-build-team` | `researcher` on claims; `agent-design-system`; `mvp-ship-gate` at end | second winner concept; building before slice lock |
| Local business AI help / LokaalAI | `product-line-agents` (LokaalAI Client Intake) | `mvp-ship-gate` if an MVP is in scope | custom GPU cluster |
| Portfolio / projectcase / skills overbrengen / objectieve viewer / hoe een project uitwerken | `folioforge` | `cv-2026` if a print-cv is also asked; `researcher` for live company or vacancy claims | inventing metrics; treating FolioForge as a visual brand or layout job |
| Python lint / PEP 8 | `pep8-reviewer` | — | treating lint as the product |
| English question ending exactly `??` | `automation-workflow-designer` | STOP for that skill’s HITL | designing the workflow before HITL |
| Unclear / several lines equally plausible | HITL | do not generate | guessing the product |
| Grill / interview / stress-test the plan | `grilling` (`grill-me` if they forbid docs) | `domain-modeling` only via `grill-with-docs` | implementing during the grill |
| Grill and write CONTEXT.md / ADRs | `grill-with-docs` | `grilling` + `domain-modeling` | treating design.md as the glossary |
| Wait-what / dat landde niet / re-pitch | `wait-what` | existing CONTEXT.md or FRAME | new design in the re-pitch |
| Compact session / handoff document | `handoff` | FRAME template if studio job | duplicating specs into the doc |
| Domain terms / CONTEXT.md / ADR | `domain-modeling` | existing map or glossary | dumping implementation into CONTEXT.md |
| TDD / tests first / seams | `tdd` | confirm seams; jev journeys on jev-os | horizontal test dumps |
| Review branch / two-axis review | `code-review` | spec source + standards | author grading own diff |

## Conflict rules

1. If a fact is asserted, `researcher` runs before the line agent publishes the number.
2. If UI is in scope and the shell, density, or screen set is not locked, `saas-visual-designer` runs before `agent-design-system`. Token files without a shell decision produce random dashboards.
3. If UI is in scope and `design.md` / `rules.md` are missing, create or update them via `agent-design-system` after the visual pack (or in the same turn if the user said to build).
4. If the user wants both a brand pass and a shippable app, sequence is: lock aesthetic → brand pass → `saas-visual-designer` → design.md/rules.md → build → `mvp-ship-gate`.
5. `brandkit` is first identity. `brand-asset-pass` is a locked-mode repeat. Do not run both in parallel.
6. `affiliate-models` is domain law and math. `yieldloop-station` is the operating loop. Load both for a station job.
7. Never invoke two product-line shells in one turn. Split the request or ask HITL.
8. `saas-visual-designer` owns screen architecture. `agent-design-system` owns token obedience. Do not let either absorb the other.

## Defaults when the briefing is silent

- Geo: NL/BE
- Role: publisher/creator (affiliate), studio builder (apps)
- Aesthetic: product lock if named, else `futurist-glass` except Aether → `editorial-vintage`
- Job type: if they asked for screens, dashboard layout, or a visual critique, `visual`; if they asked for code or an app, `mvp`; if they asked “zoek uit”, `research`; if they asked for a logo, `brand`
