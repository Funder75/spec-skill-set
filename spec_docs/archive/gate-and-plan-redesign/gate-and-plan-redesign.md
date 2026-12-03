---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: emitted
---

# Gate and plan redesign

- **Design:** [gate-and-plan-redesign.design.md](./gate-and-plan-redesign.design.md)
- **Tech:** [gate-and-plan-redesign.tech.md](./gate-and-plan-redesign.tech.md)

## Source

> Loose idea from `spec_docs/todos.md` (line 9): evaluate `.gate.md` after merging tech and UI docs into one file, rethink how spec progress and metadata are stored, and evaluate how the implementation plan fits in.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| `skills/spec/SKILL.md` | Core skill router | Defines role map, gate progress, dual-read | Retire gate, adopt root/design names, drop dual-read |
| `skills/spec/stages/create-spec.md` | Create stage | Writes `.spec.md` and `.gate.md` | Write `.design.md` and starter `.md` |
| `skills/spec/stages/tech-specs.md` | Tech promote stage | Updates `.gate.md` Flow and Progress | Update `.md` `tech`/`progress`, enforce locked design |
| `skills/spec/stages/plan.md` | Plan stage | Writes `.plan.md`, duplicates gate Phases | Extend `.md` with implementation phases, single table |
| `skills/spec/stages/implement.md` | Implement and archive | Edits both `.gate.md` and `.plan.md` | Edit `.md` only, add design deviation flow |
| `skills/spec/stages/audit.md` | Audit stage | Checks gate, plan overview, dual-read | Audit root `.md`, locked design, single Phases |
| `skills/spec/stages/linear-sync.md` | Linear sync doctrine | Stores FKs on `.gate.md`, checks `.plan.md` | Store FKs on `.md`, trigger on `## Phases` |
| `skills/spec/stages/linear-sync/` | Linear sync hooks | Mirrors `.spec.md` and gate phase status | Mirror `.design.md` and `.md` `## Phases` |
| `skills/spec/templates/` | Spec doc seeds | Separate `gate.md`, `spec.md`, `implementation-plan.md` | Retire `gate.md`, update design and root templates |
| `skills/spec/scripts/validate` | Mechanical validator | Validates gate, overview, legacy dual-read | Validate `.md`, `.design.md`, single `## Phases` |
| `skills/spec/scripts/fixtures/` | Validator fixtures | Gate, overview, and legacy dual-read fixtures | Update fixtures to new root and design model |
| `skills/spec/writing-style.md` | Writing guidance | Describes Design, Gate, Tech, Plan roles | Update roles to Root, Design, Tech |
| `skills/spec/analysis-checklist.md` | Audit checklist | Checks gate and plan consistency | Update checks for root file and locked design |
| `README.md` | Project docs | Documents `.spec.md`, `.gate.md`, `.plan.md` | Document `.md`, `.design.md`, implementation phases |
| `spec_docs/README.md` | Repo spec-docs guide | Lists gate and plan roles and lifecycle | Update role map, lifecycle, and locked-design notes |

## Pre-flight

| Item | Kind | Answer | Asked from |
| ---- | ---- | ------ | ---------- |
| Archive and older active folders stay out of this change set | scope | Confirmed — Design Out of scope and D8 (archive out of scope) | global |
| No new verify command beyond existing validate and user-skill copy | command | Confirmed — Verify tiers and Other commands already list both | global |
| End-of-feature skill surface review on phase 3 Close | consent | Confirmed — person accepts Infer table, templates, and stages agree | 3 |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Templates and create emit | Done | High | automated | — | — | n/a |
| 2 | Phases, implement, lock | Done | High | automated | 1 | — | n/a |
| 3 | Routing, validate, docs | Done | High | human | 2 | — | n/a |

## Phase 1 — Templates and create emit

**Tracker phase:** n/a

**Goal:** Create writes quiet design plus a compact starter root, and retired gate/plan/spec seeds can no longer be emitted.

**Covers:** G1 (retire gate file), G2 (progressive root file), Shared/R1 (root frontmatter keys), Shared/R2 (progress monotonic), Shared/R3 (tech state), SL1 (folder layout), SL1/R1 (emitted filenames), SL1/R2 (create emit pair), SL1/R3 (drop active dual read), SL2 (root progressive body), SL2/R1 (starter body), SL2/R3 (no flow checklist)

**Read first:**

- [gate-and-plan-redesign.tech.md › Shared / Generalised](./gate-and-plan-redesign.tech.md#shared--generalised)
- [gate-and-plan-redesign.tech.md › SL1 (folder layout)](./gate-and-plan-redesign.tech.md#sl1-folder-layout)
- [gate-and-plan-redesign.tech.md › SL2 (root progressive body)](./gate-and-plan-redesign.tech.md#sl2-root-progressive-body)

**Tier:** High — first instance of the new filename model with a wide create/template blast radius

**Close:** automated

**Not in this phase:** Implementation-phases promote, implement write-home moves, locked-design stops, Linear phases-existence gate, validator/fixture rewrite, project README claims

**Deliverables:**

- `skills/spec/templates/root.md` — new, because: starter and plan-or-later fragments replace `templates/gate.md`
- `skills/spec/templates/design.md` — new, because: rename of design seed from `templates/spec.md`
- `skills/spec/templates/gate.md` — remove: retired seed must not be creatable
- `skills/spec/templates/implementation-plan.md` — remove: packets move into root template fragments
- `skills/spec/templates/spec.md` — remove: replaced by `templates/design.md`
- `skills/spec/SKILL.md` — extend: emitted filename role map, Progress home, Tech siblings, Stage detection dual-read drops for active work
- `skills/spec/stages/create-spec.md` — extend: emit `<slug>.design.md` + starter `<slug>.md`; lean packet extends root; no gate/plan/spec names
- `skills/spec/stages/tech-specs.md` — extend: update root `progress` / `tech` / Tech sibling link only (no Flow, no Phases invent)

**Approach** (advisory):

1. **`skills/spec/templates/root.md`** — Seed Shared/R1 (root frontmatter keys) frontmatter, sibling links, Source, and Code scope. Omit Flow and Phases. Reminder: Shared/R1 (root frontmatter keys); SL2/R1 (starter body); SL2/R3 (no flow checklist).
2. **`skills/spec/templates/design.md`** — Copy quiet design shape from `templates/spec.md` and point every create cite at the new seed. Reminder: SL1/R1 (emitted filenames).
3. **`skills/spec/templates/gate.md`**, **`implementation-plan.md`**, **`spec.md`** — Delete or replace so create and plan cannot seed retired names. Reminder: SL1/R1 (emitted filenames).
4. **`skills/spec/SKILL.md`** — Rewrite the emitted filename role map to root / design / optional tech; drop active dual-read of gate, Depth, Present?, progress-on-design, and plan-overview Status. Reminder: SL1/R3 (drop active dual read); Shared/R2 (progress monotonic); Shared/R3 (tech state); G1 (retire gate file).
5. **`skills/spec/stages/create-spec.md`** — Write design + starter root every feature/bugfix create; lean packet sets `progress: plan` and `tech: skipped` with phases already in root; epic child stops at design-stage root. Reminder: SL1/R2 (create emit pair); Shared/R3 (tech state).
6. **`skills/spec/stages/tech-specs.md`** — On emit set `tech: emitted`, write `.tech.md`, set `progress: tech`, and refresh the Tech sibling link. On skip set `tech: skipped` and leave Progress at `design`. Reminder: Shared/R3 (tech state); SL2 (root progressive body) Flows table.

### Acceptance scenarios

- [x] **A1.1 — Standard create emits design and starter root**
  - Journey: Create and promote a standard feature or bugfix, step 2
  - Check: agent
  - Given create-spec Write branch guidance and `templates/root.md` / `templates/design.md` exist
  - When an agent follows create for a feature or bugfix
  - Then the turn writes `<slug>.design.md` and starter `<slug>.md` at `progress: design` and `tech: pending`, with no `.gate.md`, `.spec.md`, or `.plan.md`

- [x] **A1.2 — Lean create skips tech file**
  - Journey: Create a lean packet or skip technical specs, step 1
  - Check: agent
  - Given lean-packet create path in create-spec
  - When the author accepts a lean packet
  - Then root is already at `progress: plan` and `tech: skipped` with no `<slug>.tech.md`

- [x] **A1.3 — Retired seeds are gone**
  - Journey: — 
  - Check: agent
  - Given phase 1 template deliverables
  - When listing `skills/spec/templates/`
  - Then `gate.md`, `implementation-plan.md`, and `spec.md` are absent, and `root.md` plus `design.md` are present

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/gate-and-plan-redesign/`)
- [x] Create and tech-specs stage text cite only root/design/tech emitted names

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/Medium/High verify command | automated | Close-out command result |
| A1.1–A1.3 | agent | Close-out note plus template/stage path refs |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/gate-and-plan-redesign/` → exit 0. A1.1: `skills/spec/stages/create-spec.md` Packet paths + Write › Design-only (`progress: design`, `tech: pending`; templates `root.md`/`design.md`; forbids `.gate.md`/`.spec.md`/`.plan.md`). A1.2: same file lean packet path (`progress: plan`, `tech: skipped`; no `.tech.md`). A1.3: `skills/spec/templates/` has `root.md` + `design.md`; `gate.md` / `implementation-plan.md` / `spec.md` absent. Tech promote: `skills/spec/stages/tech-specs.md` › Update root (`tech: emitted` / `tech: skipped`; no Flow/Phases invent).
- Deviations: none material. `stages/plan.md` still cites removed `templates/implementation-plan.md` (out of phase-1 scope; phase 2 owns promote-to-phases).
- Follow-ups: phase 2 — plan-or-later root fragment + plan stage cite cleanup; phase 3 — validator/README dual-read rewrite.
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Phases, implement, lock

**Tracker phase:** n/a

**Goal:** Promote to implementation phases extends the root in place; implement edits only that file; locked design stops silently.

**Covers:** G2 (progressive root file), G3 (single phase home), G4 (locked design baseline), Shared/R4 (phase status values), SL2/R2 (extend in place), SL3 (phases and implement), SL3/R1 (single phases table), SL3/R2 (packet headers), SL3/R3 (implement write home), SL4 (locked design), SL4/R1 (lock after design), SL4/R2 (conflict stop), SL4/R3 (design deviation record), SL4/R4 (post promotion questions)

**Read first:**

- [gate-and-plan-redesign.tech.md › Shared / Generalised](./gate-and-plan-redesign.tech.md#shared--generalised)
- [gate-and-plan-redesign.tech.md › SL3 (phases and implement)](./gate-and-plan-redesign.tech.md#sl3-phases-and-implement)
- [gate-and-plan-redesign.tech.md › SL4 (locked design)](./gate-and-plan-redesign.tech.md#sl4-locked-design)

**Tier:** High — phase Status home and lock rules are contracts other stages rely on

**Close:** automated

**Not in this phase:** Stage detection Infer rename polish beyond plan/implement/tech cites, Linear store moves, validator/fixture corpus, README lifecycle claims

**Deliverables:**

- `skills/spec/templates/root.md` — extend: plan-or-later `## Phases` fragment (Status column) and phase-packet fragment without duplicated Tier/Close/Tracker headers
- `skills/spec/stages/plan.md` — extend: promote to implementation phases; extend root in place; no separate plan file; no `phase_status`
- `skills/spec/stages/implement.md` — extend: Status home and write home are `<slug>.md` only; lock conflict stop; design deviations and root open questions
- `skills/spec/stages/tech-specs.md` — extend: locked-design silence and conflict stop (deviate vs unlock)
- `skills/spec/SKILL.md` — extend: Infer table wording for implementation phases; Progress/lock notes that match SL4 (locked design)

**Approach** (advisory):

1. **`skills/spec/templates/root.md`** — Add plan-or-later fragment: single Phases table with Status per Shared/R4 (phase status values); packet blocks keep Goal through Close-out and drop duplicated Tier/Close/Tracker headers. Reminder: SL3/R1 (single phases table); SL3/R2 (packet headers).
2. **`skills/spec/stages/plan.md`** — Rename user-facing promote verb to implementation phases; extend existing root without wiping frontmatter, links, Source, or Code scope; set `progress: plan`. Reminder: SL2/R2 (extend in place); D5 (implementation phases stage).
3. **`skills/spec/stages/implement.md`** — Patch only root Status cells, checkboxes, Close-out, Ran while awaiting, Follow-ups, and Tracker links. Reminder: SL3/R3 (implement write home); G3 (single phase home).
4. **`skills/spec/stages/tech-specs.md`**, **`plan.md`**, **`implement.md`** — When work conflicts with locked design, stop and offer deviate vs unlock only. Reminder: SL4/R2 (conflict stop); SL4/R3 (design deviation record); SL4/R4 (post promotion questions); D7 (unlock keeps progress).
5. **`skills/spec/SKILL.md`** — Align Infer and Progress prose with lock-after-design and implementation-phases wording. Reminder: SL4/R1 (lock after design).

### Acceptance scenarios

- [x] **A2.1 — Promote extends root without a plan file**
  - Journey: Create and promote a standard feature or bugfix, steps 5–6
  - Check: agent
  - Given a folder at `progress: tech` with starter root
  - When promote to implementation phases runs
  - Then `<slug>.md` gains `## Phases` plus packets, `progress: plan`, and no `<slug>.plan.md` is created

- [x] **A2.2 — Implement writes only the root**
  - Journey: Create and promote a standard feature or bugfix, step 7
  - Check: agent
  - Given a plan-or-later root with Phases
  - When a phase status or Close-out updates
  - Then only `<slug>.md` changes for that execution write

- [x] **A2.3 — Design conflict offers deviate or unlock**
  - Journey: Handle a design conflict after promotion, steps 1–2
  - Check: agent
  - Given locked design (`progress` past `design`)
  - When later work conflicts with `<slug>.design.md`
  - Then the agent stops and offers only record deviation or unlock-and-update

- [x] **A2.4 — Skip-tech next offers phases**
  - Journey: Create a lean packet or skip technical specs, step 3
  - Check: agent
  - Given `tech: skipped` and `progress: design`
  - When stage detection / next runs after phase 2 wording lands
  - Then the offer is promote to implementation phases, not tech promote

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/gate-and-plan-redesign/`)
- [x] Plan and implement stages never instruct a separate `.plan.md` write for new work

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/Medium/High verify command | automated | Close-out command result |
| A2.1–A2.4 | agent | Close-out note plus stage path refs |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/gate-and-plan-redesign/` → exit 0. A2.1: `skills/spec/stages/plan.md` › What to write / Root Phases on promote write (extend `<slug>.md` in place; MUST NOT write `<slug>.plan.md` / `phase_status`); `templates/root.md` plan-or-later `## Phases` + packets. A2.2: `skills/spec/stages/implement.md` › Write home / Phase status (patch only root Status, checkboxes, Close-out, Ran while awaiting, Follow-ups, Tracker links). A2.3: locked-design conflict stop in `implement.md`, `plan.md`, `tech-specs.md` (deviate vs unlock only; `## Design deviations` / root `## Open questions`). A2.4: `skills/spec/SKILL.md` Infer + Stage detection (`tech: skipped` + `progress: design` → promote to implementation phases, not tech).
- Deviations: none. This folder still uses historical gate/`phase_status` layout for its own status write-home (by design while self-implementing).
- Follow-ups: phase 3 — routing/validate/fixtures/README/Linear store moves; create-spec lean packet Status column order still lists Status last vs SL3/R1 (single phases table) Name-then-Status (template fragment is canonical).
- Blocked: —
- Ran while awaiting: —

## Phase 3 — Routing, validate, docs

**Tracker phase:** n/a

**Goal:** Stage detection, Linear hooks, validator, fixtures, and project docs match the root/design model for active folders.

**Covers:** G1 (retire gate file), G3 (single phase home), G5 (consistent workflow and tracker hooks), SL5 (routing hooks), SL5/R1 (stage detection home), SL5/R2 (linear store and phases gate), SL5/R3 (validator paths), SL5/R4 (docs and helper prose)

**Read first:**

- [gate-and-plan-redesign.tech.md › SL5 (routing hooks)](./gate-and-plan-redesign.tech.md#sl5-routing-hooks)
- [gate-and-plan-redesign.tech.md › Cross-cutting boundaries and rollout](./gate-and-plan-redesign.tech.md#cross-cutting-boundaries-and-rollout)

**Tier:** High — validator and stage-detection contracts with a wide caller blast radius

**Close:** human

**Not in this phase:** Migrating `spec_docs/archive/`, inventing `/spec update`, changing epic or tech-slice structure

**Deliverables:**

- `skills/spec/SKILL.md` — extend: Stage detection and Infer read root `progress` / `tech` only
- `skills/spec/stages/linear-sync.md` — extend: FKs on root; description mirrors design
- `skills/spec/stages/linear-sync/tracker-phases.md` — extend: run only when root has `## Phases`
- `skills/spec/stages/linear-sync/status.md` — extend: Status from root Phases table
- `skills/spec/stages/linear-sync/link-document.md` — extend: design path for Full/Abstract
- `skills/spec/stages/audit.md` — extend: root/design checks; no dual-read on active folders
- `skills/spec/scripts/validate` — extend: `ROOT` / `DESIGN` paths; `tech` consistency; single Phases with Status; forbid `phase_status` and separate plan file
- `skills/spec/scripts/fixtures/` — extend: replace gate/plan dual-read fixtures with root + design model samples
- `skills/spec/writing-style.md` — extend: Root, Design, Tech reader roles
- `skills/spec/analysis-checklist.md` — extend: root Phases, locked-design silence, retired filenames
- `README.md` — extend: new filenames, implementation-phases wording, locked design
- `spec_docs/README.md` — extend: role map, lifecycle, conventions wording as needed
- `skills/spec/templates/spec-docs-readme.md` — extend: seed matches tree README role map

**Approach** (advisory):

1. **`skills/spec/SKILL.md`** — After epic checks, resolve Progress and tech from `<slug>.md` alone; `/spec next` offers implementation phases when `tech: skipped` at design or when `progress: tech`. Reminder: SL5/R1 (stage detection home).
2. **`skills/spec/stages/linear-sync*.md`** — Move FK store to root; gate tracker-phase create on `## Phases` existence; mirror design for descriptions. Reminder: SL5/R2 (linear store and phases gate); Cross-cutting Linear no-op at design.
3. **`skills/spec/scripts/validate`** — Resolve `ROOT` and `DESIGN`; evolve flow-tech and phases checks; drop active dual-read. Reminder: SL5/R3 (validator paths); D8 (archive out of scope).
4. **`skills/spec/scripts/fixtures/`** — Rebuild samples for design-only, tech-emitted, lean-skipped, and plan-or-later roots; remove fixtures that encode the retired gate/plan shape. Reminder: Cross-cutting Validator before docs claim.
5. **`README.md`**, **`spec_docs/README.md`**, **`templates/spec-docs-readme.md`**, **`writing-style.md`**, **`analysis-checklist.md`**, **`audit.md`** — Document the new model only after fixture validate passes. Reminder: SL5/R4 (docs and helper prose); Documenting changes policy.
6. **Follow-up reminder** — Note `./scripts/update-user-spec-skill.sh` for authors on the user-skill path. Reminder: Cross-cutting User skill copy.

### Acceptance scenarios

- [x] **A3.1 — Routing reads only the root**
  - Journey: Inspect and validate a folder, step 1
  - Check: agent
  - Given Stage detection after phase 3
  - When `/spec next` or stage detection runs on a feature folder
  - Then Progress, tech state, and phase Status come from `<slug>.md` alone

- [x] **A3.2 — Validator accepts new model and rejects retired names**
  - Journey: Inspect and validate a folder, steps 2–3
  - Check: automated
  - Given updated fixtures under `skills/spec/scripts/fixtures/`
  - When validate runs on a new-model fixture and on a folder that still has retired basenames
  - Then the new-model fixture exits clean, and retired names produce a finding (no silent dual-read)

- [x] **A3.3 — Starter root does not create Tracker Phases**
  - Journey: Create and promote a standard feature or bugfix, step 2 (Linear no-op)
  - Check: agent
  - Given starter root without `## Phases` and a real `work_item` in a dry read of tracker-phases preconditions
  - When tracker-phases hook evaluates the folder
  - Then create is a no-op until `## Phases` exists

- [x] **A3.4 — Docs match the shipped skill surface**
  - Journey: Inspect and validate a folder (docs claim)
  - Check: human
  - Given README and tree README updates
  - When a person skims Infer table, templates, and README lifecycle together
  - Then filenames and implementation-phases wording agree, and archive is not claimed migrated

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/gate-and-plan-redesign/`)
- [x] New-model fixtures validate clean under `/bin/sh skills/spec/scripts/validate` on each updated fixture folder
- [x] Project docs and code-docs surfaces updated per Documenting changes
- [x] No `spec_docs/archive/` rewrite in the change set

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/Medium/High verify command | automated | Close-out command result |
| A3.2 fixture validate | automated | Close-out command results per fixture |
| A3.1, A3.3 | agent | Close-out note plus SKILL / linear-sync path refs |
| A3.4 skill surface + archive indifference | human | Person accepted 2026-12-03 (batch accept all) |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/gate-and-plan-redesign/` → exit 0 after mid-phase migration to root/design. A3.2 fixtures: design-only-ok, tech-emitted-ok, lean-skipped-ok, plan-or-later-ok, phase-id-ok → exit 0; phase-id-fail, scoped-id-fail, retired-names-fail → exit 1 with useful findings (scenario/Depends, bare cites + bare `tech.md`, retired `.gate.md`/`.spec.md`/`.plan.md`). A3.1: `skills/spec/SKILL.md` › Stage detection resolves `progress`/`tech` from `<slug>.md` alone; Phases Status on root table only. A3.3: `skills/spec/stages/linear-sync/tracker-phases.md` › Phases section required — no-op without root `## Phases` even when root exists. A3.4 + A3.1/A3.3 agent evidence accepted by person 2026-12-03 (batch accept all); human Gate A3.4 skill surface + archive indifference recorded.
- Deviations: none. Migrated this folder to progressive root + `.design.md` as part of Done (deleted `.gate.md` / `.plan.md`; kept `.tech.md`).
- Follow-ups: run `./scripts/update-user-spec-skill.sh` for authors on the user-skill path.
- Blocked: —
- Ran while awaiting: —

## Follow-ups

| Added | Found in phase | Task | Destination |
| ----- | -------------- | ---- | ----------- |
| 2026-12-03 | 3 | Remind authors to run `./scripts/update-user-spec-skill.sh` after skill edits land | Close-out Follow-ups / chat |

## Risks

- **Validator still dual-reads while stages already emit root names.** Mitigation: ship fixture and validate updates in the same phase as docs claims (phase 3); do not claim the old model is gone earlier.
- **Partial SKILL edits leave create and next disagreeing.** Mitigation: phase 1 locks create/tech emit; phase 3 finishes Stage detection; human Close on A3.4.

