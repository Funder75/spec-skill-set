---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
tech: skipped
---

# Lean skipped ok

- **Design:** [lean-skipped-ok.design.md](./lean-skipped-ok.design.md)
- **Tech:** n/a

## Source

> Fixture for a stored `tech: skipped` root with no technical spec. Skip is not the create outcome.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| this repo only | fixtures | lean-skipped-ok validate fixture | keep skip-tech without tech file green |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Fixture phase | Not started | Low | automated | — | — | n/a |

## Phase 1 — Fixture phase

**Goal:** Prove a stored `tech: skipped` folder with no technical spec still validates. Skip is not the create outcome.

**Covers:** G1 (fixture goal)

**Read first:**

- [lean-skipped-ok.design.md › G1 (fixture goal)](./lean-skipped-ok.design.md#g1-fixture-goal--skip-tech-folder-validates-cleanly)

**Tier reason:** Low — fixture-only markdown

**Not in this phase:** Production skill edits

**Deliverables:**

- `skills/spec/scripts/fixtures/lean-skipped-ok/` — new, because: pass fixture for skip-tech without `.tech.md`

**Approach** (advisory):

1. Keep quiet Design, root `tech: skipped` with no `.tech.md`, and thin phases green under validate.

### Acceptance scenarios

- [ ] **A1.1 — Lean skip-tech validates clean**
  - Journey: Skip tech on a lean packet, step 1
  - Check: automated
  - Given the lean-skipped-ok folder with tech:skipped and no `.tech.md`
  - When validate runs
  - Then exit 0 with Phases Status accepted

### Done when

- [ ] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/lean-skipped-ok/` exits 0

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
