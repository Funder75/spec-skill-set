---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
tech: emitted
---

# Slice coverage fail

- **Design:** [slice-coverage-fail.design.md](./slice-coverage-fail.design.md)
- **Tech:** [slice-coverage-fail.tech.md](./slice-coverage-fail.tech.md)

## Source

> Fail fixture: tech slice missing from Covers.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| this repo only | fixtures | slice-coverage-fail validate fixture | uncovered slice finding |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Fixture phase | Not started | Low | automated | — | — | n/a |

## Phase 1 — Fixture phase

**Goal:** Prove uncovered tech slices become findings

**Covers:** G1 (fixture goal)

**Read first:**

- [slice-coverage-fail.design.md › G1 (fixture goal)](./slice-coverage-fail.design.md#g1-fixture-goal--exists-for-validate)

**Tier reason:** Low — fixture-only markdown

**Not in this phase:** Production skill edits

**Deliverables:**

- `skills/spec/scripts/fixtures/slice-coverage-fail/` — new, because: uncovered slice fail fixture

**Approach** (advisory):

1. Keep SL1 (orphan slice) out of Covers.

### Acceptance scenarios

- [ ] **A1.1 — Uncovered slice finding**
  - Journey: —
  - Check: automated
  - Given this folder
  - When validate runs
  - Then exit 1 with a slice-coverage finding

### Done when

- [ ] validate exits 1 naming the uncovered slice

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
