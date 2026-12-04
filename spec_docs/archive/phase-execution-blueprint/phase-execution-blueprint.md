---
kind: feature
epic: implementation-rigor-epic
depends_on: tech-spec-precision
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: emitted
schema_version: 1
---

# Phase execution blueprint

- **Design:** [phase-execution-blueprint.design.md](./phase-execution-blueprint.design.md)
- **Tech:** [phase-execution-blueprint.tech.md](./phase-execution-blueprint.tech.md)

## Source

> Created from `spec_docs/implementation-rigor-epic/implementation-rigor-epic.epic.md` › S2 (execution blueprint). Chat approved design shape and D1 (separate surfaces) on 2026-12-04.

## Stages

| Stage | State |
| ----- | ----- |
| Design | Done |
| Tech | Done |
| Implementation plan | Done |
| Implementation | Done | 

---

# Implementation plan

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Packet Approach and Test plan | Done | Medium | automated | — | — | n/a |
| 2 | Quality flags and handoff | Done | Low | automated | 1 | — | n/a |

## Phase 1 — Packet Approach and Test plan

**Goal:** Phase-packet authoring guidance treats Approach as an optional execution blueprint and adds a separate Test plan for new tests, without a Deliverables heading or a schema hop.

**Covers:**

- G1 (actionable approach)
- G2 (phase test plan)
- G3 (single file contract)
- R1 (approach blueprint)
- R2 (phase test plan)
- R3 (single file contract)
- R6 (no schema hop)

**Read first:**

- [phase-execution-blueprint.tech.md](./phase-execution-blueprint.tech.md)

**Tier reason:** Medium — rewrite Approach across template comments and plan stage while keeping omit-when, advisory, and cite-once preserves

**Not in this phase:** Ready / Missing flag rows (R4 (quality flags)). Phase brief and Tracker Phase body cites (R5 (handoff pointers)). Schema catalog hops and validate changes.

**Approach** (advisory):

1. Rewrite root template Approach comments and seed a Test plan block — R1 (approach blueprint), R2 (phase test plan), R3 (single file contract), R6 (no schema hop).
2. Align plan stage packet field table, Approach contract, and Phases-from-slices guidance with the same rules — R1 (approach blueprint), R2 (phase test plan), R3 (single file contract).
3. Leave SCHEMA_VERSION and validate untouched — R6 (no schema hop).

### Acceptance scenarios

- [x] **A1.1 — Approach states build order when present**
  - Journey: —
  - Check: agent
  - Given the root template Approach comments and plan Approach contract
  - When an author needs build order, a vertical checkpoint, or a non-obvious seam
  - Then Approach is present, advisory, and may use symbol-level wiring notes without a file-list contract

- [x] **A1.2 — Approach is omitted when it would only restate slices**
  - Journey: —
  - Check: agent
  - Given covered slices or flows already order the work
  - When the packet is written
  - Then the Approach heading is omitted

- [x] **A1.3 — Executable phases gain a Test plan**
  - Journey: —
  - Check: agent
  - Given a phase that changes executable behaviour under a Lands in line
  - When the packet is authored from the new template and plan guidance
  - Then Test plan names new tests, negatives, and where they land, and Done when stays verify-only

- [x] **A1.4 — Doc-only phases mark Test plan n/a**
  - Journey: —
  - Check: agent
  - Given a prose-only or template-comment phase
  - When the packet includes Test plan
  - Then it is omitted or marked not applicable with a one-line reason

- [x] **A1.5 — Packets gain no second file list**
  - Journey: —
  - Check: agent
  - Given the updated template and Approach contract
  - When a new packet is written
  - Then there is no Deliverables heading, and Lands in remains the sole binding file list

- [x] **A1.6 — Schema integer stays 1**
  - Journey: —
  - Check: agent
  - Given this change is guidance in comments and stage prose only
  - When the phase lands
  - Then `skills/spec/SCHEMA_VERSION` stays `1` and `UPDATE_CHANGES.md` gains no hop block

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/phase-execution-blueprint/` exits 0

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1–A1.6 | agent | Close-out quotes the edited template comments and plan contract lines |
| Tier verify | automated | This folder's validate exits 0 |

**Ask-before:** —

### Close-out

- Verified:
  - A1.1 — `templates/root.md` Approach comments: "Symbol-level wiring notes are allowed. Full file lists and pasted modules are not — Lands in stays the file contract." `plan.md` Approach contract MUST: "state build order, useful vertical checkpoints, and non-obvious seams… Symbol-level wiring notes are allowed." `design-quality.md` › Approach: same allow/ban rewrite.
  - A1.2 — Root comment and plan MUST: "Omit the heading when slice flows already order the work" / "Omit **Approach** when slice flows already order the work."
  - A1.3 — Root seeds `### Test plan` with New tests / Negatives / Lands; `plan.md` field table + Test plan contract: "Include **Test plan** when the phase changes executable behaviour… Done when keeps verify commands and regressions only."
  - A1.4 — Root Test plan comment and plan Test plan contract: "Doc-only or prose-only phases: omit… or… n/a with a one-line reason."
  - A1.5 — Root: "New packets have no Deliverables heading and no other file list." Plan Approach contract MUST NOT: "Include **Deliverables**, or any other file list…"
  - A1.6 — `skills/spec/SCHEMA_VERSION` still `1`; no `UPDATE_CHANGES.md` hop; validate untouched. Tier verify: `/bin/sh skills/spec/scripts/validate spec_docs/phase-execution-blueprint/` exit 0.
- Deviations: —
- Follow-ups: Phase 2 — Ready / Missing flag rows (R4 (quality flags)); Phase brief and Tracker Phase body cites (R5 (handoff pointers)). Ready row **Approach UI wiring** still carries the old "files, symbols, or sketches" ban until then.
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Quality flags and handoff

**Goal:** Ready and Missing checks catch Approach drift and empty Test plans, and implement plus Tracker Phase handoff cite Test plan when the packet has that heading.

**Covers:**

- G1 (actionable approach)
- G2 (phase test plan)
- G3 (single file contract)
- R4 (quality flags)
- R5 (handoff pointers)

**Read first:**

- [phase-execution-blueprint.tech.md](./phase-execution-blueprint.tech.md)

**Tier reason:** Low — add specified Ready / Flag rows and handoff cites; Pass when and Flag when are already decided

**Not in this phase:** Template Approach rewrite, Test plan seed, and plan Approach contract edits (phase 1). Do not bump SCHEMA_VERSION or change validate.

### Acceptance scenarios

- [x] **A2.1 — Ready to implement matches the Approach blueprint**
  - Journey: —
  - Check: agent
  - Given `design-quality.md` › Ready to implement and Approach bad/good
  - When the R4 (quality flags) rows are added and Approach UI wiring is rewritten
  - Then Approach as file list, Empty Test plan, and Approach omit noise use the shared check names and Pass when text

- [x] **A2.2 — Missing — docs flags the same misses**
  - Journey: —
  - Check: agent
  - Given `analysis-checklist.md` › Missing — docs (and Consistency as needed)
  - When the same checks are added
  - Then each row uses the shared check name and the Flag when text from R4 (quality flags)

- [x] **A2.3 — Phase brief cites Test plan when present**
  - Journey: —
  - Check: agent
  - Given `stages/implement.md` › Phase brief
  - When a packet has a Test plan heading (including an n/a reason)
  - Then the brief includes a root-path Test plan cite and still omits Deliverables

- [x] **A2.4 — Tracker Phase body cites Test plan when present**
  - Journey: —
  - Check: agent
  - Given `stages/linear-sync/tracker-phases.md` › Tracker Phase body
  - When a packet has a Test plan heading
  - Then the body includes a root-path Test plan cite beside Approach, and Scoped paths stay Lands in

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/phase-execution-blueprint/` exits 0
- [x] Project docs / other markdown updated per Documenting changes (README and `spec_docs/README.md` when they describe Approach / Phase brief cites)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A2.1–A2.4 | agent | Close-out quotes the new Ready, Missing, brief, and Tracker rows |
| Tier verify | automated | This folder's validate exits 0 |
| Documenting changes | agent | Close-out names the README paths touched or why unchanged |

**Ask-before:** —

### Close-out

- Verified:
  - A2.1 — `design-quality.md` Ready: **Approach UI wiring** now allows symbol wiring and bans file-path lists / UI-table restatement; added Pass-when rows **Approach as file list**, **Empty Test plan**, **Approach omit noise** matching R4 (quality flags).
  - A2.2 — `analysis-checklist.md` Missing — docs: same three check names with Flag-when text from R4 (quality flags). Consistency Packets vs siblings / Doc restatement left as-is (already cover file-list beside Lands in and allow concrete wiring).
  - A2.3 — `stages/implement.md` Phase brief field table + control prose: Test plan root-path cite when heading present (including n/a); Deliverables still omitted; Test plan paths are not Scoped paths.
  - A2.4 — `stages/linear-sync/tracker-phases.md` Tracker Phase body table + illustrative Root cites: Test plan cite beside Approach; Scoped paths stay Lands in.
  - Tier verify — `/bin/sh skills/spec/scripts/validate spec_docs/phase-execution-blueprint/` exit 0.
  - Documenting changes — updated `README.md` (brief cites + Test plan), `spec_docs/README.md`, and `skills/spec/templates/spec-docs-readme.md` Binding lines.
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —
