---
work_item: n/a
tracker_spec_url: n/a
epic: workflow-template-redesign
---

# Lean phase handoff

**Kind:** feature
**Epic:** `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md`
**Depends on:** code-close-implementation-plan

## TL;DR

- **What:** Slim implement-time phase packets so agents do not re-read settled Design context by default
- **Why:** Phase packets still repeat context after reduce-spec-bloat and fewer-human-stops; Close-out text grows
- **v1 includes:** implement stage and plan-template handoff changes that cite paths instead of restating Design
- **v1 excludes:** Rewriting historical plans in other repos; changing Close/Gates semantics from prior epics unless required

## Source

> `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md` › S9 (lean handoff). Chat approved Approach A (cite-and-dispatch lean). Thin plan waits for a later turn. Investigation: G6 (less reread) / phase-packet gap in `spec_docs/archive/workflow-template-review/`.

## Problem and current behaviour

**In short:** Tech is already cite-scoped at implement. Design is still a full-file re-read, and the phase brief pastes Goal / Deliverables / Done when while Close-out grows with excerpts.

- **Full Design every phase.** Implement Preconditions and the skill read-set require the whole Design each unit. Tech stays limited to **Read first**.
- **Pasted brief.** The chat phase brief (and Tracker Phase body) copies Goal, Deliverables, and Done when instead of citing the plan phase.
- **Approach gap.** S8 (code-close plan) made Approach required, but the brief has no Approach field or path cite.
- **Close-out growth.** Session checklist asks for pass/fail plus redacted excerpts even when a path or artifact already proves the result.
- **Author cite-once already exists.** S3 (lean structure) cite-once covers writing Design / Tech / plan. It does not lean implement dispatch.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/stages/implement.md` | Full Design read; brief pastes phase fields; excerpt Close-out |
| `skills/spec/templates/implementation-plan.md` | Read first still pairs with whole Design |
| `skills/spec/SKILL.md` | Implement read-set includes whole Design |
| `skills/spec/stages/linear-sync/tracker-phases.md` | Tracker Phase body mirrors brief fields |

## Goals and acceptance criteria

### G1 (cite design) — Implement prefers path citations over restating accepted Design prose

Source: workflow-template-redesign › S9 (lean handoff)

- Default implement read set is the active phase, **Read first**, and the Open-questions Blocks scan — not the whole Design every phase.
- Design is opened only where Read first, Covers, scenario Trace, or Blocks cite it.
- The phase brief cites plan paths for Goal, Deliverables, Done when, and Approach instead of pasting Design prose.

### G2 (lean packet) — Phase handoff stays usable without Superpowers-scale dumps

Source: workflow-template-redesign › S9 (lean handoff)

- Brief keeps control fields agents need without opening the plan first: slug, phase id(s), unit name, tier, Close, Gates, Ask-before, scoped paths, and stop-after-this-unit.
- Close-out prefers a path or artifact ref plus a one-line result. Redacted excerpts stay for failures or when no artifact path exists.
- Tracker Phase body stays in parity with the brief field list.

## Non-goals

- Rewriting historical plans in other repos.
- Changing Close / Gates / Pre-flight / Awaiting sign-off semantics from prior epics unless required for G1 (cite design) or G2 (lean packet).
- Reopening S8 (code-close plan) Approach closeness or Superpowers ceiling rules.
- Changing S3 (lean structure) scenario Trace / Given-When-Then shape beyond citing Design.
- A durable brief file under the spec folder.
- Superpowers-scale phase dumps or a second peer implement skill.

## Users and context

- **Primary user:** Spec skill maintainer editing implement and plan-handoff guidance
- **When:** After S8 (code-close plan); when parents dispatch a phase or agents fill Close-out
- **Who may do this:** Authors and agents working under `skills/spec`

## User journeys

n/a — Skill guidance for authors and agents. There is no product UI journey.

## Constraints

- **Preserve:** Close / Gates / Pre-flight from fewer-human-stops. Required Approach and land-in from S8 (code-close plan). Cite-once authoring from S3 (lean structure). Present? / Flow from S4 (promotion contract) and S5 (tech flow).
- **Parity:** When the brief field list changes, update Tracker Phase body guidance in the same change.
- **Security:** Never put secret values in the brief, Tracker Phase body, or Close-out — record secret names only.

## Notes

- **Investigation.** Remaining gap after reduce-spec-bloat and fewer-human-stops: repeated phase context and growing Close-out (`workflow-template-review` › G6 (less reread)).
- **Already lean.** Tech via Read first only; worker must not read the full plan — keep those rules.

## Proposed solution

**In short:** Cite Design at implement. Keep a control brief. Point Goal / Deliverables / Done when / Approach at the plan phase. Slim Close-out evidence to paths first.

In `stages/implement.md`, change Preconditions so the default read set is the active phase, **Read first**, and the Open-questions Blocks scan. Require opening Design only when those surfaces cite it. Keep Medium / High tier extras that already point at linked tech and failure modes — do not restore a mandatory whole-Design pass.

Rewrite the Phase brief build rule: keep control fields in the brief; replace pasted Goal / Deliverables / Done when with plan-path cites (phase heading or anchors); add Approach as a required path cite to the plan Approach heading (aligns with S8 (code-close plan)). Keep the brief chat-only.

Tighten Close-out guidance: prefer path or artifact ref plus a one-line result for automated and agent Gates. Keep redacted excerpts for verify failures, Blocked lines, and cases with no artifact path. Do not change Close / Gates ownership semantics.

In `templates/implementation-plan.md`, update Read first / Close-out author notes so implement handoff cites Design and plan paths instead of restating accepted Design prose. Align `SKILL.md` implement read-set and `stages/plan.md` handoff notes as needed. Keep `tracker-phases.md` brief parity — R15 (cloud ready body).

### Capabilities (v1)

- **Cite Design.** Default implement read set skips whole Design unless cited (G1 (cite design)).
- **Control brief.** Brief keeps dispatch controls; content fields become path cites including Approach (G1 (cite design), G2 (lean packet)).
- **Lean Close-out.** Path-first evidence; excerpts when needed (G2 (lean packet)).

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/stages/implement.md` | stages | Read set; brief cites; Close-out path-first |
| `skills/spec/templates/implementation-plan.md` | templates | Read first / Close-out handoff notes |
| `skills/spec/SKILL.md` | skill | Implement read-set matches cite Design |
| `skills/spec/stages/plan.md` | stages | Handoff emit notes if brief cites change |
| `skills/spec/stages/linear-sync/tracker-phases.md` | linear | Tracker Phase body parity with brief |

## Work split

1. **Implement dispatch lean.** Covers G1 (cite design), G2 (lean packet). Outcome: implement read set, phase brief, and Close-out prefer path cites; Tracker / SKILL / plan notes stay aligned. Main surface: implement stage and plan template.

## Glossary

- **Phase brief:** Chat-only (or cloud paste) dispatch packet the parent builds before an implementer runs. Not a durable file under the folder.
- **Control fields:** Brief fields agents need without opening the plan: slug, phase id(s), unit name, tier, Close, Gates, Ask-before, scoped paths, stop-after-this-unit.

## Technical notes (folded)

### Rules

**In short:** Binding MUST rules for implement handoff. Each rule names its land-in path.

- **R1 (cite design).** Default implement read set MUST be the active phase, **Read first**, and the Open-questions Blocks scan. MUST NOT require the whole Design every phase. Design MUST be opened only when Read first, Covers, scenario Trace, or Blocks cite it.
  - **Land-in:** `skills/spec/stages/implement.md` › Preconditions step 3; `skills/spec/SKILL.md` › Read only what this turn needs (implement bullet).
- **R2 (control brief).** The phase brief MUST keep control fields in the brief body. Goal, Deliverables, Done when, and Approach MUST be plan-path cites, not pasted Design prose.
  - **Land-in:** `skills/spec/stages/implement.md` › Phase brief (required-field table and build rule).
- **R3 (approach cite).** The brief MUST include an Approach path cite to the plan phase Approach heading (S8 (code-close plan) required Approach).
  - **Land-in:** same Phase brief table — add Approach as a required path-cite field; plan template Approach heading stays the target.
- **R4 (path-first close-out).** Close-out for automated and agent Gates SHOULD prefer a path or artifact ref plus a one-line result. Redacted excerpts MUST remain for failures, Blocked evidence, and when no artifact path exists.
  - **Land-in:** `skills/spec/stages/implement.md` › Gates / session Close-out evidence; `skills/spec/templates/implementation-plan.md` › Close-out author notes.
- **R5 (semantics preserve).** Close, Gates, Pre-flight, and Awaiting sign-off semantics MUST NOT change unless required to satisfy G1 (cite design) or G2 (lean packet).
  - **Land-in:** constraint on edits in the same implement and plan surfaces — no separate rewrite of status-machine sections.
- **R6 (brief parity).** When the brief field list changes, Tracker Phase body guidance MUST update in the same change.
  - **Land-in:** `skills/spec/stages/linear-sync/tracker-phases.md` › Tracker Phase body (R15 (cloud ready body)); align with Phase brief in the same change. Also touch `skills/spec/stages/plan.md` handoff notes when brief cites change.

## Decisions

### D1 (cite and dispatch) — Cite-and-dispatch lean for implement handoff

- **Date:** 2026-11-30 · **Area:** implement
- **Why:** Matches epic G6 (less reread): prefer path citations over restating Design, keep a usable control brief, slim Close-out without reopening Close/Gates.
- **Rejected:** Pointer-only brief (B); Close-out-only change (C)
