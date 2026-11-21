# Generated tech-creation flow — implementation plan

Phases for [generated-tech-creation-flow.spec.md](./generated-tech-creation-flow.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

Two phases — emit and role copy first (work split items 1–2), then Progress refresh and cite-once (item 3). Split so gate create can verify before every Progress write path is touched.

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Done | Emit Flow and role copy | Medium | automated | — | — |
| **2** | Done | Refresh Flow on Progress | Low | automated | 1 | — |

## Prerequisites

- [x] `technical-promotion-contract` archived (S4 (promotion contract) gate Present? + Progress home)

## Phase 1 — Emit Flow and role copy

**Tracker phase:** n/a

**Goal:** Tech promote and lean-packet first gate both write a stakeholder `## Flow` checklist above Present?, and skill/README role copy names Flow as glance-only.

**Covers:** G1 (visible checklist), R1 (emit on create), R4 (checklist shape), R5 (na skipped tech), R6 (role copy), D1 (gate flow), D2 (checklist first), D3 (lean gate flow), D5 (na wording)

**Read first:**

- [generated-tech-creation-flow.logic.md › R1 (emit on create)](./generated-tech-creation-flow.logic.md#r1-emit-on-create)
- [generated-tech-creation-flow.logic.md › R4 (checklist shape)](./generated-tech-creation-flow.logic.md#r4-checklist-shape)
- [generated-tech-creation-flow.logic.md › R5 (na skipped tech)](./generated-tech-creation-flow.logic.md#r5-na-skipped-tech)
- [generated-tech-creation-flow.logic.md › R6 (role copy)](./generated-tech-creation-flow.logic.md#r6-role-copy)
- [generated-tech-creation-flow.logic.md › Emit Flow when the gate appears](./generated-tech-creation-flow.logic.md#emit-flow-when-the-gate-appears)
- [generated-tech-creation-flow.logic.md › States and transitions](./generated-tech-creation-flow.logic.md#states-and-transitions)

**Tier:** Medium — first Flow instance across two create paths, with n/a vs checked/open; skill and README are a wide routing surface

**Close:** automated

**Not in this phase:** Refreshing Flow when plan / implement / archive advance Progress (phase 2); changing `/spec next` routing (phase 2 only confirms it stays on Progress)

**Deliverables:**

- `skills/spec/stages/tech-specs.md` — extend: Update folder gate writes `## Flow` above Present? with Progress-mirrored checkmarks (tech row open/current at `Progress: tech`)
- `skills/spec/stages/create-spec.md` — extend: lean-packet gate write includes the same Flow shape with Tech n/a at `Progress: plan`
- `skills/spec/SKILL.md` — extend: Folder gate / role map names Flow as stakeholder glance; Progress stays canonical
- `skills/spec/templates/spec-docs-readme.md` — extend: gate role row mentions Flow
- `spec_docs/README.md` — extend: align gate Flow copy with the seed; preserve filled Project conventions

**Approach** (advisory):

1. In `tech-specs.md` › Update folder gate, after Kind / Progress / Present?, emit `## Flow` from the advisory sketch in R4 (checklist shape). Place it above Present?.
2. Map `Progress: tech` to Design checked, Tech open _(current)_, later rows open — States and transitions table.
3. In `create-spec.md` lean gate write, emit the same five rows with Tech as `**n/a**` (not a checkbox) per R5 (na skipped tech).
4. Update SKILL gate role and both README surfaces so Flow is the stakeholder glance and does not drive `/spec next`.

**Do:**

```text
## Flow
…intro…
- [x] **Design** — …
- [ ] **Tech** — … _(current)_   OR   - **n/a** **Tech** — … (lean)
…
## Present?
```

**Do not:** Put Flow in logic, Design, or a new sibling; list plan phases; invent a Progress value for n/a.

### Acceptance scenarios

- [x] **A1.1 — Tech promote gate has skimable Flow**
  - Journey: Stakeholder opens the gate after Tech promote, steps 1–3
  - Check: agent
  - Given Design accepted and Tech promote just wrote or updated the gate
  - When a stakeholder opens `<slug>.gate.md` and skims `## Flow`
  - Then Design is checked, Tech is open and marked current, later coarse steps are open, and the prose needs no stage-file reading

- [x] **A1.2 — Lean first gate includes Flow with Tech n/a**
  - Journey: Lean packet first creates the gate without a Tech promote, steps 1–2
  - Check: agent
  - Given a lean packet writes the gate at `Progress: plan` with Present? folded / not needed
  - When the gate first appears
  - Then `## Flow` exists above Present?, Design is checked, Tech uses the n/a marker (not checked, not open), and Plan is current

- [x] **A1.3 — Role copy names Flow as glance only**
  - Journey: —
  - Check: agent
  - Given SKILL gate role and README seed / live README after this phase
  - When a maintainer looks up what the gate is for
  - Then copy names Flow as the stakeholder glance, keeps Progress canonical, and does not imply Flow drives `/spec next`

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)
- [x] Project docs / other markdown updated per Documenting changes (`SKILL.md` gate role, `spec-docs-readme.md`, live `spec_docs/README.md`)
- [x] Gate create paths in tech-specs and create-spec both require `## Flow` in the same write as the gate

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Medium verify (`validate` on this folder) | automated | Close-out command result |
| A1.1–A1.3 | agent | Close-out note + stage / README paths |

**Ask-before:** —

### Close-out

- Verified: **pass** — `/bin/sh skills/spec/scripts/validate spec_docs/generated-tech-creation-flow/` exit 0 (no findings). A1.1: `tech-specs.md` › Update folder gate body shape emits Flow with Design checked, Tech open _(current)_, later open above Present?. A1.2: `create-spec.md` lean-packet gate write emits Flow with Tech `**n/a**`, Plan _(current)_ above Present?. A1.3: SKILL Folder gate + `templates/spec-docs-readme.md` + live `spec_docs/README.md` name Flow as stakeholder glance; Progress canonical / drives next; Flow does not drive `/spec next`.
- Deviations: —
- Follow-ups: Phase 2 — refresh Flow when plan/implement/archive advance Progress.
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Refresh Flow on Progress

**Tracker phase:** n/a

**Goal:** Every Progress write on the gate refreshes Flow checkmarks (n/a persists), and `/spec next` still routes from Progress only.

**Covers:** G2 (mirror only), R2 (refresh on progress), R3 (progress canonical), D4 (progress canonical), D5 (na wording)

**Read first:**

- [generated-tech-creation-flow.logic.md › R2 (refresh on progress)](./generated-tech-creation-flow.logic.md#r2-refresh-on-progress)
- [generated-tech-creation-flow.logic.md › R3 (progress canonical)](./generated-tech-creation-flow.logic.md#r3-progress-canonical)
- [generated-tech-creation-flow.logic.md › Refresh Flow when Progress advances](./generated-tech-creation-flow.logic.md#refresh-flow-when-progress-advances)
- [generated-tech-creation-flow.logic.md › States and transitions](./generated-tech-creation-flow.logic.md#states-and-transitions)

**Tier:** Low — mirror table and n/a persistence are fully specified; edits are mechanical across known Progress write sites

**Close:** automated

**Not in this phase:** First-time Flow shape or lean Tech n/a wording (phase 1); Mermaid or phase-level Flow rows (non-goals)

**Deliverables:**

- `skills/spec/stages/plan.md` — extend: when Progress advances on the gate, refresh Flow in the same write; keep Tech n/a when already n/a
- `skills/spec/stages/implement.md` — extend: first implementing Progress write and Archive Progress write refresh Flow the same way
- `skills/spec/SKILL.md` — extend: Stage detection / `/spec next` cite-once stays on Progress (and Present?); document that Flow is never the routing input

**Approach** (advisory):

1. Find every gate `**Progress:**` write in plan and implement (including archive). Pair each with a Flow refresh using the States and transitions table.
2. When recomputing rows, leave any existing Tech n/a marker unchanged across `plan` → `implementing` → `archived`.
3. In SKILL Stage detection, keep reading Progress only. Add a one-line note that Flow must not choose the next offer.
4. Do not add a second status enum or plan-phase rows under Flow.

### Acceptance scenarios

- [x] **A2.1 — Progress advance refreshes Flow in the same write**
  - Journey: Agent advances Progress and keeps Flow aligned, steps 1–2
  - Check: agent
  - Given a gate with Flow at `Progress: tech`
  - When plan promote sets `Progress: plan` on the gate
  - Then Flow checkmarks match `plan` (Design and Tech checked; Plan current; later open) in that same write

- [x] **A2.2 — `/spec next` still reads Progress, not Flow**
  - Journey: Agent advances Progress and keeps Flow aligned, step 3
  - Check: agent
  - Given SKILL Stage detection after this phase
  - When an author runs `/spec next`
  - Then the offer is chosen from Progress (and Present?), and Flow is not a routing input

- [x] **A2.3 — Lean Tech n/a survives later Progress**
  - Journey: Lean packet first creates the gate without a Tech promote, step 3
  - Check: agent
  - Given a lean gate whose Tech Flow row is n/a at `Progress: plan`
  - When Progress later moves to `implementing` or `archived`
  - Then the Tech row stays n/a and other rows mirror the new Progress

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)
- [x] Every plan / implement / archive Progress write on the gate also refreshes Flow
- [x] Stage detection still resolves next offer from Progress, not Flow

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low verify (`validate` on this folder) | automated | Close-out command result |
| A2.1–A2.3 | agent | Close-out note + stage / SKILL paths |

**Ask-before:** —

### Close-out

- Verified: **pass** — `/bin/sh skills/spec/scripts/validate spec_docs/generated-tech-creation-flow/` exit 0. A2.1: `plan.md` › Update folder Progress refreshes Flow in the same write (post-Tech: Design+Tech checked, Plan current). A2.2: `SKILL.md` › Stage detection — do not read Flow for next; `/spec next` uses Progress only. A2.3: `implement.md` first implementing + Archive Progress writes keep Tech **n/a** and refresh other rows.
- Deviations: Also refreshed Flow on Progress writes in `tech-specs.md` › Update folder gate (R2 (refresh on progress) lands there; not listed in phase deliverables).
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Risks

- **Missed Progress write site.** A stage that advances Progress without refreshing Flow leaves the glance stale (G2 (mirror only)). Mitigation: grep gate Progress writes in plan and implement before Done; A2.1 / Done when require every site.
