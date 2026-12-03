---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
tech: skipped
---

# Phase id fail

- **Design:** [phase-id-fail.design.md](./phase-id-fail.design.md)
- **Tech:** n/a

## Source

> Expected-fail fixture for dotted PhaseId defects.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| this repo only | fixtures | phase-id-fail validate fixture | expect non-zero validate |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1.1 | Fixture sub-phase | Not started | Low | automated | 1.10 | — | n/a |

## Phase 1.1 — Fixture sub-phase

**Goal:** Prove dotted phase-id defects fail validate

**Covers:** G1 (fixture goal)

**Read first:**

- [phase-id-fail.design.md › G1 (fixture goal)](./phase-id-fail.design.md#g1-fixture-goal--exists-for-validate)

**Tier reason:** Low — fixture-only markdown

**Not in this phase:** Production skill edits

**Deliverables:**

- `skills/spec/scripts/fixtures/phase-id-fail/` — new, because: expected-fail PhaseId fixture

**Approach** (advisory):

1. Keep Depends on `1.10` with no such phase, and scenario `A1.1` under phase `1.1`.

### Acceptance scenarios

- [ ] **A1.1 — Wrong scenario prefix**
  - Journey: —
  - Check: automated
  - Given the phase-id-fail folder
  - When validate runs
  - Then exit non-zero for unknown Depends and mismatched scenario prefix

### Done when

- [ ] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/phase-id-fail/` exits non-zero

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1 | automated | validate exit non-zero |

**Ask-before:** —

### Close-out

- Verified:
- Deviations:
- Follow-ups:
- Blocked:
- Ran while awaiting: —
