---
kind: feature
epic: implementation-rigor-epic
depends_on: tech-spec-precision, phase-execution-blueprint, verification-review-hardening
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: emitted
schema_version: 1
---

# Semantic validate and converge

- **Design:** [semantic-validate-converge.design.md](./semantic-validate-converge.design.md)
- **Tech:** [semantic-validate-converge.tech.md](./semantic-validate-converge.tech.md)

## Source

> Created from `spec_docs/implementation-rigor-epic/implementation-rigor-epic.epic.md` › S5 (validate and converge) on 2026-12-05. Chat approved design shape A (soft converge with confirm) and D1 (soft converge) on 2026-12-05.

## Stages

| Stage | State |
| ----- | ----- |
| Design | Done |
| Tech | Done |
| Implementation plan | Done |
| Implementation | Done |

---

# Implementation plan

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Semantic validate | Done | Medium | automated | — | 2 | n/a |
| 2 | Archive converge | Done | Medium | automated | — | 1 | n/a |

## Phase 1 — Semantic validate

**Goal:** Folder validate emits semantic findings for goal coverage, slice coverage, and Done-phase completion when Phases exist, plus optional `--check-paths` for `extend` landing lines, with pass and fail fixtures proving the behaviour.

**Covers:**

- G1 (semantic validate)
- G3 (fixtures unbroken)
- SL1 (semantic validate)
- SL1/R1 (phases gate)
- SL1/R2 (goal coverage)
- SL1/R3 (slice coverage)
- SL1/R4 (done completion)
- SL1/R5 (check paths)

**Read first:**

- [semantic-validate-converge.tech.md › SL1 (semantic validate)](./semantic-validate-converge.tech.md#sl1-semantic-validate)

**Tier reason:** Medium — compose new `check_*` findings into the existing validate script with a fixture matrix; nearby `emit` / `awk` helpers lower the bar from High

**Not in this phase:** Archive Converge step, as-built home, soft confirm text, Empty as-built checklist row, or `spec_docs/todos.md` supersede (SL2 (archive converge)).

**Approach** (advisory):

1. Gate semantic checks in `check_semantic_trace` behind Phases presence (`see` SL1/R1 (phases gate)); keep epic folders and design/tech-only folders quiet.
2. Call goal coverage, slice coverage, and Done-completion from that gate (`see` SL1/R2 (goal coverage), SL1/R3 (slice coverage), SL1/R4 (done completion)).
3. Parse optional `--check-paths` without changing default argv; path probes stay independent of Phases (`see` SL1/R5 (check paths)).
4. Extend existing `*-ok` fixtures and add minimal `*-fail` folders; document `--check-paths` in `README.md` when the flag ships.

### Test plan

- **New tests:** Fail fixtures for uncovered goal, uncovered or unread slice, Done-phase incomplete Close-out / unchecked boxes; opt-in `--check-paths` fail (and pass if needed) for a missing `extend` Lands in path. Existing pass fixtures stay exit `0` without the flag.
- **Negatives:** Goal only absent from Covers and Follow-ups; slice missing from Covers or Read first; Done Status with `[ ]` scenario / Done-when or empty Verified; missing extend path only when `--check-paths` is set.
- **Lands:** `skills/spec/scripts/fixtures/` (extend `design-only-ok`, `lean-skipped-ok`, `tech-emitted-ok`, `plan-or-later-ok`, `phase-id-ok`; add new `*-fail` / opt-in folders)

### Acceptance scenarios

- [x] **A1.1 — Semantic checks stay quiet without Phases**
  - Journey: —
  - Check: automated
  - Given a design-only or tech-emitted fixture folder with no `## Phases`
  - When validate runs without `--check-paths`
  - Then no goal-coverage, slice-coverage, or done-completion findings are emitted and exit is `0`

- [x] **A1.2 — Uncovered Design goals are findings**
  - Journey: —
  - Check: automated
  - Given a plan-or-later fixture whose Design defines a goal under Goals and acceptance criteria that no Covers or Follow-ups names
  - When validate runs
  - Then exit is `1` with a goal-coverage finding that includes the full goal ID

- [x] **A1.3 — Uncovered or unread slices are findings**
  - Journey: —
  - Check: automated
  - Given Phases and a tech file with `## SL…` headings where a slice is missing from Covers or a covering phase Read first omits that slice link
  - When validate runs
  - Then exit is `1` with a slice-coverage finding

- [x] **A1.4 — Done phases require checked boxes and Verified evidence**
  - Journey: —
  - Check: automated
  - Given a phase with Status `Done` and an unchecked scenario or Done-when box, or empty Close-out Verified
  - When validate runs
  - Then exit is `1` with a done-completion finding naming the phase id

- [x] **A1.5 — Path probes run only with --check-paths**
  - Journey: —
  - Check: automated
  - Given a tech Lands in `extend` line whose path token before `›` is missing on disk
  - When validate runs without `--check-paths`, then again with the flag
  - Then the default run stays clean for that miss, and the flagged run emits a path finding and exit `1`

- [x] **A1.6 — Existing pass fixtures stay green**
  - Journey: —
  - Check: automated
  - Given the existing `*-ok` fixture folders named in SL1 (semantic validate) › Data shapes
  - When validate runs on each without `--check-paths`
  - Then each exits `0`

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/semantic-validate-converge/` exits 0
- [x] Existing pass fixtures in `skills/spec/scripts/fixtures/` exit 0 without `--check-paths`
- [x] New fail fixtures exit 1 with the expected finding class
- [x] Project docs updated per Documenting changes for optional `--check-paths` (`README.md`)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1–A1.6 | automated | Fixture command exits and finding lines match Test plan |
| Tier verify | automated | This folder's validate exits 0 |
| Documenting changes | agent | Close-out names the README path touched or why unchanged |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/semantic-validate-converge/` → 0; pass fixtures `design-only-ok`, `lean-skipped-ok`, `tech-emitted-ok`, `plan-or-later-ok`, `phase-id-ok` → 0; `goal-coverage-fail` → 1 (`uncovered Design goal G1 (orphan goal)`); `slice-coverage-fail` → 1 (`uncovered tech slice SL1 (orphan slice)`); `done-completion-fail` → 1 (phase 1 Done unchecked scenario / Done-when / empty Verified); `check-paths-fail` → 0 without flag, → 1 with `--check-paths` (`Lands in path missing: missing-extend-target/does-not-exist`). Documenting changes: `README.md` › Validate a folder documents optional `--check-paths`.
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Archive converge

**Goal:** Archive runs a read-only Converge before Fixed-choice confirm, writes `## As built` (and Follow-ups on gaps) on the progressive root, soft-confirms with every gap named, and ships the Empty as-built checklist row plus todos supersede.

**Covers:**

- G2 (archive converge)
- G3 (fixtures unbroken)
- SL2 (archive converge)
- SL2/R1 (converge step)
- SL2/R2 (as-built home)
- SL2/R3 (soft confirm)
- SL2/R4 (checklist empty as-built)
- SL2/R5 (todos supersede)
- D1 (soft converge)

**Read first:**

- [semantic-validate-converge.tech.md › SL2 (archive converge)](./semantic-validate-converge.tech.md#sl2-archive-converge)

**Tier reason:** Medium — extend Archive order and soft confirm with as-built / Follow-ups write rules and one checklist row; pattern follows existing Fixed-choice confirm

**Not in this phase:** Validate semantic `check_*` functions, `--check-paths`, or new validate fixtures (SL1 (semantic validate)).

### Test plan

- n/a — stage, checklist, and todos prose only; no new executable harness under a Lands in line.

### Acceptance scenarios

- [x] **A2.1 — Converge sits before confirm**
  - Journey: —
  - Check: agent
  - Given Archive after Status and Deferred gates pass
  - When the author reaches Fixed-choice confirm
  - Then Converge has already run (read-only vs Lands in), and confirm is step 4 after Converge per SL2/R1 (converge step)

- [x] **A2.2 — Clean converge writes As built on the root**
  - Journey: —
  - Check: agent
  - Given a clean Converge pass
  - When Archive continues
  - Then `## As built` exists on `<slug>.md` with compact landing bullets, and Design is untouched

- [x] **A2.3 — Gaps become Follow-ups and named confirm lines**
  - Journey: —
  - Check: agent
  - Given Converge finds gaps under the gap bar
  - When Fixed-choice confirm is shown
  - Then each gap is listed by short title, also recorded under as-built and Follow-ups, and yes continues move while no leaves the folder active with those writes kept (`see` D1 (soft converge))

- [x] **A2.4 — Empty as-built is an audit defect**
  - Journey: —
  - Check: agent
  - Given a phase Close-out Deviations entry and missing or empty as-built gap bullets for those deviations
  - When analysis-checklist Conflicts — internal runs
  - Then the Empty as-built row flags the defect without overloading Spec drift

- [x] **A2.5 — Todos converge note is superseded**
  - Journey: —
  - Check: agent
  - Given `spec_docs/todos.md` › converge before archive note
  - When this phase ships
  - Then that note is removed or clearly marked superseded by this folder

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/semantic-validate-converge/` exits 0
- [x] Project docs / other markdown updated per Documenting changes when they describe Archive converge or as-built
- [x] `spec_docs/todos.md` converge note removed or marked superseded

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A2.1–A2.5 | agent | Close-out quotes implement Archive steps, checklist Empty as-built row, and todos status |
| Tier verify | automated | This folder's validate exits 0 |
| Documenting changes | agent | Close-out names README / other markdown paths touched or why unchanged |

**Ask-before:** —

### Close-out

- Verified: A2.1 — `skills/spec/stages/implement.md` › Archive steps 1–2 Status/Deferred, step 3 Converge (gap bar + as-built), step 4 Fixed-choice confirm before destination/move (steps 5–10). A2.2/A2.3 — step 3.4 writes `## As built` on `<slug>.md` (clean bullets or gap bullets + Follow-ups); step 4 names gaps; yes continues / no keeps writes. A2.4 — `skills/spec/analysis-checklist.md` › Conflicts — internal › **Empty as-built** (separate from Spec drift). A2.5 — `spec_docs/todos.md` › converge note marked **Superseded** by `spec_docs/semantic-validate-converge/`. Tier verify — `/bin/sh skills/spec/scripts/validate spec_docs/semantic-validate-converge/` → 0. Documenting changes: `README.md` › Archive loop bullet mentions Converge / as-built / gap confirm; `spec_docs/todos.md` superseded.
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## As built

- **Semantic validate.** Goal, slice, and Done-completion checks live in `skills/spec/scripts/validate` behind the Phases gate. Optional `--check-paths` probes extend Lands in paths. Pass and fail fixtures sit under `skills/spec/scripts/fixtures/`. README documents the flag.
- **Archive converge.** `stages/implement.md` › Archive runs Converge before Fixed-choice confirm and writes this section on the progressive root. Analysis checklist adds **Empty as-built**. The todos converge note is superseded.
