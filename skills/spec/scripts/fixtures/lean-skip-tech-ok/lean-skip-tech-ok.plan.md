# Lean skip tech ok — implementation plan

Phases for [lean-skip-tech-ok.spec.md](./lean-skip-tech-ok.spec.md).

Per-phase Status lives on [lean-skip-tech-ok.gate.md](./lean-skip-tech-ok.gate.md) (`phase_status`).

## Progress overview

Structural packet index only. Per-phase Status lives on the gate `phase_status`.

| Phase | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ---- | ----- | ---------- | --------------- |
| **1** | Fixture phase | Low | automated | — | — |

## Phase 1 — Fixture phase

**Tracker phase:** n/a

**Goal:** Prove a lean skip-tech folder validates clean with Flow Tech docs n/a and no Present? table

**Covers:** G1 (fixture goal)

**Read first:**

- [lean-skip-tech-ok.spec.md › G1 (fixture goal)](./lean-skip-tech-ok.spec.md#g1-fixture-goal--skip-tech-folder-validates-cleanly)

**Tier:** Low — fixture-only markdown

**Close:** automated

**Not in this phase:** Production skill edits

**Deliverables:**

- `skills/spec/scripts/fixtures/lean-skip-tech-ok/` — new, because: pass fixture for skip-tech without Present? or `.tech.md`

**Approach** (advisory):

1. Keep quiet Design (no Technical notes fold), gate Flow Tech docs **n/a** with no `## Present?`, no `.tech.md`, and thin plan green under validate.

### Acceptance scenarios

- [ ] **A1.1 — Lean skip-tech validates clean**
  - Journey: Skip tech on a lean packet, step 1
  - Check: automated
  - Given the lean-skip-tech-ok folder with Flow Tech docs n/a, no `.tech.md`, and no Present?
  - When validate runs
  - Then exit 0 with gate Phases and `phase_status` accepted

### Done when

- [ ] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/lean-skip-tech-ok/` exits 0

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
