---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
tech: emitted
schema_version: 1
---

# Tech emitted ok

- **Design:** [plain-q-numbers-ok.design.md](./plain-q-numbers-ok.design.md)
- **Tech:** [plain-q-numbers-ok.tech.md](./plain-q-numbers-ok.tech.md)

## Source

> Fixture seed for unified `.tech.md` (optional UI subsection), compound scoped IDs, and dotted sub-phase `1.1`.

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1.1 | Fixture sub-phase | Not started | Low | automated | — | — | n/a |

## Phase 1.1 — Fixture sub-phase

**Goal:** Prove compound IDs and dotted PhaseId validate clean

**Covers:** G1 (fixture goal), SL1 (fixture slice), SL1/R1 (local rule), SL2 (second slice), SL2/R1 (another rule), Shared/R1 (shared helper)

**Read first:**

- [plain-q-numbers-ok.tech.md › Shared](./plain-q-numbers-ok.tech.md#shared)
- [plain-q-numbers-ok.tech.md › SL1 (fixture slice)](./plain-q-numbers-ok.tech.md#sl1-fixture-slice)
- [plain-q-numbers-ok.tech.md › SL2 (second slice)](./plain-q-numbers-ok.tech.md#sl2-second-slice)

**Tier reason:** Low — fixture-only markdown

**Not in this phase:** Production skill edits

**Deliverables:**

- `tests/fixtures/plain-q-numbers-ok/` — new, because: pass fixture for scoped IDs

**Approach** (advisory):

1. Keep unified `.tech.md` (including UI subsection), compound cites, and phase `1.1` green under validate.

### Acceptance scenarios

- [ ] **A1.1.1 — Compound IDs and dotted phase**
  - Journey: —
  - Check: automated
  - Given the plain-q-numbers-ok folder
  - When validate runs
  - Then exit 0 with compound cites and phase `1.1` accepted

### Done when

- [ ] `/bin/sh skills/spec/scripts/validate tests/fixtures/plain-q-numbers-ok/` exits 0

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
