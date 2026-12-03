# Phase id fail — implementation plan

Phases for [phase-id-fail.spec.md](./phase-id-fail.spec.md).

Per-phase Status lives on [phase-id-fail.gate.md](./phase-id-fail.gate.md) (`phase_status`).

## Progress overview

Structural packet index only. Per-phase Status lives on the gate `phase_status`.

| Phase | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ---- | ----- | ---------- | --------------- |
| **1.1** | Fixture sub-phase | Low | automated | 1.10 | — |

## Phase 1.1 — Fixture sub-phase

**Tracker phase:** n/a

**Goal:** Prove dotted phase-id defects fail validate

**Covers:** G1 (fixture goal)

**Read first:**

- [phase-id-fail.spec.md › G1 (fixture goal)](./phase-id-fail.spec.md#g1-fixture-goal--exists-for-validate)

**Tier:** Low — fixture-only markdown

**Close:** automated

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
