# Gate and plan redesign — technical

Technical surface for **gate-and-plan-redesign**. [gate-and-plan-redesign.design.md](./gate-and-plan-redesign.design.md) owns scope, non-goals, glossary, journeys, and decisions; cite them in full form (`see D1 (retire gate into root)`). Do not restate those Design-owned facts here.

## System footprint

| Boundary | Change | Owning slice |
| -------- | ------ | ------------ |
| Skill role map and stage routing | New filenames; root owns progress | SL1 (folder layout), SL5 (routing hooks) |
| Progressive root markdown | Starter then phases extension | SL2 (root progressive body) |
| Phase execution writes | Single table plus packets in root | SL3 (phases and implement) |
| Locked design write rules | Stop, deviate, or unlock | SL4 (locked design) |
| Linear FK and phase hooks | Store on root; phases-existence gate | SL5 (routing hooks) |
| Validator and fixtures | Root/design model; drop dual-read | SL5 (routing hooks) |
| Project and tree READMEs | Role map and lifecycle prose | SL5 (routing hooks) |

## Shared / Generalised

### Rules

#### Shared/R1 (root frontmatter keys)

**Lands in:** `skills/spec/templates/root.md` › new seed (replaces `templates/gate.md`); enforced by `skills/spec/scripts/validate`

- Feature and bugfix root files MUST use YAML frontmatter keys `kind`, `epic`, `depends_on`, `work_item`, `tracker_spec_url`, `progress`, and `tech`.
- `progress` MUST be one of `design`, `tech`, `plan`, `implementing`, `archived`.
- `tech` MUST be one of `pending`, `emitted`, `skipped`.
- Root frontmatter MUST NOT include `phase_status`.

> **Agent — Preserve:** Epic folders stay on `<slug>.epic.md` with no root file and no `progress` (see Design Out of scope).

#### Shared/R2 (progress monotonic)

**Lands in:** `skills/spec/SKILL.md` › Progress; mirrored in create, tech-specs, plan, and implement stages

- Stages MUST set `progress` only when the current value is earlier than the target in `design < tech < plan < implementing < archived`.
- Editing an earlier sibling MUST NOT move `progress` backward.
- Unlock-and-edit of locked design MUST leave `progress` unchanged (see D7 (unlock keeps progress)).

#### Shared/R3 (tech state)

**Lands in:** `skills/spec/SKILL.md` › Tech siblings; `stages/tech-specs.md`; `stages/create-spec.md` lean packet

- Create design-only MUST write `tech: pending` with no `<slug>.tech.md`.
- Tech promote emit MUST set `tech: emitted` and write `<slug>.tech.md`.
- Tech promote skip, and lean-packet create, MUST set `tech: skipped` and MUST NOT write `<slug>.tech.md`.
- Stage detection and `/spec next` MUST read `tech` from root frontmatter. They MUST NOT parse a Flow checklist for skip-tech.

#### Shared/R4 (phase status values)

**Lands in:** `skills/spec/templates/root.md` (plan-or-later fragment); `stages/implement.md` › Status transitions

- Per-phase `Status` cells MUST use only: `Not started`, `Started`, `Reviewing`, `Awaiting sign-off`, `Done`, `Deferred`, `Blocked`.
- Phase ids remain integer `N` or dotted `N.M` (`PhaseId`).

### Shapes

### `RootFrontmatter`

**Lands in:** `skills/spec/templates/root.md` — new (replaces gate frontmatter in `templates/gate.md`)

Binding field set for every feature or bugfix root file.

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| `kind` | `feature` \| `bugfix` | yes | enum | create |
| `epic` | slug or `n/a` | yes | — | create |
| `depends_on` | path, name, or `n/a` | yes | — | create |
| `work_item` | id or `n/a` | yes | — | create / Linear |
| `tracker_spec_url` | url or `n/a` | yes | — | Linear link-back |
| `progress` | enum above | yes | Shared/R2 (progress monotonic) | stages |
| `tech` | enum above | yes | Shared/R3 (tech state) | create / tech-specs |

```yaml
---
kind: feature
epic: n/a
depends_on: n/a
work_item: n/a
tracker_spec_url: n/a
progress: design
tech: pending
---
```

### State or storage

| State | Owner | Load | Refresh | Invalidate | Persisted? |
| ----- | ----- | ---- | ------- | ---------- | ---------- |
| Folder progress | `<slug>.md` frontmatter `progress` | Stage detection | Crossing a gate | Never delete the key | yes |
| Tech emit state | `<slug>.md` frontmatter `tech` | Stage detection | Tech promote or lean create | Never delete the key | yes |
| Per-phase status | `<slug>.md` `## Phases` Status column | Implement / Linear blockers | Status transitions | Row removal cancels Tracker phase | yes |

## SL1 (folder layout)

### Rules

#### SL1/R1 (emitted filenames)

**Lands in:** `skills/spec/SKILL.md` › Spec docs › role map; `templates/spec-docs-readme.md`

- Active stages MUST emit and resolve only: `<slug>.md` (root), `<slug>.design.md` (quiet design), optional `<slug>.tech.md`, optional `<slug>.wire.html`, and `<slug>.epic.md` for epics.
- Active stages MUST NOT create `<slug>.gate.md`, `<slug>.spec.md`, or `<slug>.plan.md` (see G1 (retire gate file)).
- Template seeds on disk MAY use unprefixed basenames (`root.md`, `design.md`, `tech.md`, `epic.md`). Emitted path text MUST stay slug-prefixed.
- `templates/gate.md` and `templates/implementation-plan.md` MUST be removed or replaced so create and plan cannot seed retired names.
- Rename `templates/spec.md` → `templates/design.md` (or equivalent) and point every create cite at it.

#### SL1/R2 (create emit pair)

**Lands in:** `skills/spec/stages/create-spec.md` › Write branch by Kind

- Every feature or bugfix create (standalone or epic child) MUST write `<slug>.design.md` and starter `<slug>.md` in the same turn (see G2 (progressive root file)).
- Design-only create: root at `progress: design`, `tech: pending`; no phases body; no tech file.
- Lean-packet create: root already extended with implementation phases at `progress: plan`, `tech: skipped`.
- Create-spec-for an epic child MUST stop at design-stage root (`progress: design`) with no tech file and no phases extension in that turn.

#### SL1/R3 (drop active dual read)

**Lands in:** `skills/spec/SKILL.md` › Stage detection; each stage dual-read subsection; `scripts/validate`

- Active stages and validation MUST NOT dual-read gate files, Depth, Present?, progress-on-design, or plan-overview Status as the status home (see D3 (drop legacy dual read)).
- Finding a retired basename in an active folder is a validator finding, not a silent fallback.
- Do not rewrite `spec_docs/archive/`. Do not retain dual-read for archive (see D8 (archive out of scope)).

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Active folder still has `.gate.md` / `.spec.md` / `.plan.md` | Emit validator finding; stages stop and ask rename/migrate | `scripts/validate`; stage Preconditions |
| Folder mixes root `.md` with `.gate.md` | Reject as conflicting control planes | `scripts/validate` |

## SL2 (root progressive body)

### Rules

#### SL2/R1 (starter body)

**Lands in:** `skills/spec/templates/root.md`; `stages/create-spec.md`

- Starter `<slug>.md` MUST include, after frontmatter: sibling links to Design (and Tech when emitted), `## Source`, and `## Code scope`.
- Starter body MUST NOT include `## Flow`, `## Phases`, phase packets, `## Pre-flight`, `## Design deviations`, or `## Open questions` until a later stage needs them.
- Sibling links are markdown links near the top of the body (not a second YAML map).

#### SL2/R2 (extend in place)

**Lands in:** `skills/spec/stages/plan.md` (verb: promote to implementation phases per D5 (implementation phases stage))

- Promote to implementation phases MUST extend the existing `<slug>.md` in place.
- Extension MAY add `## Pre-flight` (when needed), MUST add `## Phases`, and MUST append phase packets.
- Extension MUST NOT wipe frontmatter, sibling links, Source, or Code scope (see G2 (progressive root file)).
- After a successful extend, `progress` MUST be `plan`.
- Stage file path MAY remain `stages/plan.md`; user-facing and Infer-table wording MUST say **promote to implementation phases**.

#### SL2/R3 (no flow checklist)

**Lands in:** `skills/spec/SKILL.md`; `templates/root.md`; create / tech-specs / plan gate-update sections

- New root files MUST NOT emit `## Flow`.
- Skip-tech MUST NOT be encoded as checklist prose; use frontmatter `tech` only (see D2 (single phases table)).

### Shapes

### Starter root body (advisory sketch)

**Lands in:** `skills/spec/templates/root.md`

```markdown
# {{Feature title}}

- **Design:** [{{slug}}.design.md](./{{slug}}.design.md)
- **Tech:** n/a

## Source

> {{provenance}}

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| {{path}} | {{area}} | {{today}} | {{change}} |
```

When tech is emitted, replace the Tech line with a markdown link to `./{{slug}}.tech.md`.

### Flows or states

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| starter root | promote to implementation phases | Design accepted; tech settled or skipped | extended root | Append Pre-flight / Phases / packets; `progress: plan` |
| design-only root | tech emit | Emit bar met; author approved | root + `.tech.md` | `progress: tech`, `tech: emitted`, Tech link |
| design-only root | tech skip | Author approved skip | same files | `tech: skipped`; Progress stays `design` |

## SL3 (phases and implement)

### Rules

#### SL3/R1 (single phases table)

**Lands in:** `skills/spec/templates/root.md` plan-or-later fragment; `stages/plan.md` › Gate Phases on plan write (rename section to root Phases)

- Extended `<slug>.md` MUST have exactly one `## Phases` table.
- Columns MUST be: `Phase`, `Name`, `Status`, `Tier`, `Close`, `Depends on`, `Combinable with`, `Tracker phase` (see G3 (single phase home)).
- Stages MUST NOT emit a separate Progress overview table or frontmatter `phase_status`.

#### SL3/R2 (packet headers)

**Lands in:** `skills/spec/templates/root.md` phase-packet fragment (content from today's `templates/implementation-plan.md`); `stages/plan.md`

- Phase packets MUST keep Goal through Close-out, Done when, scenarios, Gates, and Ask-before.
- Packets MUST NOT repeat binding `Tier`, `Close`, or `Tracker phase` headers that duplicate the Phases row.
- Packets MAY keep a one-line `Tier reason` when helpful.
- Deliverables stay the binding path list; Approach stays advisory with one-line rule ID reminders.

#### SL3/R3 (implement write home)

**Lands in:** `skills/spec/stages/implement.md` › Status home / Write home

- Every phase execution edit MUST modify only `<slug>.md`: Status cells, scenario and Done-when checkboxes, Close-out, `Ran while awaiting`, Follow-ups, and Tracker phase links (see G3 (single phase home)).
- Implement MUST NOT open or patch a separate plan file for new work.
- Status transitions and review rules stay as today's implement doctrine; only the file home moves.

### Shapes

### `## Phases` row

**Lands in:** `<slug>.md` › `## Phases`

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| Phase | PhaseId | yes | `N` or `N.M` | plan stage |
| Name | short text | yes | ~10 words | plan stage |
| Status | enum | yes | Shared/R4 (phase status values) | implement |
| Tier | Low / Medium / High | yes | — | plan stage |
| Close | automated / human | yes | — | plan stage |
| Depends on | PhaseId list or `—` | yes | — | plan stage |
| Combinable with | PhaseId list or `—` | yes | — | plan stage |
| Tracker phase | id or `n/a` | yes | — | Linear hook |

### Interfaces

### `PromoteToImplementationPhases`

- **Kind:** command · **Lands in:** `skills/spec/stages/plan.md` (Infer alias: promote to implementation phases)
- **Payload:** folder path; optional thin vs multi-phase shape from Design / tech
- **Side effects:** Extends `<slug>.md`; sets `progress: plan`; may run Linear tracker-phases when `## Phases` now exists and `work_item` is real

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Phases table Status disagrees with packet-only remnants | Validator finding | `scripts/validate` › phases checks (evolve `check_gate_phases`) |
| Implement finds no `## Phases` at `progress: plan` | Stop; tell author to promote to implementation phases | `stages/implement.md` Preconditions |

## SL4 (locked design)

### Rules

#### SL4/R1 (lock after design)

**Lands in:** `skills/spec/SKILL.md`; `stages/tech-specs.md`; `stages/plan.md`; `stages/implement.md`

- Once root `progress` is `tech`, `plan`, `implementing`, or `archived`, `<slug>.design.md` is locked (see G4 (locked design baseline)).
- Routine tech promote, implementation-phases promote, implement, and archive MUST NOT silently edit locked design.
- Create and pre-lock design iteration MAY still edit `<slug>.design.md`.

#### SL4/R2 (conflict stop)

**Lands in:** `skills/spec/stages/tech-specs.md`; `stages/plan.md`; `stages/implement.md`

- When later work conflicts with locked design, the agent MUST stop and offer exactly two choices via Fixed-choice asks:
  - **Record a design deviation** — leave design unchanged; append under root `## Design deviations`.
  - **Unlock and update design** — explicit person approval; amend design; update dependent siblings in the same session; remind Linear refresh when linked.
- MUST NOT invent a third silent path.

#### SL4/R3 (design deviation record)

**Lands in:** `<slug>.md` › `## Design deviations` (create section on first use)

- Each entry MUST include date, what departed, why, and which goal, journey, or behaviour it affects (full ID forms).
- Recording a deviation MUST NOT edit `<slug>.design.md`.

#### SL4/R4 (post promotion questions)

**Lands in:** `<slug>.md` › `## Open questions`; stages that discover new questions after lock

- After design is locked, new open questions MUST be recorded under root `## Open questions`, continuing design question numbering (see D6 (post promotion questions)).
- Locked `<slug>.design.md` MUST NOT gain new Q items.
- Point at root questions with `> **Open:** Qn (short name)` from tech or packets as needed.

### Flows or states

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| unlocked design | progress leaves `design` | promote emit/skip settled or lean plan write | locked design | Design becomes read-only for routine stages |
| locked design | conflict found | — | stop in chat | Offer deviate vs unlock |
| locked design | author chooses deviate | Fixed-choice | still locked | Append `## Design deviations` entry |
| locked design | author chooses unlock | Explicit approval | editable design | Amend design + siblings; `progress` unchanged (D7 (unlock keeps progress)) |

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Stage silently patches locked design | Defect; audit Critical | `stages/audit.md`; analysis-checklist |
| Post-lock Q written into `.design.md` | Validator / audit finding | `scripts/validate`; audit |

## SL5 (routing hooks)

### Rules

#### SL5/R1 (stage detection home)

**Lands in:** `skills/spec/SKILL.md` › Stage detection; Infer table

- After epic checks, resolve Progress and tech state from `<slug>.md` alone (see G5 (consistent workflow and tracker hooks)).
- Match `<slug>.epic.md` first; epics stay gateless.
- Infer verbs: keep promote to tech specs; rename plan promote wording to **promote to implementation phases**; keep implement / archive / audit / linear sync.
- `/spec next` MUST offer implementation phases when `progress: design` and `tech: skipped`, or when `progress: tech`.

#### SL5/R2 (linear store and phases gate)

**Lands in:** `skills/spec/stages/linear-sync.md` › Store; `linear-sync/link-document.md`; `linear-sync/tracker-phases.md`; `linear-sync/status.md`

- Durable tracker FKs (`work_item`, `tracker_spec_url`) MUST live on `<slug>.md` frontmatter for feature and bugfix.
- Description sync Full / Abstract MUST mirror `<slug>.design.md` (not the root file body).
- Tracker-phase create/update MUST run only when `<slug>.md` contains `## Phases` (not merely because the root file exists).
- Replace today's "Plan file required" precondition in `tracker-phases.md` with that phases-existence check.
- Status mirror reads phase Status from the root `## Phases` table.

#### SL5/R3 (validator paths)

**Lands in:** `skills/spec/scripts/validate`

- Resolve `ROOT="${FOLDER}${SLUG}.md"` and `DESIGN="${FOLDER}${SLUG}.design.md"` instead of `GATE` / `SPEC` / `PLAN` triples for feature and bugfix.
- Evolve `check_gate_flow_tech` into a `tech` frontmatter ↔ `.tech.md` consistency check (`pending`/`skipped` ⇒ no tech file; `emitted` ⇒ tech file present).
- Evolve `check_gate_phases` to require Status in the single Phases table at plan-or-later, forbid `phase_status`, and forbid a separate plan file.
- Keep quiet-design checks on `<slug>.design.md` (no Kind / Progress / Code scope on design).
- Update fixtures under `skills/spec/scripts/fixtures/` to the root + design model; remove gate/plan dual-read fixtures that encode the retired shape.
- Archive validate is not an acceptance target (see D8 (archive out of scope)). Do not keep dual-read solely so archive paths pass.

#### SL5/R4 (docs and helper prose)

**Lands in:** `README.md`; `spec_docs/README.md`; `templates/spec-docs-readme.md`; `skills/spec/writing-style.md`; `skills/spec/analysis-checklist.md`

- Project README and tree README MUST document `.md` / `.design.md` / optional `.tech.md`, implementation-phases wording, and locked-design rules.
- Writing-style reader roles MUST describe Root, Design, and Tech (retire Gate and separate Plan readers as primary homes).
- Analysis-checklist MUST check root Phases consistency, locked-design silence, and absence of retired filenames on active folders.

### Interfaces

### `ValidateFolder`

- **Kind:** command · **Lands in:** `skills/spec/scripts/validate`
- **Payload:** folder path (`validate <folder>`)
- **Side effects:** Prints findings; exit `0` clean, non-zero on findings, `2` on launch errors

### Cross-cutting boundaries and rollout

- **Skill surface consistency.** SKILL Infer table, stage Preconditions, and templates MUST agree on filenames in one change set · **Maps to:** Pre-flight / human Close
- **Validator before docs claim.** Fixture and validate updates MUST pass on a sample new-model folder before README claims the old model is gone · **Maps to:** Gates (`/bin/sh skills/spec/scripts/validate …`)
- **Linear no-op at design.** Starter root without `## Phases` MUST NOT create Tracker Phases · **Maps to:** automated check / audit
- **No corpus rewrite.** Do not migrate `spec_docs/archive/` or invent `/spec update` in this feature · **Maps to:** human Close
- **User skill copy.** After skill edits land, remind authors to run `./scripts/update-user-spec-skill.sh` when they use the user-skill path · **Maps to:** Follow-ups
