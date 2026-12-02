# Gate control plane — implementation plan

Phases for [gate-control-plane.spec.md](./gate-control-plane.spec.md).

Per-phase Status lives on [gate-control-plane.gate.md](./gate-control-plane.gate.md) (`phase_status`). Values: `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

Structural packet index only (matches Work split). Status is gate `phase_status`, not this table.

| Phase | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ---- | ----- | ---------- | --------------- |
| **1** | Gate template and Info | High | automated | — | — |
| **2** | Phases index | High | automated | 1 | — |
| **3** | Packets and docs | Medium | automated | 2 | — |

## Phase 1 — Gate template and Info

**Tracker phase:** n/a

**Goal:** Ordinary create emits a frontmatter gate with quiet Design; Linear reads Tracker Spec ids from the gate.

**Covers:** G1 (gate control plane), G2 (quiet design), G6 (progressive gate), R1 (gate at design), R2 (child gate delay), R3 (quiet design), R4 (frontmatter write home), R9 (epics gateless), R10 (gate template seed), D3 (gate at design), D7 (child gate delay), D9 (metadata on gate), D10 (frontmatter write home)

**Read first:**

- [gate-control-plane.logic.md › R1 (gate at design)](./gate-control-plane.logic.md#r1-gate-at-design)
- [gate-control-plane.logic.md › R3 (quiet design)](./gate-control-plane.logic.md#r3-quiet-design)
- [gate-control-plane.logic.md › R4 (frontmatter write home)](./gate-control-plane.logic.md#r4-frontmatter-write-home)
- [gate-control-plane.logic.md › R10 (gate template seed)](./gate-control-plane.logic.md#r10-gate-template-seed)
- [gate-control-plane.spec.md › Technical notes › Contracts](./gate-control-plane.spec.md#contracts)

**Tier:** High — new gate YAML contract and stage-detection change for ordinary create

**Close:** automated

**Not in this phase:** Body Phases table; `phase_status`; packet-only plan rewrite; implement status patches; migrating this folder’s Design/gate to the new shape (validate this folder waits for that migration)

**Deliverables:**

- `skills/spec/templates/gate.md` — new, because: single emit seed for new gates (`see R10 (gate template seed)`)
- `skills/spec/templates/spec.md` — extend: strip Kind / Epic / Depends / Source / tracker YAML from new Design emits
- `skills/spec/stages/create-spec.md` — extend: ordinary create writes gate from template; create-spec-for still delays gate
- `skills/spec/stages/tech-specs.md` — extend: refresh Present? / Flow / Progress frontmatter only; no Phases
- `skills/spec/stages/linear-sync.md` — extend: Store reads Tracker Spec FKs from gate frontmatter for feature/bugfix
- `skills/spec/stages/linear-sync/link-document.md` — extend: frontmatter path on gate
- `skills/spec/stages/linear-sync/status.md` — extend: Progress key on gate frontmatter
- `skills/spec/SKILL.md` — extend: role map; gate-at-design; stage detection for ordinary new folders; Kind home
- `skills/spec/scripts/validate` — extend: quiet Design checks; accept missing Phases at `design` / `tech`
- `skills/spec/scripts/fixtures/design-gate-ok/` — new, because: fixture proves design-stage gate with no Phases
- `skills/spec/templates/spec-docs-readme.md` — extend: gate role at Design write; frontmatter write home
- `spec_docs/README.md` — extend: same role table facts for this tree
- `README.md` — extend: gate-at-design and quiet Design wording where the project overview still says otherwise

**Approach** (advisory):

1. Add `skills/spec/templates/gate.md` with the Contracts frontmatter keys, body Info (Source), Flow, and Present? placeholders. Omit Phases and `phase_status` from the design-stage seed.
2. Rewrite ordinary create in `skills/spec/stages/create-spec.md` to emit that gate with Design (`see R1 (gate at design)`). Keep create-spec-for Design-only (`see R2 (child gate delay)`). Keep epics gateless (`see R9 (epics gateless)`).
3. Strip routing chrome from `skills/spec/templates/spec.md` so new Design opens on title and TL;DR (`see R3 (quiet design)`).
4. Point Linear Store / link-document / status at gate frontmatter for feature and bugfix; leave epic FKs on the epic file.
5. Update `skills/spec/SKILL.md` stage detection so ordinary new folders are not inferred from a missing gate. Keep historical Progress-on-Design dual-read.
6. Teach validate quiet Design and “no Phases yet” for Progress `design` / `tech`. Add `design-gate-ok` fixture. Align README surfaces that still describe gate-at-tech or Kind-on-Design as the new default.

### Acceptance scenarios

- [x] **A1.1 — Ordinary create writes gate with Design**
  - Journey: Create with an immediate gate, step 3
  - Check: automated
  - Given an ordinary feature or bugfix create is approved
  - When create writes the folder
  - Then lean Design and a gate from `templates/gate.md` exist in the same turn, with Progress keys and no Phases

- [x] **A1.2 — Design has no routing chrome**
  - Journey: Create with an immediate gate, step 2
  - Check: automated
  - Given a new Design emit from the revised template
  - When the file is inspected
  - Then it has no Kind / Epic / Depends header cluster, no tracker FK YAML, and no top-of-doc Source section

- [x] **A1.3 — create-spec-for child still delays the gate**
  - Journey: Create with an immediate gate, step 3
  - Check: automated
  - Given `/spec create spec for` on an epic suggested spec
  - When that turn finishes
  - Then only lean child Design exists — no gate, plan, or tech sibling

- [x] **A1.4 — Stakeholder Design stays readable alone**
  - Journey: Stakeholder accepts Design without the gate, step 1
  - Check: agent
  - Given a new Design file after this phase
  - When a reviewer opens Design only
  - Then TL;DR, problem, goals, and journeys are reachable without Kind, Source, or tracker urls above the fold

- [x] **A1.5 — Tech promote does not invent Phases**
  - Journey: Promote, plan, and run a phase, step 1
  - Check: automated
  - Given a folder at Progress `design` with a gate and no plan
  - When tech promote settles Present?
  - Then Present? / Flow / Progress update and Phases / `phase_status` stay absent

### Done when

- [x] `design-gate-ok` fixture validates clean under the revised script (`/bin/sh skills/spec/scripts/validate` on that fixture path)
- [x] Project docs / other markdown updated per Documenting changes for gate-at-design and quiet Design
- [x] This folder’s Design/gate stay on today’s shape; validating `spec_docs/gate-control-plane/` waits for a later migration step

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| High verify (`validate` `design-gate-ok` fixture) | automated | Close-out command result |
| A1.1–A1.3, A1.5 | automated | Fixture or script assertion refs |
| A1.4 | agent | Close-out note + Design path |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/design-gate-ok/` → exit 0 (also present-gate-ok + historical-depth-ok exit 0). A1.1: `templates/gate.md` + fixture gate `progress: design` with no `## Phases` / `phase_status`; create-spec ordinary path writes gate with Design. A1.2: `templates/spec.md` and `skills/spec/scripts/fixtures/design-gate-ok/design-gate-ok.spec.md` lack Kind/Epic/Depends/Source/tracker YAML. A1.3: `stages/create-spec.md` R2 (child gate delay) still forbids child gate/plan/tech that turn. A1.5: `stages/tech-specs.md` MUST NOT invent Phases; validate accepts design-stage missing Phases. A1.4 (agent): opened `skills/spec/scripts/fixtures/design-gate-ok/design-gate-ok.spec.md` — TL;DR, Problem, goals, and journeys are reachable above the fold with no Kind, Source, or tracker urls.
- Deviations: —
- Follow-ups: Phase 2 — body Phases + `phase_status`; migrate this folder’s Design/gate before folder-level validate; lean-packet plan write may still need Phases emit in Phase 2.
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Phases index

**Tracker phase:** n/a

**Goal:** Plan first-writes body Phases plus `phase_status`; implement patches status only on the gate; older folders dual-read.

**Covers:** G1 (gate control plane), G4 (single status home), G5 (compat dual-read), G6 (progressive gate), R5 (progressive phases), R6 (status gate only), R8 (dual-read history), D2 (status gate only), D5 (no corpus rewrite), D6 (phase columns), D8 (progressive gate), D10 (frontmatter write home)

**Read first:**

- [gate-control-plane.logic.md › R5 (progressive phases)](./gate-control-plane.logic.md#r5-progressive-phases)
- [gate-control-plane.logic.md › R6 (status gate only)](./gate-control-plane.logic.md#r6-status-gate-only)
- [gate-control-plane.logic.md › R8 (dual-read history)](./gate-control-plane.logic.md#r8-dual-read-history)
- [gate-control-plane.spec.md › Technical notes › Contracts › Body Phases columns](./gate-control-plane.spec.md#body-phases-columns-when-present)
- [gate-control-plane.spec.md › D6 (phase columns)](./gate-control-plane.spec.md#d6-phase-columns)

**Tier:** High — phase-status lifecycle and dual-read across plan / implement / Linear

**Close:** automated

**Not in this phase:** Quiet Design / gate-at-design emit (phase 1); packet-only template prose beyond removing status authority

**Deliverables:**

- `skills/spec/stages/plan.md` — extend: first-write body Phases (no Status) + `phase_status`; stop treating plan overview as status authority for new work
- `skills/spec/stages/implement.md` — extend: read body Phases + `phase_status`; patch frontmatter only for phase Status
- `skills/spec/stages/linear-sync/tracker-phases.md` — extend: Depends on / Tracker phase ids from body Phases table
- `skills/spec/SKILL.md` — extend: single status home; progressive Phases; dual-read for plan-overview-only folders
- `skills/spec/scripts/validate` — extend: require Phases + `phase_status` when Progress is `plan` / `implementing` and a plan exists; keep dual-read for older shapes
- `skills/spec/scripts/fixtures/plan-gate-ok/` — new, because: fixture proves post-plan Phases without a Status column
- `skills/spec/scripts/fixtures/historical-depth-ok/` — extend: keep dual-read coverage; do not force Phases rewrite
- `skills/spec/scripts/fixtures/present-gate-ok/` — extend: align with progressive Phases when the fixture is at `plan`
- `skills/spec/templates/gate.md` — extend: progressive Phases / `phase_status` author notes for plan-or-later emit
- `skills/spec/templates/spec-docs-readme.md` — extend: Phases on gate; dual-read note
- `spec_docs/README.md` — extend: same Phases / dual-read facts

**Approach** (advisory):

1. In plan promote, when writing or refreshing the gate at `plan`, emit `## Phases` with D6 (phase columns) columns except Status, and matching `phase_status` map keys (`see R5 (progressive phases)`).
2. Point implement status transitions at `phase_status` only. Packets may cite the gate row; they MUST NOT store Status or Tracker Phase ids as a second source of truth (`see R6 (status gate only)`).
3. Update tracker-phases to read order and ids from the body Phases table.
4. Dual-read folders that still keep Progress on Design or a plan overview only; do not rewrite archive (`see R8 (dual-read history)`).
5. Add `plan-gate-ok` and teach validate the progressive Phases rules. Refresh existing fixtures only as far as dual-read / plan Progress needs.

### Acceptance scenarios

- [x] **A2.1 — Plan write adds Phases without Status**
  - Journey: Promote, plan, and run a phase, step 2
  - Check: automated
  - Given a folder ready for plan promote
  - When the plan is written
  - Then the gate gains a body Phases table with no Status column and a matching `phase_status` map

- [x] **A2.2 — Implement patches frontmatter only**
  - Journey: Promote, plan, and run a phase, step 3
  - Check: automated
  - Given Phases exist on the gate
  - When a phase leaves Not started
  - Then `phase_status` updates and the plan is not a status mirror

- [x] **A2.3 — Linear reads phase ids from the Phases table**
  - Journey: Promote, plan, and run a phase, step 4
  - Check: automated
  - Given Tracker Phase hooks run for a linked folder
  - When ids or Depends on are read
  - Then the body Phases table is the source, not the packet

- [x] **A2.4 — Older plan-overview folders still dual-read**
  - Journey: —
  - Check: automated
  - Given a folder that still keeps the progress overview only on the plan
  - When implement or validate runs
  - Then the historical home remains readable without an archive rewrite

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/gate-control-plane/`)
- [x] `plan-gate-ok` fixture validates clean; historical fixtures stay dual-readable
- [x] Project docs / other markdown updated per Documenting changes for Phases-on-gate

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| High verify (`validate` this folder) | automated | Close-out command result |
| A2.1–A2.4 | automated | Fixture or script assertion refs |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/gate-control-plane/` → exit 0. Also `plan-gate-ok`, `present-gate-ok`, `historical-depth-ok`, `design-gate-ok` → exit 0. A2.1: `stages/plan.md` › Gate Phases on plan write; `templates/gate.md` plan-or-later notes; `fixtures/plan-gate-ok/` has `## Phases` without Status + matching `phase_status`; this folder’s gate migrated the same way. A2.2: `stages/implement.md` patches `phase_status` only when Phases exist; MUST NOT mirror Status onto the plan. A2.3: `stages/linear-sync/tracker-phases.md` reads Depends on / Tracker phase ids from gate body Phases (packet cite only). A2.4: `historical-depth-ok` stays at tech without Phases rewrite; validate dual-reads plan-overview-only folders when `## Phases` is absent (`check_gate_phases`). Review-fail fix: `stages/create-spec.md` Write lean path, lean-packet step 4, Self-review packet checklist, Stop lean packet, and MUST NOT now require body `## Phases` (no Status) + matching `phase_status` on non-child lean emit (aligned with overview L8 / R5 (progressive phases)); create-spec-for child gate delay unchanged. Re-validate after that fix → exit 0 on this folder + fixtures.
- Deviations: Plan progress overview Status column kept for Close/Depends validate until Phase 3 packet-only strip — authority for new work is gate `phase_status`.
- Follow-ups: Phase 3 — packet-only plan template; strip plan overview status authority; design-quality / writing-style cite gate Phases.
- Blocked: —
- Ran while awaiting: —

## Phase 3 — Packets and docs

**Tracker phase:** n/a

**Goal:** The plan file is packets only; design-quality and reader docs cite the gate Phases overview.

**Covers:** G3 (implementation packets), R7 (packets on plan), D1 (keep plan name)

**Read first:**

- [gate-control-plane.logic.md › R7 (packets on plan)](./gate-control-plane.logic.md#r7-packets-on-plan)
- [gate-control-plane.spec.md › G3 (implementation packets)](./gate-control-plane.spec.md#g3-implementation-packets)

**Tier:** Medium — reframe known plan template and helper docs onto the gate overview

**Close:** automated

**Not in this phase:** Gate YAML key set; create/tech emit paths; implement status write home

**Deliverables:**

- `skills/spec/templates/implementation-plan.md` — extend: packet-only; no status-overview authority; keep `.plan.md` name
- `skills/spec/stages/plan.md` — extend: stage prose describes packets; overview ownership points at the gate
- `skills/spec/design-quality.md` — extend: cite gate Phases for overview rules
- `skills/spec/writing-style.md` — extend: gate and plan reader notes; quiet Design skim
- `skills/spec/templates/spec-docs-readme.md` — extend: plan as packets; residual wording cleanup
- `spec_docs/README.md` — extend: plan role is packets; status lives on the gate
- `README.md` — extend: packet vs status wording where the project overview still points at the plan overview

**Approach** (advisory):

1. Strip status-overview authority from `skills/spec/templates/implementation-plan.md` while keeping phase packets (Goal through Close-out) and the `.plan.md` name (`see D1 (keep plan name)`).
2. Align plan-stage prose and design-quality overview rules with the gate Phases table + `phase_status`.
3. Update writing-style and README surfaces so agents treat the gate as the glance and the plan as runbook packets.

### Acceptance scenarios

- [x] **A3.1 — Plan template is packets, not the status board**
  - Journey: Promote, plan, and run a phase, step 2
  - Check: automated
  - Given the revised implementation-plan template
  - When a new plan is emitted
  - Then phase packets remain and the plan does not own the progress overview as status source of truth

- [x] **A3.2 — Helper docs cite gate Phases**
  - Journey: —
  - Check: agent
  - Given design-quality and writing-style after this phase
  - When an implementer looks up overview or reader guidance
  - Then those docs point at the gate Phases / control-plane glance, not a plan status board

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/gate-control-plane/`)
- [x] Project docs / other markdown updated per Documenting changes for packet-only plan role

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Medium verify (`validate` this folder) | automated | Close-out command result |
| A3.1 | automated | Template / stage assertion or fixture ref |
| A3.2 | agent | Close-out note + helper doc paths |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/gate-control-plane/` → exit 0. Also `plan-gate-ok`, `present-gate-ok`, `design-gate-ok`, `historical-depth-ok` → exit 0. A3.1: `templates/implementation-plan.md` Progress overview has no Status column; packets keep Goal through Close-out; `.plan.md` name kept (`see` D1 (keep plan name)); `stages/plan.md` opens as packets-only with status on gate Phases / `phase_status`; this folder’s overview and `plan-gate-ok` fixture stripped Status to match. Validate overview parser dual-reads Status-present (historical) and Status-absent (packet-only), filling status from gate `phase_status` when the overview omits it. A3.2 (agent): `design-quality.md` cites gate Phases for Tier / Close / Depends / sizing SoT; `writing-style.md` Reader names Gate as control-plane glance and Plan as packets (not status board), plus quiet Design skim. README surfaces (`README.md`, `spec_docs/README.md`, `templates/spec-docs-readme.md`) say plan role is packets and status lives on the gate. Failure-mode skim: Promote journey “status edited on the plan” / G3 (implementation packets) covered by packet-only template + R7 (packets on plan) stage prose.
- Deviations: Companion `scripts/validate` overview-column parse so Close/Depends checks survive Status-column strip (not listed in Deliverables; required to keep Medium verify green).
- Follow-ups: Residual historical fixtures (`present-gate-ok`) may still show a Status column for dual-read — optional cleanup later. Stage emit paths already packet-oriented from P2; no further emit work in this unit.
- Blocked: —
- Ran while awaiting: —

## Risks

- **Premature Phases invent empty work.** Mitigation: phase 1 validate rejects Phases at `design` / `tech`; phase 2 is the only first-write of Phases.
- **Dual status homes during dual-read.** Mitigation: new work writes `phase_status` only; historical plan overview stays dual-read until touched (`see R8 (dual-read history)`).
- **This folder fails new quiet Design / frontmatter Progress checks until migrated.** Mitigation: phase 1 Done when validates fixtures only; a later migration step updates this folder before folder-level validate is required.
