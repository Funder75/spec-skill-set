# Merge UI into vertical technical spec — technical

Technical surface for **merge-ui-into-tech**. [merge-ui-into-tech.spec.md](./merge-ui-into-tech.spec.md) owns scope, non-goals, glossary, journeys, and decisions; cite them in full form (`see D1 (merge ui into tech)`). Do not restate those Design-owned facts here.

Read gate [## Code scope](./merge-ui-into-tech.gate.md#code-scope) for the full path list. Most template, stage, skill, README, and VOCAB rows already match Design. Residual work is quality-check alignment and fixture prove-outs below.

## System footprint

| Boundary | Change | Owning slice |
| -------- | ------ | ------------ |
| Skill tree docs | Preserve unified tech + skip-tech contract | Shared |
| Plan quality bar | Align Approach and cross-cutting UI checks | SL1 (plan quality) |
| Validate fixtures | Contiguous Read first; lean skip-tech seed | SL2 (fixture prove) |

## Shared / Generalised

**In short:** Invariants every residual edit MUST keep. Do not reintroduce Present?, a UI sibling seed, Design folds, or tech chrome.

### Rules

#### Shared/R1 (no present new)

**Lands in:** `skills/spec/templates/gate.md`, `skills/spec/stages/create-spec.md`, `skills/spec/stages/tech-specs.md`, `skills/spec/SKILL.md`

- New feature and bugfix gates MUST NOT emit body `## Present?` (`see D2 (retire present no fold)`).
- Promote and create MUST route sibling state by `<slug>.tech.md` presence plus Flow **Tech docs** (checked or **n/a**), not Present? rows.

> **Agent — Preserve:** Historical `## Present?` tables on untouched fixtures and dual-read comments MUST stay valid (`present-gate-ok`, `plan-gate-ok`).

#### Shared/R2 (no ui sibling)

**Lands in:** `skills/spec/stages/tech-specs.md`, `skills/spec/SKILL.md` › Spec docs, `skills/spec/templates/tech.md`

- New work MUST emit at most one technical sibling: `<slug>.tech.md`.
- Stages MUST NOT emit `<slug>.ui.md` or restore `templates/ui.md` (`see D1 (merge ui into tech)`).
- Implementable UI MUST live in optional **UI** subsections inside tech (or Shared / Cross-cutting when shared).

#### Shared/R3 (no design fold)

**Lands in:** `skills/spec/stages/create-spec.md`, `skills/spec/stages/tech-specs.md`, `skills/spec/templates/spec.md`

- Stages MUST NOT write **Technical notes (folded)** (or equal) on new Design.
- Skip-tech MUST leave Design without folded rules, contracts, or UI notes (`see D2 (retire present no fold)`).

#### Shared/R4 (unified emit bar)

**Lands in:** `skills/spec/stages/tech-specs.md` › Emit bar

- Emit `<slug>.tech.md` when the unified bar is met (rules / workflow / types / binding UI beyond Design **Experience and states**).
- Otherwise skip: no `.tech.md`, Flow **Tech docs** **n/a**, Progress may move Design → plan (`see D5 (keep ui emit bar)`).
- Path-only naming, copy-only edits, or layout already clear in Design MUST NOT force emit.

#### Shared/R5 (no tech chrome)

**Lands in:** `skills/spec/templates/tech.md`, `skills/spec/stages/tech-specs.md`

- Emitted `<slug>.tech.md` MUST NOT require a top TL;DR block or an emitted `> Created because:` callout.
- Emit-bar reasoning stays in the promote chat proposal only.

#### Shared/R6 (shared ui owner)

**Lands in:** `skills/spec/stages/tech-specs.md` › Slicing, `skills/spec/templates/tech.md` author notes

- Shared UI belongs in **Shared / Generalised** or the first slice that needs it; later slices depend on that owner (`see D6 (shared ui ownership)`).
- Repeating the same binding UI tables across slices without an owner is a Bad slice smell.

### Flows or states

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| Design accepted | Promote approve emit | Unified emit bar met | `progress: tech`, Flow Tech checked | Write `<slug>.tech.md` |
| Design accepted | Promote approve skip | Bar not met or author skip | Flow Tech **n/a** | No `.tech.md`; plan next |
| Design lean create | Lean packet | Chore / short / easy | `progress: plan`, Flow Tech **n/a** | Thin plan; no fold |

## SL1 (plan quality)

**In short:** Close G3 (plan and implement ui handoff) gaps in the plan judgment bar so Approach, cross-cutting UI, and journey-to-UI checks match stage doctrine.

### Rules

#### SL1/R1 (approach ui wiring)

**Lands in:** `skills/spec/design-quality.md` › Ready to implement / Approach

- The ready-to-implement table MUST add a check for UI-bearing Approach: concrete component, property, and state wiring plus one-line full-identifier reminders.
- Approach examples MUST show that re-pasting UI interaction, state, or copy tables from cited slices fails (`see G3 (plan and implement ui handoff)`).

> **Agent — Preserve:** `skills/spec/stages/plan.md` › Approach contract and `templates/implementation-plan.md` already state this; do not weaken them.

#### SL1/R2 (crosscut ui readiness)

**Lands in:** `skills/spec/design-quality.md` › **Cross-cutting readiness**

- **Cross-cutting readiness** MUST name accessibility, responsive breakpoints, and authentication or iframe / host UI constraints alongside migration, secret, auth, and stored-data boundaries.
- Prefer agent-owned checks for observable visual, layout, or copy behaviour; human-owned for auth, host, device, and non-observable behaviour.

#### SL1/R3 (journey ui cite)

**Lands in:** `skills/spec/design-quality.md` › **Journey trace**

- For UI-bearing features with `<slug>.tech.md`, Journey trace guidance SHOULD require screen-touching acceptance steps to cite the owning tech **UI** subsection (or Shared UI) when binding states exist — without restating Design layout.
- Keep bugfix behaviour-list Trace rules unchanged.

## SL2 (fixture prove)

**In short:** Prove skip-tech and contiguous UI-in-slice Read first under validate without rewriting historical Present? fixtures.

### Rules

#### SL2/R1 (contiguous read fixture)

**Lands in:** `skills/spec/scripts/fixtures/vertical-tech-ok/vertical-tech-ok.plan.md` › **Read first**

- **Read first** MUST link whole contiguous slices only (**Shared** when needed plus target slices).
- MUST NOT add a separate `#ui` (or equal) anchor alongside the owning slice link — UI travels inside the slice (`see G3 (plan and implement ui handoff)`).

#### SL2/R2 (lean skip fixture)

**Lands in:** `skills/spec/scripts/fixtures/` (new folder) and `skills/spec/scripts/validate` fixture runner wiring if required

- Add one lean skip-tech fixture: gate `progress: plan`, Flow **Tech docs** **n/a**, no `<slug>.tech.md`, no `## Present?`, thin plan present.
- Validate MUST exit 0 on that fixture.
- MUST NOT convert or strip Present? from `present-gate-ok` or `plan-gate-ok` (historical dual-read).

> **Agent — Preserve:** Out of scope forbids expanding historical UI dual-read rules and archive rewrites this pass.

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| New gate emits `## Present?` in a residual edit | Reject in review / audit | `skills/spec/stages/audit.md` + design-quality |
| Fixture Read first splits `#ui` from slice | Fail SL2/R1 (contiguous read fixture); fix fixture | `vertical-tech-ok.plan.md` |
| Lean skip fixture missing `.tech.md` without Flow **n/a** | Fail skipped-gate checks | fixture gate Flow + audit rules |
