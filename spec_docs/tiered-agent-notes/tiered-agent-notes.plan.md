# Tiered agent notes — implementation plan

Phases for [tiered-agent-notes.spec.md](./tiered-agent-notes.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Done | Agent-note tier guidance | Low | automated | — | — |

## Phase 1 — Agent-note tier guidance

**Tracker phase:** n/a

**Goal:** Writing style and the three tech seeds state the callout-versus-subsection agent-note tier; short callouts name Agent in the bold lead.

**Covers:** G1 (short callouts), G2 (heavy subsections), G3 (human skim), R1 (short callout), R2 (heavy out), R3 (no details default), R4 (human sections), R5 (scope), D1 (subsection label), D2 (callout family)

**Read first:**

- [tiered-agent-notes.spec.md › Technical notes › Rules](./tiered-agent-notes.spec.md#rules)
- [tiered-agent-notes.spec.md › D1 (subsection label)](./tiered-agent-notes.spec.md#d1-subsection-label--agent-subsections-use--agent--topic)
- [tiered-agent-notes.spec.md › D2 (callout family)](./tiered-agent-notes.spec.md#d2-callout-family--short-agent-notes-use--bold-lead-that-names-agent)

**Tier:** Low — settled MUST / MUST NOT prose and label choice; D1 (subsection label) and D2 (callout family) already chose the shapes

**Close:** automated

**Not in this phase:** Folded HTML/`details` as default (non-goal); plan land-in closeness (S8 (code-close plan)); lean handoff (S9 (lean handoff)); Present? / Progress / Flow contracts (S4 (promotion contract), S5 (tech flow)); rewriting historical Tech folders in other repos; moving human-primary Rules / Types / Surfaces under Agent labels

**Deliverables:**

- `skills/spec/writing-style.md` — extend: Agent notes section for Tech (Agent-named callout vs `### Agent — {{topic}}`; no HTML/`details` default; no nesting tables or fences in callouts)
- `skills/spec/templates/business-logic.md` — extend: Preserve as `> **Agent — Preserve:**`; author guidance pointing at the writing-style tier; Agent subsection pattern where nesting risk appears
- `skills/spec/templates/contracts.md` — extend: author guidance for Agent-named callout vs Agent subsection; no stuffing agent tables or fences into callouts
- `skills/spec/templates/ui.md` — extend: same tier guidance for the optional tech-only UI seed

**Approach** (advisory):

1. In `skills/spec/writing-style.md`, add a short **Agent notes** section after Tech change awareness. State R1 (short callout) through R4 (human sections). Cite D1 (subsection label) and D2 (callout family). Require the bold lead to name Agent so a callout is visibly an agent callout. Forbid HTML/`details` as the default (R3 (no details default)).
2. In `skills/spec/templates/business-logic.md`, change the Preserve seed to `> **Agent — Preserve:**` under rules. Add an HTML author-guidance comment that points at writing-style Agent notes. Where a seed shows agent-facing nesting risk, show or comment `### Agent — {{topic}}` instead of nesting a table or fence in a callout.
3. In `skills/spec/templates/contracts.md` and `skills/spec/templates/ui.md`, add the same author-guidance pointer. Do not rename human-primary sections (Rules, Types, Surfaces) into Agent subsections (R4 (human sections)).
4. Do not rewrite historical corpus folders (R5 (scope)).

**Do:**

```text
writing-style → Agent notes: > **Agent…** callout vs ### Agent — {{topic}}
logic / contracts / ui seeds → Agent — Preserve stays >; heavy nesting uses Agent subsection
```

**Do not:** Use bare `> **Preserve:**` without Agent in the lead; default to HTML/`details`; nest tables or fences inside `>` callouts; rename human-primary Tech sections to Agent; rewrite other repos' historical Tech folders.

### Acceptance scenarios

- [x] **A1.1 — Brief notes use short Agent-named callouts**
  - Journey: —
  - Check: agent
  - Given `skills/spec/writing-style.md` and the three tech seeds after this phase
  - When a maintainer looks up how brief agent-only notes appear in Tech
  - Then writing style and seeds agree that brief notes use a `>` callout whose bold lead names Agent (for example `> **Agent — Preserve:**`), so the callout is visibly an agent callout (G1 (short callouts), R1 (short callout), D2 (callout family))

- [x] **A1.2 — Heavy nesting uses Agent subsections**
  - Journey: —
  - Check: agent
  - Given the same files after this phase
  - When an agent table or fenced block would nest inside a callout
  - Then guidance requires `### Agent — {{topic}}` (or equal fixed label) and forbids nesting that content in a callout (G2 (heavy subsections), R2 (heavy out), D1 (subsection label))

- [x] **A1.3 — Human skim is not forced through agent nesting**
  - Journey: —
  - Check: agent
  - Given the writing-style Agent notes section and the three seeds after this phase
  - When a human skims primary Tech sections (Rules, Types, Surfaces)
  - Then those sections stay outside the Agent label, heavy agent material is clearly labeled to skip, and HTML/`details` is not the default (G3 (human skim), R3 (no details default), R4 (human sections))

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low verify (`validate` on this folder) | automated | Close-out command result |
| A1.1–A1.3 | agent | Close-out note + writing-style / seed paths |

**Ask-before:** —

### Close-out

- Verified:
  - Low verify: pass — `/bin/sh skills/spec/scripts/validate spec_docs/tiered-agent-notes/` (exit 0) after Close-out ID-form fix
  - A1.1: pass — writing-style Agent notes + seeds use Agent-named callouts (`skills/spec/writing-style.md` › Agent notes; `skills/spec/templates/business-logic.md` › `> **Agent — Preserve:**`; contracts/ui author-guidance comments)
  - A1.2: pass — writing-style R2 (heavy out) + logic seed comment show `### Agent — {{topic}}` for nested tables/fences; forbids nesting in callouts
  - A1.3: pass — Rules/Types/Surfaces stay unlabeled Agent; R3 (no details default) / R4 (human sections) forbid HTML/`details` default and renaming human-primary sections
- Deviations: review fail #1 — bare `R2`/`R3`/`R4` in Close-out broke validate; fixed to full forms (2026-11-25)
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —
