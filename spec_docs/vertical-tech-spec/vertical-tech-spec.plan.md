# Vertical technical spec — implementation plan

Phases for [vertical-tech-spec.spec.md](./vertical-tech-spec.spec.md).

Per-phase Status lives on [vertical-tech-spec.gate.md](./vertical-tech-spec.gate.md) (`phase_status`). Values: `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

| Phase | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ---- | ----- | ---------- | --------------- |
| **1** | Unified tech emit | High | automated | — | — |
| **2** | Plan and implement slices | Medium | automated | 1 | — |
| **3** | Validate scoped ids | High | automated | 2 | — |

## Phase 1 — Unified tech emit

**Tracker phase:** n/a

**Goal:** New work promotes into one vertical `<slug>.tech.md` (or fold / `not needed`) with `tech` + `ui` Present?, while historical logic/contracts folders stay dual-readable and retired seeds are gone.

**Covers:** G1 (unified vertical template), G2 (slicing methodology), G3 (additive rules and scoped ids), G5 (workflow and role migration), R1 (tech emit bar), R2 (present settlement), R3 (four cohesion tests), R4 (shared promotion), R5 (slice antipatterns), R6 (bad slice smells), R7 (additive rules only), R8 (scoped rule ids), R12 (no tech chrome), R13 (historical dual-read), R14 (retire horizontal seeds), R15 (id rename on restructure), D1 (unified tech doc), D2 (vertical slice structure), D3 (slice naming and ids), D4 (additive rules only), D5 (drop tech chrome), D6 (defer ui template), D8 (convert on consent), D9 (keep emit threshold)

**Read first:**

- [vertical-tech-spec.logic.md › Rules](./vertical-tech-spec.logic.md#rules) — emit through scoped-id and retire-seed rules
- [vertical-tech-spec.logic.md › Promote Design to vertical tech](./vertical-tech-spec.logic.md#promote-design-to-vertical-tech)
- [vertical-tech-spec.contracts.md › TechDocument](./vertical-tech-spec.contracts.md#techdocument)
- [vertical-tech-spec.contracts.md › PresentTable](./vertical-tech-spec.contracts.md#presenttable)
- [vertical-tech-spec.contracts.md › RoleMapEntry](./vertical-tech-spec.contracts.md#rolemapentry)
- [vertical-tech-spec.contracts.md › FoldedTechnicalNotes](./vertical-tech-spec.contracts.md#foldedtechnicalnotes)
- [vertical-tech-spec.contracts.md › Persistence changes](./vertical-tech-spec.contracts.md#persistence-changes)
- [vertical-tech-spec.contracts.md › Rollout and compatibility](./vertical-tech-spec.contracts.md#rollout-and-compatibility)

**Tier:** High — new emit and role-map contract that create, promote, and lean packet all rely on

**Close:** automated

**Not in this phase:** Plan / implement / design-quality slice alignment; validate compound-ID grammar and fixtures; UI template overhaul; converting this folder or any historical logic/contracts folder to `.tech.md`

**Deliverables:**

- `skills/spec/templates/tech.md` — new, because: unified vertical seed replaces two horizontal seeds
- `skills/spec/templates/business-logic.md` — remove: retired horizontal seed (D1 (unified tech doc))
- `skills/spec/templates/contracts.md` — remove: retired horizontal seed (D1 (unified tech doc))
- `skills/spec/templates/gate.md` — extend: Present? Doc rows `tech` + `ui`
- `skills/spec/templates/spec.md` — extend: folded Technical notes → Technical + UI
- `skills/spec/stages/tech-specs.md` — extend: unified emit bar, Present? propose, slicing, no tech chrome, convert-on-consent
- `skills/spec/stages/create-spec.md` — extend: lean Present? `tech`/`ui`; ban bare `tech.md`
- `skills/spec/stages/fill-conventions.md` — extend: Stack notes name `.tech.md` (+ historical contracts)
- `skills/spec/SKILL.md` — extend: role map `.tech.md`; Present? Doc roles; compound ID forms in IDs section
- `skills/spec/writing-style.md` — extend: scoped ID cite forms; goal-to-rule anti-mirror; vertical skim
- `skills/spec/templates/spec-docs-readme.md` — extend: role table + scoped ID metavariables (Documenting changes)
- `spec_docs/README.md` — extend: role table + Present? examples (Documenting changes)
- `README.md` — extend: name unified `<slug>.tech.md` (Documenting changes)

**Approach** (advisory):

1. **`skills/spec/templates/tech.md`** — Author the Shared / Vertical Slices / Cross-cutting seed with adaptive collapse, opener without TL;DR or Created-because, and author notes for cohesion tests, shared promotion, and Bad slice smells. Reminder: R12 (no tech chrome); R3 (four cohesion tests); see `TechDocument` heading levels.
2. **`skills/spec/templates/gate.md`** — Replace Present? seed Doc rows with `tech` and `ui`. Keep HTML comments that preserve historical three-row gates. Reminder: R2 (present settlement); R13 (historical dual-read).
3. **`skills/spec/templates/spec.md`** — Folded Technical notes become Technical + UI (not Rules + Contracts). Reminder: `FoldedTechnicalNotes`; D5 (drop tech chrome) does not force UI opener changes.
4. **`skills/spec/stages/tech-specs.md`** — Single tech emit bar (D9 (keep emit threshold)); propose Present? for `tech`/`ui` only; emit from `templates/tech.md`; run cohesion + Bad slice smells before settle; drop tech Created-because / TL;DR requirements; scope any remaining Created-because / TL;DR wording to UI until D6 (defer ui template); refuse silent convert and mixed `.tech.md` + logic/contracts. Reminder: R1 (tech emit bar); R6 (bad slice smells); R13 (historical dual-read); R14 (retire horizontal seeds).
5. **`skills/spec/stages/create-spec.md`** — Lean packet Present? and fold anchors use `tech` + `ui`; add bare `tech.md` to the basename stop list. Reminder: R2 (present settlement).
6. **`skills/spec/SKILL.md`** — Role map lists Technical → `<slug>.tech.md` and historical logic/contracts dual-read; Present? prose names `tech`/`ui` for new gates; IDs section documents `SL…`, `SL…/R…`, `Shared/R…`, and flat `R…`. Reminder: G5 (workflow and role migration); R8 (scoped rule ids).
7. **`skills/spec/writing-style.md`** — Full-form compound cites; ban goal-only rule restatement; note vertical slice skim. Reminder: R7 (additive rules only); R15 (id rename on restructure).
8. **`skills/spec/stages/fill-conventions.md`** — Stack-notes wording names `.tech.md` and still mentions historical contracts. Reminder: R13 (historical dual-read).
9. **Remove seeds** — Delete `templates/business-logic.md` and `templates/contracts.md` only after every stage path points at `templates/tech.md`. Reminder: R14 (retire horizontal seeds).
10. **Docs mirrors** — Sync role / Present? / ID metavariable wording in `templates/spec-docs-readme.md`, `spec_docs/README.md`, and root `README.md`. Reminder: Documenting changes Policy `always when behaviour changes`; External contracts › Docs role tables.

### Acceptance scenarios

- [x] **A1.1 — Propose tech and ui Present?**
  - Journey: Author promotes Design to a vertical technical spec, step 1
  - Check: agent
  - Given Design is accepted and the author runs promote to tech specs
  - When the stage proposes Present?
  - Then chat offers only `tech` and `ui` rows with emit-bar reasons (see G5 (workflow and role migration))

- [x] **A1.2 — Slice with cohesion and smells**
  - Journey: Author promotes Design to a vertical technical spec, steps 2–3
  - Check: agent
  - Given Present? `tech` is `yes` and the surface splits beyond one concern
  - When the author finishes the draft review
  - Then boundaries use the four cohesion tests, Shared promotion, and Bad slice smells before planning (see G2 (slicing methodology))

- [x] **A1.3 — Zones and chrome**
  - Journey: Author promotes Design to a vertical technical spec, step 4
  - Check: agent
  - Given a multi-concern emit from `templates/tech.md`
  - When the sibling is written
  - Then Shared / Slices / optional Cross-cutting and System footprint match `TechDocument`, with no required TL;DR or Created-because (see G1 (unified vertical template), D5 (drop tech chrome))

- [x] **A1.4 — Mid-flight single owning slice**
  - Journey: Author iterates on a slice mid-flight, steps 1–2
  - Check: agent
  - Given an emitted vertical tech sibling
  - When one capability changes
  - Then rules, shapes, interfaces, storage, and errors for that capability live in one slice section (see G1 (unified vertical template))

- [x] **A1.5 — Historical dual-read and retired seeds**
  - Journey: —
  - Check: agent
  - Given an existing folder with `.logic.md` / `.contracts.md`
  - When this phase completes
  - Then those folders stay valid, new emits use `<slug>.tech.md` only, and `business-logic.md` / `contracts.md` seeds are gone (see D8 (convert on consent), R14 (retire horizontal seeds))

- [x] **A1.6 — Role and fold docs**
  - Journey: —
  - Check: agent
  - Given Documenting changes Policy is always-on for behaviour changes
  - When role map and folded-notes wording update
  - Then `SKILL.md`, gate/spec seeds, and the three README mirrors name `.tech.md` and Technical + UI fold homes (see G5 (workflow and role migration))

### Done when

- [x] Tier verify passes: `/bin/sh skills/spec/scripts/validate spec_docs/vertical-tech-spec/`
- [x] `templates/tech.md` exists; `templates/business-logic.md` and `templates/contracts.md` are absent
- [x] No stage path still points at the retired seeds
- [x] Project docs / other markdown updated per Documenting changes (role tables and Present? examples)
- [x] Historical fixture folders under `skills/spec/scripts/fixtures/` still validate green (no corpus rewrite)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/High verify on this folder | automated | Close-out command result |
| Historical fixtures still green | automated | Close-out command result |
| A1.1–A1.6 | agent | Close-out note + path refs |

**Ask-before:** —

### Close-out

- Verified:
  - Tier verify (re-run after bare-ID fix): `/bin/sh skills/spec/scripts/validate spec_docs/vertical-tech-spec/` → exit 0
  - Fixtures: `design-gate-ok`, `historical-depth-ok`, `plan-gate-ok`, `present-gate-ok` each validate → exit 0 (no corpus rewrite)
  - Seeds: `skills/spec/templates/tech.md` present; `business-logic.md` / `contracts.md` absent; no `skills/spec` stage path cites `templates/business-logic.md` or `templates/contracts.md`
  - **A1.1:** `stages/tech-specs.md` › Propose Present? analyses `tech` + `ui` only; gate seed rows `tech`/`ui` in `templates/gate.md`; create lean Present? `tech`/`ui` in `stages/create-spec.md`
  - **A1.2:** `stages/tech-specs.md` › Slicing methodology — four cohesion tests, Shared promotion, Bad slice smells; mirrored in `templates/tech.md` author comments
  - **A1.3:** `templates/tech.md` zones System footprint / Shared / SL… / Cross-cutting; HTML comments ban required TL;DR and Created-because; Writing in `tech-specs.md` scopes chrome drop to tech (UI keeps opener until D6 (defer ui template))
  - **A1.4:** `templates/tech.md` per-slice local subsections (Rules, Shapes, Interfaces, State or storage, Flows or states, Errors) under one `## SL…` (or flat body); `writing-style.md` vertical skim note
  - **A1.5:** This folder kept `.logic.md`/`.contracts.md`; SKILL dual-read + no-mix rules; retired seeds removed; fixtures green
  - **A1.6:** Role map `.tech.md` in `SKILL.md`, `templates/spec-docs-readme.md`, `spec_docs/README.md`, root `README.md`; folded notes Technical + UI in `templates/spec.md`; Present? examples updated in README mirrors
- Deviations: none
- Follow-ups: Phase 2 (plan/implement/audit/design-quality slice alignment); Phase 3 (validate compound-ID grammar + bare `tech.md` stop list + fixtures) — not started
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Plan and implement slices

**Tracker phase:** n/a

**Goal:** Plan invent, design-quality readiness, audit, and serial implement treat vertical slices as Read first units, combine by default, and wire Cross-cutting into Pre-flight / human Close.

**Covers:** G3 (additive rules and scoped ids), G4 (plan and implement alignment), R9 (phases from slices), R10 (contiguous read first), R11 (crosscut to gates), D10 (slice phase cardinality)

**Read first:**

- [vertical-tech-spec.logic.md › R9 (phases from slices)](./vertical-tech-spec.logic.md#r9-phases-from-slices)
- [vertical-tech-spec.logic.md › R10 (contiguous read first)](./vertical-tech-spec.logic.md#r10-contiguous-read-first)
- [vertical-tech-spec.logic.md › R11 (crosscut to gates)](./vertical-tech-spec.logic.md#r11-crosscut-to-gates)
- [vertical-tech-spec.logic.md › Plan phases from slices](./vertical-tech-spec.logic.md#plan-phases-from-slices)
- [vertical-tech-spec.logic.md › Serial implement via contiguous slices](./vertical-tech-spec.logic.md#serial-implement-via-contiguous-slices)
- [vertical-tech-spec.contracts.md › PhaseId](./vertical-tech-spec.contracts.md#phaseid)
- [vertical-tech-spec.contracts.md › Commands › Promote to implementation plan](./vertical-tech-spec.contracts.md#promote-to-implementation-plan)

**Tier:** Medium — compose existing stage patterns from settled tech rules; decisions already recorded

**Close:** automated

**Not in this phase:** Re-opening the tech emit bar or seed files; validate grammar / new fixtures; UI template work

**Deliverables:**

- `skills/spec/stages/plan.md` — extend: slices as invent inputs; combine default; dotted sub-phases; Shared with first exercised phase; Cross-cutting → Pre-flight; contiguous Read first; historical fallback
- `skills/spec/stages/implement.md` — extend: contiguous slice line ranges; scoped JIT IDs
- `skills/spec/stages/audit.md` — extend: read `.tech.md`; Present?/gate Progress; slice coverage + cross-cutting map when vertical tech is present
- `skills/spec/design-quality.md` — extend: slice coverage; Shared landing; Cross-cutting readiness
- `skills/spec/analysis-checklist.md` — extend: Bad slice smells; additive-rule anti-mirror; gate Present?; `.tech.md` sibling reads
- `skills/spec/templates/implementation-plan.md` — extend: Read first / Cross-cutting author comments for slices

**Approach** (advisory):

1. **`skills/spec/stages/plan.md`** — When `<slug>.tech.md` has slices or a flat vertical body, invent phases from slices; forbid one-phase-per-slice and Shared-only phases; allow dotted `N.M`; map Cross-cutting into Pre-flight / human Close; keep historical invent when only logic/contracts or folded tech exist. Reminder: R9 (phases from slices); R11 (crosscut to gates); D10 (slice phase cardinality).
2. **`skills/spec/templates/implementation-plan.md`** — Author comments tell planners to link whole Shared + target slices and to scan Cross-cutting into Pre-flight. Reminder: R10 (contiguous read first).
3. **`skills/spec/stages/implement.md`** — Phase brief prefers inclusive line ranges for linked slice headings; JIT bullets use full scoped IDs. Reminder: R10 (contiguous read first); R8 (scoped rule ids).
4. **`skills/spec/design-quality.md`** — Ready-to-implement checks: every slice in ≥1 phase or dotted sub-phase; every cross-cutting migration/secret/auth/stored-data boundary maps to Pre-flight, Ask-before, or human Close — only when vertical tech is present. Reminder: R11 (crosscut to gates).
5. **`skills/spec/analysis-checklist.md`** / **`skills/spec/stages/audit.md`** — Replace logic/contracts-only sibling assumptions with `.tech.md` + historical dual-read; add Bad slice smell Warnings; keep audit non-blocking on smells. Reminder: R6 (bad slice smells); R13 (historical dual-read).

### Acceptance scenarios

- [x] **A2.1 — Combine slices by default**
  - Journey: Planner creates an implementation plan from slices, step 1
  - Check: agent
  - Given an approved vertical tech sibling with slices
  - When the planner invents phases
  - Then small or coupled slices combine; dotted `1.1` / `1.2` appear only for verify or human-close splits; Shared rides with the first phase that exercises it (see G4 (plan and implement alignment), D10 (slice phase cardinality))

- [x] **A2.2 — Cross-cutting feeds gates**
  - Journey: Planner creates an implementation plan from slices, step 2
  - Check: agent
  - Given tech has Cross-cutting boundaries and rollout
  - When the plan is written
  - Then those items appear in Pre-flight, Ask-before, or human Close / Gates (see R11 (crosscut to gates))

- [x] **A2.3 — Delivery Goal and contiguous Read first**
  - Journey: Planner creates an implementation plan from slices, step 3
  - Check: agent
  - Given a phase covering one or two slices
  - When the packet is written
  - Then Goal is a delivery increment, Covers cites goals plus slices/rules, Read first links whole contiguous slices, and Approach does not re-paste owned shapes (see G4 (plan and implement alignment))

- [x] **A2.4 — Serial contiguous reads**
  - Journey: Implementer executes a phase via contiguous slice reads, steps 1–2
  - Check: agent
  - Given a phase Read first list naming Shared and target slices
  - When serial implement builds the brief
  - Then it resolves a few inclusive line ranges and JIT reminders use full scoped IDs (see G4 (plan and implement alignment))

- [x] **A2.5 — No Shared-only phase**
  - Journey: —
  - Check: agent
  - Given plan guidance after this phase
  - When an author would invent a types-only Shared phase
  - Then plan / design-quality / audit reject that shape (see R9 (phases from slices))

### Done when

- [x] Tier verify passes: `/bin/sh skills/spec/scripts/validate spec_docs/vertical-tech-spec/`
- [x] Plan, implement, audit, design-quality, analysis-checklist, and implementation-plan seed cite slices / Cross-cutting as above
- [x] Historical / folded / `not needed` tech still follows today’s invent and Read first fallbacks

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Medium verify on this folder | automated | Close-out command result |
| A2.1–A2.5 | agent | Close-out note + path refs |

**Ask-before:** —

### Close-out

- Verified:
  - Tier verify: `/bin/sh skills/spec/scripts/validate spec_docs/vertical-tech-spec/` → exit 0
  - **A2.1:** `stages/plan.md` › Phases from tech slices — combine by default; dotted `N.M` only for verify/human-close; Shared with first exercised phase; mirrored in `design-quality.md` › Phase sizing + Bad vs good
  - **A2.2:** `stages/plan.md` › Pre-flight collect step 2 + `templates/implementation-plan.md` Pre-flight comment + `design-quality.md` › Cross-cutting readiness — Cross-cutting → Pre-flight / Ask-before / human Close; Pre-flight note cannot replace human Close for migration/secret/auth/stored-data
  - **A2.3:** Phase packet table in `stages/plan.md` (Goal delivery increment; Covers goals+slices/rules; contiguous Read first; Approach no re-paste) + `templates/implementation-plan.md` Read first / Goal / Approach comments
  - **A2.4:** `stages/implement.md` › Phase brief Line-range cites (inclusive contiguous Shared+slice ranges) + JIT context (full scoped IDs)
  - **A2.5:** Shared-only / types-only rejected in `stages/plan.md` › Phases from tech slices; `design-quality.md` › Slice coverage / Shared landing; `analysis-checklist.md` › Slice coverage + Shared-only phase; `stages/audit.md` applies those checks
  - Historical fallback: `stages/plan.md` › Historical / folded / not-needed fallback; implement + template Read first keep today’s per-section guidance until convert
- Deviations: none
- Follow-ups: Phase 3 (validate scoped ids / fixtures) — not started
- Blocked: —
- Ran while awaiting: —

## Phase 3 — Validate scoped ids

**Tracker phase:** n/a

**Goal:** Mechanical validate accepts compound slice/shared rule IDs and dotted sub-phase ids, bans bare `tech.md`, keeps historical flat IDs working, and proves pass + fail fixtures.

**Covers:** G3 (additive rules and scoped ids), R8 (scoped rule ids), R13 (historical dual-read)

**Read first:**

- [vertical-tech-spec.contracts.md › ScopedRuleId](./vertical-tech-spec.contracts.md#scopedruleid)
- [vertical-tech-spec.contracts.md › PhaseId](./vertical-tech-spec.contracts.md#phaseid)
- [vertical-tech-spec.contracts.md › RoleMapEntry](./vertical-tech-spec.contracts.md#rolemapentry)
- [vertical-tech-spec.contracts.md › Fixture pack for vertical tech](./vertical-tech-spec.contracts.md#fixture-pack-for-vertical-tech)
- [vertical-tech-spec.logic.md › R8 (scoped rule ids)](./vertical-tech-spec.logic.md#r8-scoped-rule-ids)
- [vertical-tech-spec.contracts.md › Migration](./vertical-tech-spec.contracts.md#migration)

**Tier:** High — ID and phase grammar other fixtures and folders rely on; mistakes can false-pass or false-fail validate

**Close:** automated

**Not in this phase:** Template or stage doctrine edits except validate-facing comments if a finding forces a one-line sync; converting live folders

**Deliverables:**

- `skills/spec/scripts/validate` — extend: compound ID extract / bare / reuse; dotted phase ids in gate Phases + `phase_status`; bare `tech.md` on basename stop list; fence/inline-code skip for reuse scans
- `skills/spec/scripts/fixtures/` — extend: ≥1 pass folder with `<slug>.tech.md` compound cites; keep/extend historical logic/contracts path; ≥1 expected-fail folder for bare compound cites and conflicting short names

**Approach** (advisory):

1. **`skills/spec/scripts/validate`** — Extend bare-basename list with `tech.md`. Broaden ID extraction beyond flat `[GRDQS][0-9]+` to `SL<n>`, `SL<n>/R<m>`, and `Shared/R<m>` with full-form `(short name)` checks; reuse identity is the compound key so two slices may each start their local rule sequence at one. Skip fenced and inline code for bare and reuse scans. Accept dotted `N.M` in gate Phases cells and `phase_status` keys (today’s `^[0-9]+$` gate parse must widen). Reminder: R8 (scoped rule ids); `ScopedRuleId` validate behaviour; `PhaseId`.
2. **`skills/spec/scripts/fixtures/`** — Add a pass fixture with Present? `tech`/`ui` and compound citations using metavariable-safe live IDs. Keep a historical logic/contracts (or Depth) path green. Add a fail fixture that mixes a bare compound token with an unrelated full-form on the same line so same-line leniency is per identity key. Reminder: External contracts › Fixture pack for vertical tech.

Do: write grammar examples with metavariables such as `SL<n>/R<m> (short name)` inside code spans. Do not: define the same compound identity twice with different short names in extractable prose (that is the fail-fixture case, not a pass example).
### Acceptance scenarios

- [x] **A3.1 — Pass fixture with compound IDs**
  - Journey: —
  - Check: automated
  - Given a new pass fixture folder with `<slug>.tech.md` using slice and shared rule citations
  - When validate runs on that folder
  - Then exit 0 (see Fixture pack for vertical tech)

- [x] **A3.2 — Fail fixture flags bare compounds**
  - Journey: —
  - Check: automated
  - Given the expected-fail fixture with bare compound citations and/or conflicting short names
  - When validate runs on that folder
  - Then exit non-zero with path-prefixed bare-citation or reused-id findings (see `ScopedRuleId`)

- [x] **A3.3 — Historical siblings still validate**
  - Journey: —
  - Check: automated
  - Given a historical logic/contracts (or Depth) fixture path
  - When validate runs after the grammar change
  - Then that fixture stays green (see R13 (historical dual-read))

- [x] **A3.4 — Dotted sub-phase ids**
  - Journey: —
  - Check: automated
  - Given a gate Phases row and `phase_status` key using `N.M`
  - When validate runs
  - Then the folder is accepted when other checks pass (see `PhaseId`, D10 (slice phase cardinality))

- [x] **A3.5 — Bare tech.md banned**
  - Journey: —
  - Check: automated
  - Given a folder that contains bare `tech.md`
  - When validate runs
  - Then it emits the bare-basename finding (see `RoleMapEntry`)

### Done when

- [x] Tier verify passes: `/bin/sh skills/spec/scripts/validate spec_docs/vertical-tech-spec/`
- [x] Pass fixture(s) exit 0; fail fixture(s) exit non-zero with the expected finding classes
- [x] Historical fixture path(s) still exit 0
- [x] Bare `tech.md` is on the validate stop list

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| High verify on this folder | automated | Close-out command result |
| A3.1–A3.5 | automated | Close-out command results on fixture paths |

**Ask-before:** —

### Close-out

- Verified:
  - Tier verify: `/bin/sh skills/spec/scripts/validate spec_docs/vertical-tech-spec/` → exit 0
  - **A3.1 / A3.4:** `skills/spec/scripts/fixtures/vertical-tech-ok/` → exit 0 (no Present?; `<slug>.tech.md` with `Shared/R1 (shared helper)` + `SL1/R1 (local rule)` + optional UI subsection; gate Phases + `phase_status` key `1.1`, scenario `A1.1.1`)
  - **A3.2 / A3.5:** `skills/spec/scripts/fixtures/scoped-id-fail/` → exit 1; findings include bare basename `tech.md`, bare citation `SL1/R1`, reused id `SL1/R2` with different short names
  - **A3.3:** fixtures `design-gate-ok`, `historical-depth-ok`, `plan-gate-ok`, `present-gate-ok` → exit 0
  - Stop list: `skills/spec/scripts/validate` bare-basename loop includes `tech.md`
- Deviations: none
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Risks

- **Validator false positives on metavariable prose.** Mitigation: keep grammar examples as `R<m>` / `SL<n>` inside code spans or fences; fixtures use real non-colliding short names only where the scan must extract them.
- **Removing horizontal seeds before every stage path is retargeted.** Mitigation: Phase 1 Approach orders retarget before delete; Done when forbids leftover seed paths.
