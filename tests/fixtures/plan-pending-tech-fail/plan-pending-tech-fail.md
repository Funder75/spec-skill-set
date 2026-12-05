---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
tech: pending
schema_version: 1
---

# Plan pending tech fail

- **Design:** [plan-pending-tech-fail.design.md](./plan-pending-tech-fail.design.md)
- **Tech:** n/a

## Source

> Fail fixture: progress plan with tech pending must emit a finding.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| this repo only | fixtures | plan-pending-tech-fail | expect tech pending finding |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Fixture phase | Not started | Low | automated | — | — | n/a |

## Phase 1 — Fixture phase

**Goal:** Prove plan with tech pending fails validate

**Covers:** G1 (fixture goal)

**Read first:**

- [plan-pending-tech-fail.design.md › G1 (fixture goal)](./plan-pending-tech-fail.design.md#g1-fixture-goal--plan-pending-tech-fails)

**Tier reason:** Low — fixture-only markdown

**Not in this phase:** Production skill edits

**Deliverables:**

- `tests/fixtures/plan-pending-tech-fail/` — new, because: plan+pending tech fail fixture

**Approach** (advisory):

1. Keep progress plan and tech pending so validate emits the pending finding.

### Acceptance scenarios

- [ ] **A1.1 — Plan pending tech fails**
  - Journey: Validate plan stage, step 1
  - Check: automated
  - Given progress plan and tech pending
  - When validate runs
  - Then exit non-zero with a tech pending finding

### Done when

- [ ] `/bin/sh skills/spec/scripts/validate tests/fixtures/plan-pending-tech-fail/` exits non-zero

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
