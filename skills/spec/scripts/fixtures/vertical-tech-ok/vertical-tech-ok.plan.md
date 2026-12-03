# Vertical tech ok — implementation plan

Phases for [vertical-tech-ok.spec.md](./vertical-tech-ok.spec.md).

Per-phase Status lives on [vertical-tech-ok.gate.md](./vertical-tech-ok.gate.md) (`phase_status`).

## Progress overview

Structural packet index only. Per-phase Status lives on the gate `phase_status`.

| Phase | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ---- | ----- | ---------- | --------------- |
| **1.1** | Fixture sub-phase | Low | automated | — | — |

## Phase 1.1 — Fixture sub-phase

**Tracker phase:** n/a

**Goal:** Prove compound IDs and dotted PhaseId validate clean

**Covers:** G1 (fixture goal), SL1 (fixture slice), SL1/R1 (local rule), Shared/R1 (shared helper)

**Read first:**

- [vertical-tech-ok.tech.md › Shared / Generalised](./vertical-tech-ok.tech.md#shared--generalised)
- [vertical-tech-ok.tech.md › SL1 (fixture slice)](./vertical-tech-ok.tech.md#sl1-fixture-slice)
- [vertical-tech-ok.tech.md › SL1 (fixture slice) › UI](./vertical-tech-ok.tech.md#ui)

**Tier:** Low — fixture-only markdown

**Close:** automated

**Not in this phase:** Production skill edits

**Deliverables:**

- `skills/spec/scripts/fixtures/vertical-tech-ok/` — new, because: pass fixture for scoped IDs

**Approach** (advisory):

1. Keep unified `.tech.md` (including UI subsection), compound cites, and phase `1.1` green under validate.

### Acceptance scenarios

- [ ] **A1.1.1 — Compound IDs and dotted phase**
  - Journey: —
  - Check: automated
  - Given the vertical-tech-ok folder
  - When validate runs
  - Then exit 0 with compound cites and phase `1.1` accepted

### Done when

- [ ] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/vertical-tech-ok/` exits 0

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
