---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
tech: emitted
---

# Tech emitted ok

- **Design:** [tech-emitted-ok.design.md](./tech-emitted-ok.design.md)
- **Tech:** [tech-emitted-ok.tech.md](./tech-emitted-ok.tech.md)

## Source

> Fixture seed for unified `.tech.md` (optional UI subsection), compound scoped IDs, and dotted sub-phase `1.1`.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| this repo only | fixtures | tech-emitted-ok validate fixture | keep compound IDs + PhaseId green |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1.1 | Fixture sub-phase | Not started | Low | automated | — | — | n/a |

## Phase 1.1 — Fixture sub-phase

**Goal:** Prove compound IDs and dotted PhaseId validate clean

**Covers:** G1 (fixture goal), SL1 (fixture slice), SL1/R1 (local rule), Shared/R1 (shared helper)

**Read first:**

- [tech-emitted-ok.tech.md › Shared / Generalised](./tech-emitted-ok.tech.md#shared--generalised)
- [tech-emitted-ok.tech.md › SL1 (fixture slice)](./tech-emitted-ok.tech.md#sl1-fixture-slice)

**Tier reason:** Low — fixture-only markdown

**Not in this phase:** Production skill edits

**Deliverables:**

- `skills/spec/scripts/fixtures/tech-emitted-ok/` — new, because: pass fixture for scoped IDs

**Approach** (advisory):

1. Keep unified `.tech.md` (including UI subsection), compound cites, and phase `1.1` green under validate.

### Acceptance scenarios

- [ ] **A1.1.1 — Compound IDs and dotted phase**
  - Journey: —
  - Check: automated
  - Given the tech-emitted-ok folder
  - When validate runs
  - Then exit 0 with compound cites and phase `1.1` accepted

### Done when

- [ ] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/tech-emitted-ok/` exits 0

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
