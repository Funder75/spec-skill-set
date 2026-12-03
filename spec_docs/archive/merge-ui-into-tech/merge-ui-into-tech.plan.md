# Merge UI into vertical technical spec — implementation plan

Phases for [merge-ui-into-tech.spec.md](./merge-ui-into-tech.spec.md).

Per-phase Status lives on [merge-ui-into-tech.gate.md](./merge-ui-into-tech.gate.md) (`phase_status`). Values: `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

Template, stage, skill, README, and VOCAB rows for G1 (unified tech with ui) and G2 (retire present skip tech) already match Design. This plan closes residual G3 (plan and implement ui handoff) work only — see [merge-ui-into-tech.tech.md](./merge-ui-into-tech.tech.md).

## Progress overview

| Phase | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ---- | ----- | ---------- | --------------- |
| **1** | Quality and fixtures | Low | automated | — | — |

## Phase 1 — Quality and fixtures

**Tracker phase:** n/a

**Goal:** Align design-quality UI readiness checks and prove contiguous UI-in-slice Read first plus lean skip-tech under validate.

**Covers:** G1 (unified tech with ui), G2 (retire present skip tech), G3 (plan and implement ui handoff), Shared/R1 (no present new), Shared/R2 (no ui sibling), Shared/R3 (no design fold), Shared/R4 (unified emit bar), Shared/R5 (no tech chrome), Shared/R6 (shared ui owner), SL1 (plan quality), SL1/R1 (approach ui wiring), SL1/R2 (crosscut ui readiness), SL1/R3 (journey ui cite), SL2 (fixture prove), SL2/R1 (contiguous read fixture), SL2/R2 (lean skip fixture)

**Read first:**

- [merge-ui-into-tech.tech.md › Shared / Generalised](./merge-ui-into-tech.tech.md#shared--generalised)
- [merge-ui-into-tech.tech.md › SL1 (plan quality)](./merge-ui-into-tech.tech.md#sl1-plan-quality)
- [merge-ui-into-tech.tech.md › SL2 (fixture prove)](./merge-ui-into-tech.tech.md#sl2-fixture-prove)

**Tier:** Low — residual edits are fully specified; validate catches fixture misses

**Close:** automated

**Not in this phase:** Expanding historical UI dual-read; rewriting `present-gate-ok` or `plan-gate-ok`; archive smoke; reopening settled template or stage doctrine already matching Design

**Deliverables:**

- `skills/spec/design-quality.md` — extend: Approach UI wiring check, Cross-cutting readiness UI boundaries, Journey UI cite guidance
- `skills/spec/scripts/fixtures/vertical-tech-ok/vertical-tech-ok.plan.md` — extend: Read first links whole slices only (drop separate `#ui` anchor)
- `skills/spec/scripts/fixtures/lean-skip-tech-ok/` — new, because: prove skip-tech (Flow Tech **n/a**, no `.tech.md`, no Present?, thin plan) under validate

**Approach** (advisory):

1. **`skills/spec/design-quality.md` › Ready to implement** — Add a check that UI-bearing Approach names concrete component, property, and state wiring plus one-line full-identifier reminders. Reminder: SL1/R1 (approach ui wiring).
2. **`skills/spec/design-quality.md` › Approach (guiding vs pasteable)** — Add a Bad/Good row: re-pasting UI interaction, state, or copy tables from a cited slice fails; citing the slice and wiring intent passes. Reminder: G3 (plan and implement ui handoff).
3. **`skills/spec/design-quality.md` › Cross-cutting readiness** — Name accessibility, responsive breakpoints, and authentication or iframe / host UI constraints alongside migration, secret, auth, and stored-data. Prefer agent-owned observable visual or copy checks; human-owned for auth, host, device, and non-observable behaviour. Reminder: SL1/R2 (crosscut ui readiness).
4. **`skills/spec/design-quality.md` › Journey trace** — For UI-bearing features with `<slug>.tech.md`, require screen-touching acceptance steps to cite the owning tech **UI** subsection (or Shared UI) when binding states exist, without restating Design layout. Leave bugfix behaviour-list Trace unchanged. Reminder: SL1/R3 (journey ui cite).
5. **`skills/spec/scripts/fixtures/vertical-tech-ok/vertical-tech-ok.plan.md` › Read first** — Keep Shared + owning-slice links only; remove the separate `…#ui` Read first row so UI travels inside the slice link. Reminder: SL2/R1 (contiguous read fixture).
6. **`skills/spec/scripts/fixtures/lean-skip-tech-ok/`** — Add lean Design, gate at `progress: plan` with Flow **Tech docs** **n/a**, no `## Present?`, no `.tech.md`, thin plan with Phases + `phase_status`. Mirror `plan-gate-ok` shape minus Present? and with Tech **n/a**. Reminder: SL2/R2 (lean skip fixture); Shared/R1 (no present new); Shared/R3 (no design fold).
7. **Validate** — Run validate on `lean-skip-tech-ok`, `vertical-tech-ok`, and this folder. Confirm `present-gate-ok` still exits 0 (historical dual-read untouched). Reminder: Shared/R1 (no present new) › Agent — Preserve.

### Acceptance scenarios

- [x] **A1.1 — Approach forbids pasted UI tables**
  - Journey: Planner and serial implementer hand off a full-stack or UI phase, step 3
  - Check: agent
  - Given design-quality Approach guidance after the edit
  - When a reviewer checks the UI wiring row
  - Then re-pasting cited-slice UI tables is Bad, and concrete wiring plus one-line ID reminders is Good

- [x] **A1.2 — Cross-cutting UI maps to gates**
  - Journey: Planner and serial implementer hand off a full-stack or UI phase, step 2
  - Check: agent
  - Given design-quality Cross-cutting readiness after the edit
  - When a plan has accessibility, responsive, or host UI boundaries
  - Then those boundaries map to Pre-flight, Ask-before, or Gates with agent preferred for observable checks and human for auth or host

- [x] **A1.3 — Journey steps cite tech UI**
  - Journey: Planner and serial implementer hand off a full-stack or UI phase, step 1
  - Check: agent
  - Given design-quality Journey trace after the edit
  - When a UI-bearing feature has binding tech UI states
  - Then screen-touching acceptance steps cite the owning tech UI subsection without restating Design layout

- [x] **A1.4 — Contiguous Read first only**
  - Journey: Planner and serial implementer hand off a full-stack or UI phase, step 4
  - Check: automated
  - Given `vertical-tech-ok.plan.md` Read first
  - When validate runs on that fixture
  - Then exit 0 and Read first has no separate `#ui` anchor beside the owning slice

- [x] **A1.5 — Lean skip-tech fixture green**
  - Journey: Author skips tech for a chore or short design, step 1
  - Check: automated
  - Given `lean-skip-tech-ok` with Flow Tech **n/a**, no `.tech.md`, no Present?, and a thin plan
  - When validate runs on that fixture
  - Then exit 0

- [x] **A1.6 — Historical Present? fixtures stay green**
  - Journey: —
  - Check: automated
  - Given `present-gate-ok` unchanged
  - When validate runs on that fixture
  - Then exit 0 (historical dual-read preserved)

### Done when

- [x] Tier verify passes: `/bin/sh skills/spec/scripts/validate spec_docs/merge-ui-into-tech/`
- [x] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/vertical-tech-ok/` exits 0
- [x] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/lean-skip-tech-ok/` exits 0
- [x] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/present-gate-ok/` exits 0

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low verify on this folder | automated | Close-out command result |
| A1.1–A1.3 | agent | Close-out path + one-line note on design-quality rows |
| A1.4–A1.6 | automated | Close-out validate exit codes |

**Ask-before:** —

### Close-out

- Verified:
  - Low verify: `/bin/sh skills/spec/scripts/validate spec_docs/merge-ui-into-tech/` — pass (exit 0)
  - A1.1 (agent): `skills/spec/design-quality.md` lines 21 (`**Approach UI wiring**`) and 190 (`### Approach (guiding vs pasteable)`) — pass; marks re-pasting cited-slice UI tables as Bad and concrete component/property/state wiring plus one-line full-ID reminders as Good
  - A1.2 (agent): `skills/spec/design-quality.md` line 24 (`**Cross-cutting readiness**`) — pass; maps accessibility, responsive breakpoints, and iframe / host UI constraints to Pre-flight, Ask-before, or Gates / Close with `agent` preferred for observable checks and `human` kept for auth, host, device, non-observable, secrets, stored-data, and migrations
  - A1.3 (agent): `skills/spec/design-quality.md` line 19 (`**Journey trace**`) — pass; requires UI-bearing features with `<slug>.tech.md` to cite the owning tech UI subsection (or Shared UI) for screen-touching steps without restating Design layout, keeping bugfix Trace rules unchanged
  - A1.4 (automated): `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/vertical-tech-ok/` — pass (exit 0); `vertical-tech-ok.plan.md` Read first links Shared + `SL1 (fixture slice)` only (no `#ui` anchor)
  - A1.5 (automated): `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/lean-skip-tech-ok/` — pass (exit 0); quiet Design, Flow Tech docs **n/a**, no `.tech.md`, no Present?, thin plan with Phases + `phase_status`
  - A1.6 (automated): `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/present-gate-ok/` — pass (exit 0); historical Present? fixture untouched
- Deviations: none
- Follow-ups: none
- Blocked: —
- Ran while awaiting: —
