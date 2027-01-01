---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
tech: skipped
---

# Verified below

- **Design:** [verified-below-ok.design.md](./verified-below-ok.design.md)
- **Tech:** n/a

## Source

> Fail fixture: Done phase with unchecked boxes and empty Verified.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| this repo only | fixtures | verified-below-ok validate fixture | Done-completion finding |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Fixture phase | Done | Low | automated | — | — | n/a |

## Phase 1 — Fixture phase

**Goal:** Prove Done phases require checked boxes and Verified evidence

**Covers:** G1 (fixture goal)

**Read first:**

- [verified-below-ok.design.md › G1 (fixture goal)](./verified-below-ok.design.md#g1-fixture-goal--exists-for-validate)

**Tier reason:** Low — fixture-only markdown

**Not in this phase:** Production skill edits

**Deliverables:**

- `tests/fixtures/verified-below-ok/` — new, because: Done-completion fail fixture

**Approach** (advisory):

1. Write the evidence in a list below Verified.

### Acceptance scenarios

- [x] **A1.1 — Incomplete Done phase**
  - Journey: —
  - Check: automated
  - Given this folder
  - When validate runs
  - Then exit 1 with a done-completion finding naming phase 1

### Done when

- [x] validate exits 1 for the Done phase

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1 | automated | validate exit 1 |

**Ask-before:** —

### Close-out

- Verified (22 December 2026):
  - validate exits 0
- Deviations:
- Follow-ups:
- Blocked:
- Ran while awaiting: —
