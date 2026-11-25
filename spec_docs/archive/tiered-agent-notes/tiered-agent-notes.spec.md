---
work_item: n/a
tracker_spec_url: n/a
epic: workflow-template-redesign
---

# Tiered agent notes

**Kind:** feature
**Epic:** `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md`
**Depends on:** technical-promotion-contract

## TL;DR

- **What:** Standardize agent notes: short Agent-named callouts for brief notes; dedicated subsections for nested tables or fences
- **Why:** Logic tables and fences nest poorly inside callouts; one-size agent markup hurts skim
- **v1 includes:** Template and writing-style rules for callout versus subsection choice on surviving tech templates (logic, contracts, and UI)
- **v1 excludes:** Folded HTML/`details` as the default agent surface

## Source

> `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md` › S7 (agent notes). Chat approved lean folder after a brief no-folder choice; thin plan waits for a later turn. Investigation: D12 (agent note shape) in `spec_docs/archive/workflow-template-review/`.

## Problem and current behaviour

**In short:** Tech has one short Preserve callout and no rule for when agent content must leave the callout. Heavy nesting can still land inside `>` blocks.

- **One callout pattern.** Logic seeds use `> **Preserve:**` under a rule. Contracts and UI have no agent-note markup rule.
- **No tier rule.** Writing style never says when a callout is enough versus when a table or fence needs its own agent subsection.
- **Decision already settled.** Archive review chose D12 (agent note shape): short callouts for brief notes; heavy nested tables or fences in dedicated agent subsections; no HTML/`details` default.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/templates/business-logic.md` | Preserve callout under rules; tables elsewhere |
| `skills/spec/templates/contracts.md` | Types, fences, tables; no agent-note tier |
| `skills/spec/templates/ui.md` | Tech-only UI seed; no agent-note tier |
| `skills/spec/writing-style.md` | Readers, skim, cite-once, diff-only; no agent markup |

## Goals and acceptance criteria

### G1 (short callouts) — Brief agent notes use short callouts

Source: workflow-template-redesign › S7 (agent notes)

- Brief agent-only notes in Tech use a short markdown callout (`>` with a bold lead that names Agent).
- Existing short patterns such as Preserve stay in that callout family (for example `> **Agent — Preserve:** …`).

### G2 (heavy subsections) — Nested tables or fences live in agent subsections

Source: workflow-template-redesign › S7 (agent notes)

- A table or fenced block meant for agents does not nest inside a callout.
- That content lives under a dedicated agent subsection with a fixed label pattern.

### G3 (human skim) — Human Tech skim is not forced through agent nesting

Source: workflow-template-redesign › S7 (agent notes)

- A human reading Tech can finish the primary skim without opening nested agent callout content.
- Heavy agent material is clearly labeled so skim can skip it.

## Non-goals

- Folded HTML/`details` as the default agent surface (rejected under D12 (agent note shape)).
- Plan land-in closeness (S8 (code-close plan)) or lean phase handoff (S9 (lean handoff)).
- Changing Present? / Progress / Flow contracts from S4 (promotion contract) and S5 (tech flow).
- Diff-only habits already shipped in S6 (diff only).
- Rewriting historical Tech folders in other repos to the new markup.
- Making agent subsections the home for human-primary tables that already lead Tech skim (for example Rules, Types and fields).

## Users and context

- **Primary user:** Spec skill maintainer editing Tech templates and writing style
- **When:** After S4 (promotion contract); when authors emit or update Tech siblings
- **Who may do this:** Authors and agents working under `skills/spec`

## User journeys

n/a — Skill guidance for authors and agents. There is no product UI journey.

## Constraints

- **Preserve:** Lean Design (no Progress / Depth / Doc index on Design). Cite-once from S3 (lean structure). Diff-only Tech habit from S6 (diff only). Optional tech-only UI sibling from S2 (tech portfolio).
- **Security:** Do not put secret values into Tech examples or agent-note samples.

## Notes

- **Investigation.** D12 (agent note shape) in `spec_docs/archive/workflow-template-review/`.
- **UI in scope.** S2 (tech portfolio) kept `ui.md` as an optional tech-only sibling, so the tier rule applies there too when that seed is edited.

## Proposed solution

**In short:** Add a writing-style agent-note tier. Update logic, contracts, and UI seeds so short notes stay callouts and heavy nesting uses labeled agent subsections.

In `writing-style.md`, add a short Agent notes section for Tech: brief notes MUST use `>` callouts whose bold lead names Agent; tables or fences for agents MUST use a dedicated subsection; MUST NOT default to HTML/`details`; MUST NOT nest tables or fences inside callouts.

In the three tech seeds, keep Preserve (and equals) as short callouts with an Agent lead (for example `> **Agent — Preserve:**`). Add author-guidance comments that point at the writing-style tier. Where a seed already shows a table or fence that is agent-facing nesting risk, show or comment the `### Agent — {{topic}}` pattern instead of stuffing it in a callout.

Human-primary Tech sections (Rules, Types, Surfaces) stay outside the Agent label. Only agent-only nested material uses the subsection pattern.

### Capabilities (v1)

- **Callout tier.** Writing style and seeds agree on short callouts whose bold lead names Agent (G1 (short callouts)).
- **Subsection tier.** Heavy agent tables or fences use `### Agent — {{topic}}` (G2 (heavy subsections)).
- **Skim path.** Human primary skim is not forced through agent nesting (G3 (human skim)).

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/writing-style.md` | style | Agent-note callout vs subsection rules |
| `skills/spec/templates/business-logic.md` | templates | Callout vs Agent subsection guidance |
| `skills/spec/templates/contracts.md` | templates | Callout vs Agent subsection guidance |
| `skills/spec/templates/ui.md` | templates | Callout vs Agent subsection guidance |

## Work split

1. **Guidance and seeds.** Covers G1 (short callouts), G2 (heavy subsections), G3 (human skim). Outcome: writing-style plus three tech seeds state the tier. Main surface: writing-style + templates.

## Technical notes (folded)

### Rules

- **R1 (short callout).** Brief agent-only notes in Tech MUST use a markdown `>` callout whose bold lead names Agent (for example `> **Agent:** …` or `> **Agent — Preserve:** …`). A callout that does not name Agent is not an agent callout.
- **R2 (heavy out).** A table or fenced block for agents MUST NOT nest inside a callout. It MUST live under `### Agent — {{topic}}` (or an equal fixed label settled in D1 (subsection label)).
- **R3 (no details default).** Folded HTML/`details` MUST NOT be the default agent surface.
- **R4 (human sections).** Human-primary Tech sections MUST NOT be renamed into Agent subsections solely to satisfy the tier.
- **R5 (scope).** These rules apply to Tech habit and seeds in the skill. They do not rewrite historical corpus folders.

## Decisions

### D1 (subsection label) — Agent subsections use `### Agent — {{topic}}`

- **Date:** 2026-11-25 · **Area:** markup
- **Why:** One fixed label makes heavy agent blocks easy to spot and skip on human skim.
- **Rejected:** Unlabeled `###` dumps; HTML/`details` as the default; forcing every one-line note into a subsection

### D2 (callout family) — Short agent notes use `>` + bold lead that names Agent

- **Date:** 2026-11-25 · **Area:** markup
- **Why:** Skim must see that a callout is agent-facing without reading the body; Preserve and equals stay in the family as `> **Agent — {{topic}}:**` (or `> **Agent:** …`). Matches D12 (agent note shape) and mirrors D1 (subsection label).
- **Rejected:** Bare `> **Preserve:**` without Agent in the lead; always using subsections; inventing a second callout dialect
