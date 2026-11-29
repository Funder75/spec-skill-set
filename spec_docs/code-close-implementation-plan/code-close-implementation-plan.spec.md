---
work_item: n/a
tracker_spec_url: n/a
epic: workflow-template-redesign
---

# Code-close implementation plan

**Kind:** feature
**Epic:** `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md`
**Depends on:** technical-promotion-contract

## TL;DR

- **What:** Make the Implementation plan mainly agent-facing: land-in paths, ordered steps, short sketches allowed
- **Why:** Plans are heavy for humans while still not close enough to code for agents
- **v1 includes:** Updates to the implementation-plan template and plan stage for closeness bounds under the Superpowers ceiling
- **v1 excludes:** Large code blocks in the plan; lean phase-handoff mechanics (S9 (lean handoff))

## Source

> `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md` › S8 (code-close plan). Chat approved lean folder (approach: guidance-only; Approach required each phase). Thin plan waits for a later turn. Investigation: D7 (plan code closeness) in `spec_docs/archive/workflow-template-review/`.

## Problem and current behaviour

**In short:** Plan guidance already allows short sketches and forbids pasteable modules, but Approach is optional and the plan reader is still developer-first.

- **Soft Approach.** The seed says include Approach only when steps are not obvious from deliverables. Ordered land-in steps are not required every phase.
- **Partial closeness.** `plan.md` and design-quality already ban drop-in modules and prefer 5–15 line sketches. The Superpowers ceiling is not named as a bound.
- **Audience.** Writing style groups the plan with Tech as a developer primary reader. Epic D4 (audience by gate) reverses Implementation to agent-first.
- **Human weight.** Progress overview, Pre-flight, Close, and Gates already exist. Extra human stops beyond Design/Tech settle or Close `human` should not grow.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/templates/implementation-plan.md` | Approach optional; deliverables name paths |
| `skills/spec/stages/plan.md` | Approach contract; short guiding code; no full paste |
| `skills/spec/design-quality.md` | Sketch vs pasteable examples (about 5–15 lines) |
| `skills/spec/writing-style.md` | Plan reader = developer with Tech |

## Goals and acceptance criteria

### G1 (required land-in) — New plans require land-in paths and ordered steps per phase

Source: workflow-template-redesign › S8 (code-close plan)

- Each phase Approach is required and lists ordered steps with real land-in paths.
- Deliverables alone do not replace Approach.

### G2 (sketch bounds) — Short sketches allowed; large code blocks rejected by guidance

Source: workflow-template-redesign › S8 (code-close plan)

- Short signatures, sketches, or do/do-not pairs are allowed when shape is ambiguous.
- Pasteable full modules and Superpowers-scale dumps are forbidden by template and plan-stage guidance (no new validate rule in v1).

### G3 (human stops) — Human plan stops stay limited to settled Design/Tech or Close human

Source: workflow-template-redesign › S8 (code-close plan)

- Plan guidance does not add new default person stops beyond Pre-flight, Ask-before, and Close `human`.
- Humans skim execution order and landing points; agents are the primary plan readers.

## Non-goals

- Large code blocks or drop-in modules in the plan.
- Lean phase-handoff mechanics (S9 (lean handoff)).
- A new validate heuristic for fence size (deferred; guidance-only per D1 (guidance only)).
- Superpowers-level implementation plans or a second peer planning skill.
- Rewriting historical plans in other repos to the new closeness shape.
- Changing Close / Gates / Pre-flight semantics from prior epics unless required for G3 (human stops).

## Users and context

- **Primary user:** Spec skill maintainer editing the plan template and plan stage
- **When:** After S4 (promotion contract); when authors write or promote an implementation plan
- **Who may do this:** Authors and agents working under `skills/spec`

## User journeys

n/a — Skill guidance for authors and agents. There is no product UI journey.

## Constraints

- **Preserve:** Present? / Progress / Flow from S4 (promotion contract) and S5 (tech flow). Cite-once from S3 (lean structure). Diff-only Tech from S6 (diff only). Agent-note tier from S7 (agent notes).
- **Ceiling:** Plan detail stays below the Superpowers ceiling (D7 (plan code closeness) in the archive review).
- **Security:** Do not put secret values into plan sketches or examples — record secret names only.

## Notes

- **Investigation.** D7 (plan code closeness) and the archive plan-closeness rule in `spec_docs/archive/workflow-template-review/`.
- **Already close.** Approach contract and design-quality sketch examples stay; this child hardens required land-in and names the ceiling.

## Proposed solution

**In short:** Require Approach with land-in paths and ordered steps on every phase. Keep sketches short. Name agent-first plan readers and the Superpowers ceiling in guidance. Do not add validate.

In `templates/implementation-plan.md`, make Approach required (not “include when”). Author comments require ordered steps with real source paths. Allow short sketches only when shape is ambiguous. Forbid large / pasteable code blocks and point at the Superpowers ceiling.

In `stages/plan.md`, tighten the Approach contract: Approach MUST appear each phase; land-in paths and ordered steps are required; guiding code stays short; MUST NOT ship pasteable full modules. State that humans are secondary readers for execution order and landing points. Do not add new default person stops beyond existing Pre-flight, Ask-before, and Close `human`.

In `writing-style.md` (and design-quality if the ceiling needs one named line), set the plan’s primary reader to agents; keep humans as skim for order and landing points. Keep or clarify the 5–15 line sketch bound so it matches G2 (sketch bounds).

### Capabilities (v1)

- **Required Approach.** Every phase has ordered land-in steps (G1 (required land-in)).
- **Sketch bounds.** Short sketches OK; large blocks out by guidance (G2 (sketch bounds)).
- **Lean human stops.** No new default person stops; Close `human` and settled Design/Tech remain the person gates (G3 (human stops)).

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/templates/implementation-plan.md` | templates | Required Approach; sketch / ceiling guidance |
| `skills/spec/stages/plan.md` | stages | Approach contract; agent-first; stop bounds |
| `skills/spec/writing-style.md` | style | Plan primary reader = agent |
| `skills/spec/design-quality.md` | quality | Name Superpowers ceiling if needed |

## Work split

1. **Plan closeness guidance.** Covers G1 (required land-in), G2 (sketch bounds), G3 (human stops). Outcome: template + plan stage (+ style / design-quality as needed) require land-in steps and bound sketches. Main surface: plan template and stage.

## Technical notes (folded)

### Rules

- **R1 (approach required).** Every phase MUST include **Approach** with ordered steps and real land-in paths. Deliverables alone MUST NOT replace Approach.
- **R2 (sketch short).** Guiding code MUST stay short (shape, signature, or do/do-not). Prefer about 5–15 lines when a fence is used. Pasteable full modules MUST NOT appear.
- **R3 (superpowers ceiling).** Plan detail MUST stay below the Superpowers ceiling. The bound is named in plan-stage or design-quality guidance so authors and agents share one phrase.
- **R4 (guidance only).** v1 rejects large blocks by template and stage guidance. A validate fence-size check is out of scope (see D1 (guidance only)).
- **R5 (human stops).** Plan guidance MUST NOT add default person stops beyond Pre-flight, Ask-before, and Close `human`. Binding acceptance stays Done when, scenarios, Close, and Gates.
- **R6 (agent reader).** The plan’s primary reader is an agent. Humans skim order and landing points only.

## Decisions

### D1 (guidance only) — Reject large plan blocks via guidance, not validate

- **Date:** 2026-11-29 · **Area:** plan
- **Why:** Existing Approach contract and design-quality examples already cover the shape; a fence-size heuristic risks false positives on mermaid and diagrams. Matches “where practical” without shipping validate in v1.
- **Rejected:** Light validate heuristic; validate-first enforcement

### D2 (approach always) — Approach is required on every phase

- **Date:** 2026-11-29 · **Area:** plan
- **Why:** D7 (plan code closeness) requires land-in paths and ordered steps. Optional Approach left agents without a reliable land-in surface.
- **Rejected:** Keep Approach optional when deliverables seem enough
