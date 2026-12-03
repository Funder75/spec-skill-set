---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
tech: skipped
---

# Phase id ok

- **Design:** [phase-id-ok.design.md](./phase-id-ok.design.md)
- **Tech:** n/a

## Source

> Pass fixture for distinct dotted PhaseIds `1.1` and `1.10`.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| this repo only | fixtures | phase-id-ok validate fixture | keep 1.1 vs 1.10 green |

## Pre-flight

| Item | Kind | Answer | Asked from |
| ---- | ---- | ------ | ---------- |
| Host check | host | Confirmed | 1.10 |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1.1 | First sub-phase | Not started | Low | automated | — | — | n/a |
| 1.10 | Tenth sibling | Not started | Low | human | 1.1 | — | n/a |

## Phase 1.1 — First sub-phase

**Goal:** Prove phase `1.1` validates clean beside `1.10`

**Covers:** G1 (fixture goal)

**Read first:**

- [phase-id-ok.design.md › G1 (fixture goal)](./phase-id-ok.design.md#g1-fixture-goal--exists-for-validate)

**Tier reason:** Low — fixture-only markdown

**Not in this phase:** Phase 1.10 human close

**Deliverables:**

- `skills/spec/scripts/fixtures/phase-id-ok/` — extend: first sub-phase packet

**Approach** (advisory):

1. Keep scenario `A1.1.1` under phase `1.1`.

### Acceptance scenarios

- [ ] **A1.1.1 — First dotted phase**
  - Journey: —
  - Check: automated
  - Given the phase-id-ok folder
  - When validate runs
  - Then phase `1.1` is accepted as distinct from `1.10`

### Done when

- [ ] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/phase-id-ok/` exits 0

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1.1 | automated | validate exit 0 |

**Ask-before:** —

### Close-out

- Verified:
- Deviations:
- Follow-ups:
- Blocked:
- Ran while awaiting: —

## Phase 1.10 — Tenth sibling

**Goal:** Prove phase `1.10` is not confused with `1.1`

**Covers:** G1 (fixture goal)

**Read first:**

- [phase-id-ok.design.md › G1 (fixture goal)](./phase-id-ok.design.md#g1-fixture-goal--exists-for-validate)

**Tier reason:** Low — fixture-only markdown

**Not in this phase:** Phase 1.1 automated close

**Deliverables:**

- `skills/spec/scripts/fixtures/phase-id-ok/` — extend: tenth sibling packet

**Approach** (advisory):

1. Keep scenario `A1.10.1` and Depends on `1.1` only.

### Acceptance scenarios

- [ ] **A1.10.1 — Tenth dotted phase**
  - Journey: —
  - Check: human
  - Given phases `1.1` and `1.10` both exist
  - When validate runs
  - Then Close and Gates for `1.10` stay human without colliding with `1.1`

### Done when

- [ ] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/phase-id-ok/` exits 0

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.10.1 | human | Sign-off |

**Ask-before:** —

### Close-out

- Verified:
- Deviations:
- Follow-ups:
- Blocked:
- Ran while awaiting: —
