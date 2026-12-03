# Phase id ok — implementation plan

Phases for [phase-id-ok.spec.md](./phase-id-ok.spec.md).

Per-phase Status lives on [phase-id-ok.gate.md](./phase-id-ok.gate.md) (`phase_status`).

## Pre-flight

| Item | Kind | Answer | Asked from |
| ---- | ---- | ------ | ---------- |
| Host check | host | Confirmed | 1.10 |

## Progress overview

Structural packet index only. Per-phase Status lives on the gate `phase_status`.

| Phase | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ---- | ----- | ---------- | --------------- |
| **1.1** | First sub-phase | Low | automated | — | — |
| **1.10** | Tenth sibling | Low | human | 1.1 | — |

## Phase 1.1 — First sub-phase

**Tracker phase:** n/a

**Goal:** Prove phase `1.1` validates clean beside `1.10`

**Covers:** G1 (fixture goal)

**Read first:**

- [phase-id-ok.spec.md › G1 (fixture goal)](./phase-id-ok.spec.md#g1-fixture-goal--exists-for-validate)

**Tier:** Low — fixture-only markdown

**Close:** automated

**Not in this phase:** Phase 1.10 human close

**Deliverables:**

- `skills/spec/scripts/fixtures/phase-id-ok/` — extend: first sub-phase packet

**Approach** (advisory):

1. Keep scenario `A1.1.1` under phase `1.1`.

### Acceptance scenarios

- [ ] **A1.1.1 — First dotted phase**
  - Journey: —
  - Check: automated
  - Given the phase-id-ok folder
  - When validate runs
  - Then phase `1.1` is accepted as distinct from `1.10`

### Done when

- [ ] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/phase-id-ok/` exits 0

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

## Phase 1.10 — Tenth sibling

**Tracker phase:** n/a

**Goal:** Prove phase `1.10` is not confused with `1.1`

**Covers:** G1 (fixture goal)

**Read first:**

- [phase-id-ok.spec.md › G1 (fixture goal)](./phase-id-ok.spec.md#g1-fixture-goal--exists-for-validate)

**Tier:** Low — fixture-only markdown

**Close:** human

**Not in this phase:** Phase 1.1 automated close

**Deliverables:**

- `skills/spec/scripts/fixtures/phase-id-ok/` — extend: tenth sibling packet

**Approach** (advisory):

1. Keep scenario `A1.10.1` and Depends on `1.1` only.

### Acceptance scenarios

- [ ] **A1.10.1 — Tenth dotted phase**
  - Journey: —
  - Check: human
  - Given phases `1.1` and `1.10` both exist
  - When validate runs
  - Then Close and Gates for `1.10` stay human without colliding with `1.1`

### Done when

- [ ] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/phase-id-ok/` exits 0

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.10.1 | human | Sign-off |

**Ask-before:** —

### Close-out

- Verified:
- Deviations:
- Follow-ups:
- Blocked:
- Ran while awaiting: —
