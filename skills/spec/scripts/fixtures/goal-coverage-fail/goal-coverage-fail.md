---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
tech: skipped
---

# Goal coverage fail

- **Design:** [goal-coverage-fail.design.md](./goal-coverage-fail.design.md)
- **Tech:** n/a

## Source

> Fail fixture: Design goal absent from every Covers and Follow-ups.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| this repo only | fixtures | goal-coverage-fail validate fixture | uncovered Design goal finding |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Fixture phase | Not started | Low | automated | — | — | n/a |

## Phase 1 — Fixture phase

**Goal:** Prove uncovered Design goals become findings

**Covers:**

- (none)

**Read first:**

- [goal-coverage-fail.design.md › Goals](./goal-coverage-fail.design.md#goals-and-acceptance-criteria)

**Tier reason:** Low — fixture-only markdown

**Not in this phase:** Production skill edits

**Deliverables:**

- `skills/spec/scripts/fixtures/goal-coverage-fail/` — new, because: uncovered goal fail fixture

**Approach** (advisory):

1. Leave G1 (orphan goal) out of Covers and Follow-ups.

### Acceptance scenarios

- [ ] **A1.1 — Uncovered goal finding**
  - Journey: —
  - Check: automated
  - Given this folder
  - When validate runs
  - Then exit 1 with a goal-coverage finding for G1 (orphan goal)

### Done when

- [ ] validate exits 1 naming G1 (orphan goal)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1 | automated | validate exit 1 |

**Ask-before:** —

### Close-out

- Verified:
- Deviations:
- Follow-ups:
- Blocked:
- Ran while awaiting: —
