---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
tech: skipped
---

# Plan or later ok

- **Design:** [plan-or-later-ok.design.md](./plan-or-later-ok.design.md)
- **Tech:** n/a

## Source

> Fixture seed for plan-stage root Phases validation with Status column.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| this repo only | fixtures | plan-or-later-ok validate fixture | keep Phases + Status green |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Fixture phase | Not started | Low | automated | — | — | n/a |

## Phase 1 — Fixture phase

**Goal:** Prove plan-stage root Phases validate clean

**Covers:** G1 (fixture goal)

**Read first:**

- [plan-or-later-ok.design.md › G1 (fixture goal)](./plan-or-later-ok.design.md#g1-fixture-goal--exists-for-validate)

**Tier reason:** Low — fixture-only markdown

**Not in this phase:** Production skill edits

**Deliverables:**

- `skills/spec/scripts/fixtures/plan-or-later-ok/` — new, because: plan-stage Phases fixture

**Approach** (advisory):

1. Keep root Phases with a Status column and no `phase_status`.

### Acceptance scenarios

- [ ] **A1.1 — Phases with Status**
  - Journey: Review root Phases, step 1
  - Check: automated
  - Given the plan-or-later-ok root
  - When validate runs
  - Then the body Phases table has a Status column and no `phase_status`

### Done when

- [ ] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/plan-or-later-ok/` exits 0

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1 | automated | validate exit 0 |

**Ask-before:** —

### Close-out

- Verified:
- Deviations:
- Follow-ups:
- Blocked:
- Ran while awaiting: —
