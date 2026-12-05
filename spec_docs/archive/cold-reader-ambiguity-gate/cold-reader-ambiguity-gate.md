---
kind: feature
epic: implementation-rigor-epic
depends_on: tech-spec-precision, phase-execution-blueprint
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: emitted
schema_version: 1
---

# Cold-reader ambiguity gate

- **Design:** [cold-reader-ambiguity-gate.design.md](./cold-reader-ambiguity-gate.design.md)
- **Tech:** [cold-reader-ambiguity-gate.tech.md](./cold-reader-ambiguity-gate.tech.md)

## Source

> Created from `spec_docs/implementation-rigor-epic/implementation-rigor-epic.epic.md` › S3 (ambiguity gate) on 2026-12-05. Approach B: optional read-only cold-reader subagent with same-session fallback. Chat approved design shape and D1 (optional subagent), D2 (both promotes), and D3 (supersede todos) on 2026-12-05.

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
| 1 | Cold-reader promote gate | Done | Medium | automated | — | — | n/a |

## Phase 1 — Cold-reader promote gate

**Goal:** Tech promote and phase promote each run a cold-reader pass before Stop, with three-bucket triage, documented host modes, Ready flags, a superseded todos note, and no schema hop.

**Covers:**

- G1 (cold-reader pass)
- G2 (three-bucket triage)
- G3 (host modes)
- R1 (pass timing)
- R2 (cold inputs)
- R3 (three buckets)
- R4 (host modes)
- R5 (quality flags)
- R6 (supersede todos)
- R7 (no schema hop)

**Read first:**

- [cold-reader-ambiguity-gate.tech.md](./cold-reader-ambiguity-gate.tech.md)

**Tier reason:** Medium — first cold-reader gate across both promote Stops and the SKILL bound, with a sibling Stop pattern to mirror

**Not in this phase:** Per-phase implement review, the five-point rubric, and analysis-checklist Flag rows (S4 (verification hardening)). Application-code edits. Schema hops or validate changes.

**Approach** (advisory):

1. Add `design-quality.md` › Cold-reader pass (checklist + three-bucket table) and Ready rows — R2 (cold inputs), R3 (three buckets), R5 (quality flags).
2. Add the cold-reader subsection immediately before Stop in tech-specs and plan; cite the checklist home; do not paste a second checklist — R1 (pass timing), R2 (cold inputs), R3 (three buckets), R4 (host modes), R7 (no schema hop).
3. Narrow the SKILL.md subagent bound for this promote exception; create and audit stay blocked — R4 (host modes), R7 (no schema hop).
4. Replace the todos builder-check open decision with a superseded note pointing at this folder — R6 (supersede todos).

### Acceptance scenarios

- [x] **A1.1 — Tech promote Stop runs cold-reader first**
  - Journey: —
  - Check: agent
  - Given `stages/tech-specs.md` after the write
  - When the stage finishes the technical sibling and root update
  - Then a cold-reader step runs immediately before Stop and does not replace soft-promote or proposal waits

- [x] **A1.2 — Phase promote Stop runs cold-reader first**
  - Journey: —
  - Check: agent
  - Given `stages/plan.md` after the write
  - When the stage finishes Phases and packets
  - Then the same kind of cold-reader step runs immediately before Stop and finishes triage before phase 1 may start

- [x] **A1.3 — Checklist has one home**
  - Journey: —
  - Check: agent
  - Given `design-quality.md` › Cold-reader pass and both promote stages
  - When an author reads the gate
  - Then the checklist and three-bucket table live only in design-quality, and the stages cite that section

- [x] **A1.4 — Findings use three buckets**
  - Journey: —
  - Check: agent
  - Given a cold-reader finding during either promote
  - When triage runs
  - Then the finding is tighten-docs, ask-person, or safe-local, and every finding is applied or recorded before Stop

- [x] **A1.5 — Host modes stay optional**
  - Journey: —
  - Check: agent
  - Given Task or subagent tools may or may not exist
  - When the cold-reader pass runs
  - Then the session may use exactly one read-only cold-reader when tools exist, otherwise the parent runs the same checklist in-session, and create plus audit still must not spawn subagents for other reasons

- [x] **A1.6 — Todos superseded and schema unchanged**
  - Journey: —
  - Check: agent
  - Given `spec_docs/todos.md` › Builder check on full-Depth specs and the skill schema files
  - When this phase lands
  - Then the builder-check note points at `spec_docs/cold-reader-ambiguity-gate/`, Depth-gated full-only wording is not an independent open decision, `SCHEMA_VERSION` stays `1`, and `UPDATE_CHANGES.md` gains no hop

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/cold-reader-ambiguity-gate/` exits 0
- [x] Project docs / other markdown updated per Documenting changes (README and `spec_docs/README.md` when they describe promote Stop or cold-reader)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1–A1.6 | agent | Close-out quotes the new Stop subsections, Cold-reader pass, SKILL bound, and todos note |
| Tier verify | automated | This folder's validate exits 0 |
| Documenting changes | agent | Close-out names the README paths touched or why unchanged |

**Ask-before:** —

### Close-out

- Verified:
  - Tier verify: `/bin/sh skills/spec/scripts/validate spec_docs/cold-reader-ambiguity-gate/` exit 0
  - A1.1: `skills/spec/stages/tech-specs.md` › `## Cold-reader pass` immediately before `## Stop`; soft-promote/proposal waits remain before the write
  - A1.2: `skills/spec/stages/plan.md` › `## Cold-reader pass` immediately before `## Stop`; triage must finish before phase 1
  - A1.3: checklist + three-bucket table only in `skills/spec/design-quality.md` › Cold-reader pass; both stages cite that section (no pasted second checklist)
  - A1.4: three-bucket table + “apply or record before Stop” in design-quality and both stage subsections
  - A1.5: host modes in both stage subsections; `skills/spec/SKILL.md` › Read only what this turn needs narrows the promote exception; create/audit still must not spawn
  - A1.6: `spec_docs/todos.md` › Builder check superseded note points at this folder; `SCHEMA_VERSION` remains `1`; `UPDATE_CHANGES.md` has no hop block
  - Documenting changes: `README.md`, `spec_docs/README.md`, and `skills/spec/templates/spec-docs-readme.md` mention cold-reader before Stop
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —
