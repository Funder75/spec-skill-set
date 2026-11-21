---
work_item: n/a
tracker_spec_url: n/a
epic: workflow-template-redesign
---

# Diff-only Tech updates

**Kind:** feature
**Epic:** `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md`
**Depends on:** technical-promotion-contract

## TL;DR

- **What:** Make reading the diff the default “what changed” habit for Tech updates
- **Why:** Change logs fight a lean workflow and encourage re-reading restated context
- **v1 includes:** tech-specs and writing-style guidance that forbids a second changelog surface by default
- **v1 excludes:** Inventing another lean “what changed” pointer beyond the diff

## Source

> `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md` › S6 (diff only). Chat chose Depth lite for routing (not written on Design). Thin plan waits for a later turn. Investigation: D11 (diff only) in `spec_docs/archive/workflow-template-review/`.

## Problem and current behaviour

**In short:** Tech updates have no rule that prefers the diff over a changelog. Authors can still invent a second “what changed” surface.

- **No diff-only rule.** `tech-specs.md` and `writing-style.md` never say the diff is the default change awareness for Tech.
- **Changelog temptation.** Without an explicit forbid, agents add History / Changelog sections that restated context and fight lean cite-once habits.
- **Decision already settled.** Archive review chose D11 (diff only): diff only; no second pointer. This child turns that into stage and writing-style guidance.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/stages/tech-specs.md` | Promote / emit / gate; no diff-only habit |
| `skills/spec/writing-style.md` | Readers, skim, cite-once; no changelog forbid |

## Goals and acceptance criteria

### G1 (diff awareness) — Diff is the default change awareness for Tech

Source: workflow-template-redesign › S6 (diff only)

- Agents and humans treat reading the diff as the default way to see what changed in Tech.
- Stage and writing-style text state that habit explicitly.

### G2 (no changelog) — Tech siblings have no mandatory changelog section

Source: workflow-template-redesign › S6 (diff only)

- No mandatory Changelog / History / “what changed” section is added to tech sibling templates or promote guidance.
- Guidance forbids inventing a second lean “what changed” pointer beyond the diff by default.

## Non-goals

- Inventing another lean “what changed” pointer beyond the diff (rejected under D11 (diff only)).
- Mandatory changelog sections on Design, plan, or README.
- Rewriting historical folders that already keep a changelog.
- Agent-note markup (S7 (agent notes)), plan closeness (S8 (code-close plan)), lean handoff (S9 (lean handoff)).
- Changing Present? / Progress / Flow contracts from S4 (promotion contract) and S5 (tech flow).

## Users and context

- **Primary user:** Spec skill maintainer editing Tech promote and writing-style guidance
- **When:** After S4 (promotion contract); when Tech docs are created or updated
- **Who may do this:** Authors and agents working under `skills/spec`

## User journeys

n/a — Skill guidance for authors and agents. There is no product UI journey.

## Constraints

- **Preserve:** Lean Design (no Progress / Depth / Doc index on Design). Present? and Progress on the gate. Cite-once from S3 (lean structure). Epic non-goal: no second “what changed” surface beyond the diff.
- **Security:** Do not put secret values into Tech, writing-style examples, or change notes.

## Notes

- **Investigation.** D11 (diff only) and G4 (less reread) in `spec_docs/archive/workflow-template-review/`.
- **Project conventions.** README “Documenting changes” for product repos is out of scope; this child only governs Tech habit inside the skill.

## Proposed solution

**In short:** Add short MUST / MUST NOT guidance in tech-specs and writing-style. Prefer the diff. Do not add a changelog surface.

In `tech-specs.md`, state that after Tech exists, change awareness for edits to Tech siblings (and folded Technical notes treated as Tech) is reading the diff by default. MUST NOT require or invent a Changelog / History section on emit or update.

In `writing-style.md`, under Tech (or a short Change awareness note), forbid a second “what changed” surface by default. Point authors at the diff. Do not invent a lean pointer that duplicates the diff.

No template section is added to logic, contracts, or UI seeds for this habit.

### Capabilities (v1)

- **Diff-default guidance.** tech-specs names the habit (G1 (diff awareness)).
- **No changelog surface.** writing-style and tech-specs forbid a mandatory second surface (G2 (no changelog)).

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/stages/tech-specs.md` | stages | Diff-default; forbid changelog on Tech |
| `skills/spec/writing-style.md` | style | Tech change-awareness; no second surface |

## Work split

1. **Guidance pass.** Covers G1 (diff awareness), G2 (no changelog). Outcome: both files state diff-default and forbid a mandatory changelog / second pointer. Main surface: tech-specs + writing-style.

## Technical notes (folded)

### Rules

- **R1 (diff default).** When Tech siblings or folded Technical notes change, agents and humans MUST treat the diff as the default change awareness.
- **R2 (no changelog section).** Promote and tech templates MUST NOT add a mandatory Changelog, History, or “what changed” section.
- **R3 (no second pointer).** Writing style and tech-specs MUST NOT invent another lean “what changed” pointer beyond the diff by default.
- **R4 (scope).** These rules apply to Tech habit in the skill. They do not rewrite project Documenting changes conventions outside Tech.

## Decisions

### D1 (diff only) — Diff is the only default “what changed” surface

- **Date:** 2026-11-21 · **Area:** change-awareness
- **Why:** Matches investigation D11 (diff only). Change logs fight a lean workflow; the diff is enough.
- **Rejected:** Diff plus a short pointer; a mandatory changelog section on tech siblings
