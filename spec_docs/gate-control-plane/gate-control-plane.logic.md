# Gate control plane — business logic

> Created because: nine+ distinct rules and progressive gate section emit across create / tech / plan

Rules for **gate-control-plane**. [gate-control-plane.spec.md](./gate-control-plane.spec.md) owns scope, non-goals, glossary, journeys, and decisions; cite them in full form (`see D3 (gate at design)`). Do not restate those Design-owned facts here.

## TL;DR

- Ordinary create writes a gate with Design; Info + Progress keys first, Phases only with the plan
- Frontmatter holds identity, tracker ids, Progress, and per-phase Status; Present? and Phases (no Status column) stay in the body
- Older Progress-on-Design and plan-overview folders stay dual-read; epics stay gateless

## Rules

### R1 (gate at design)

**Lands in:** `skills/spec/stages/create-spec.md` › design-only and lean-packet Write · `skills/spec/SKILL.md` › Stage detection

- Ordinary feature or bugfix create MUST write `<slug>.gate.md` in the same turn as lean Design (`see D3 (gate at design)`).
- That gate MUST start from `skills/spec/templates/gate.md`.
- Stages MUST NOT infer Progress solely from a missing gate for those ordinary new folders.

> **Agent — Preserve:** Historical Progress-on-Design folders with no gate still dual-read (`see R8 (dual-read history)`). create-spec-for children still delay the gate (`see R2 (child gate delay)`).

### R2 (child gate delay)

**Lands in:** `skills/spec/stages/create-spec.md` › Create spec for an epic

- `/spec create spec for` MUST write lean Design only in that turn — no gate, plan, or tech sibling (`see D7 (child gate delay)`).
- A later turn that first writes Progress for that child MUST emit the control-plane gate shape, not the pre-change temporary Kind-copy pattern alone.

### R3 (quiet design)

**Lands in:** `skills/spec/templates/spec.md` · `skills/spec/stages/create-spec.md` › Write

- New Design MUST open on the title and TL;DR with no Kind, Epic, or Depends on header cluster (`see G2 (quiet design)`).
- New Design MUST NOT carry tracker foreign-key YAML (`work_item`, `tracker_spec_url`) or a top-of-doc Source section.
- Scope, journeys, goals, decisions, TL;DR, and Proposed solution stay on Design (`see D9 (metadata on gate)`).

> **Agent — Preserve:** Epic overviews keep their own Kind and Source patterns. Do not strip Kind from older Design files as a corpus rewrite (`see D5 (no corpus rewrite)`).

### R4 (frontmatter write home)

**Lands in:** `skills/spec/templates/gate.md` · `skills/spec/stages/create-spec.md` · `skills/spec/stages/tech-specs.md` · `skills/spec/stages/plan.md` · `skills/spec/stages/implement.md` · `skills/spec/stages/linear-sync.md` › Store

- Feature and bugfix gates MUST put Kind, epic when applicable, folder Depends on, Tracker Spec foreign keys / urls, Progress, and (once Phases exist) `phase_status` in YAML frontmatter (`see D9 (metadata on gate)`, `see D10 (frontmatter write home)`, Design Technical notes › Contracts).
- Stages MUST patch those frontmatter keys for routine Progress, phase Status, and id writes. Body markdown MUST NOT be a second write home for those fields.
- Present? MUST stay a body table. The Phases body table MUST NOT include a Status column.
- Linear routine and explicit sync for those folders MUST read Tracker Spec ids from gate frontmatter, not from Design.
- Epic folders KEEP tracker keys on `<slug>.epic.md` (`see R9 (epics gateless)`).

### R5 (progressive phases)

**Lands in:** `skills/spec/templates/gate.md` · `skills/spec/stages/create-spec.md` · `skills/spec/stages/tech-specs.md` · `skills/spec/stages/plan.md` · `skills/spec/scripts/validate`

- At Design create the gate MUST include body Info (Flow glance; Present? when applicable) and Progress frontmatter, and MUST NOT include a Phases table or `phase_status` (`see D8 (progressive gate)`).
- Tech promote MUST refresh Present? (body), Flow, and Progress (frontmatter) only — it MUST NOT invent Phases.
- Plan write (or lean packet that emits the plan in-session) MUST add or refresh the body Phases table (no Status column) and matching `phase_status` from the work split.
- Validate MUST accept missing Phases / `phase_status` when Progress is still `design` or `tech`, or when no plan file exists yet.

### R6 (status gate only)

**Lands in:** `skills/spec/stages/implement.md` · `skills/spec/stages/plan.md` · `skills/spec/stages/linear-sync/tracker-phases.md` · `skills/spec/stages/linear-sync/status.md`

- Once Phases exist, per-phase Status MUST live only in frontmatter `phase_status` (`see D6 (phase columns)`, `see D2 (status gate only)`, `see D10 (frontmatter write home)`).
- Tier, Close, Depends on, Combinable with, name, and tracker phase id MUST live in the body Phases table.
- Implement and Linear hooks MUST update `phase_status` for status changes; they MUST NOT mirror phase status onto the plan as a second source of truth.
- Packets MUST NOT become a second Tracker Phase id store; a packet MAY cite the gate Phases row.

> **Agent — Preserve:** Close, Gates, Pre-flight, and Awaiting sign-off semantics stay as today except for the status store location.

### R7 (packets on plan)

**Lands in:** `skills/spec/templates/implementation-plan.md` · `skills/spec/stages/plan.md` · `skills/spec/design-quality.md`

- The plan file MUST keep the `.plan.md` name (`see D1 (keep plan name)`).
- Each phase block MUST still carry Goal, Covers, Read first, Deliverables, Approach, scenarios, Done when, Gates, and Close-out.
- The plan MUST NOT own the progress overview table as the status source of truth (`see G3 (implementation packets)`).

### R8 (dual-read history)

**Lands in:** `skills/spec/SKILL.md` › Stage detection · `skills/spec/stages/implement.md` · `skills/spec/stages/plan.md` · `skills/spec/scripts/validate`

- Folders that still keep Progress on Design with no gate MUST remain readable and updatable until a later migration (`see D5 (no corpus rewrite)`).
- Folders that still keep the progress overview only on the plan MUST remain readable; stages MUST dual-read until those folders are touched by normal work.
- Archive corpus MUST NOT be rewritten as part of this change.
- Until stages land, this folder’s own gate MAY still use today’s body Progress line — implement migrates the skill and fixtures; do not treat that interim shape as the v1 target.

### R9 (epics gateless)

**Lands in:** `skills/spec/SKILL.md` › Kind · `skills/spec/stages/create-spec.md` › Kind: epic

- Epic folders MUST stay without a gate in v1 (`see D4 (epics gateless)`).
- Create epic, refuse-gates, and `/spec next` on an epic MUST NOT offer or emit a gate.

### R10 (gate template seed)

**Lands in:** `skills/spec/templates/gate.md` (new) · create / tech / plan Write paths

- `skills/spec/templates/gate.md` MUST be the single emit seed for new gates (`see G6 (progressive gate)`).
- Stages MUST NOT invent a second gate body shape in prose alone.

## Actors and entry points

| Entry point | User action | System response | Handled by |
| ----------- | ----------- | --------------- | ---------- |
| Create feature/bugfix | Approve Design | Design + gate (Info + Progress keys) | `stages/create-spec.md` › Write |
| Create spec for epic | Approve child Design | Child Design only; no gate | `stages/create-spec.md` › Create spec for an epic |
| Promote tech | Settle Present? | Refresh Present? body / Flow / Progress key; no Phases | `stages/tech-specs.md` |
| Promote plan | Approve plan | Add Phases table + `phase_status`; packets in `.plan.md` | `stages/plan.md` |
| Implement phase | Continue / implement | Read Phases + packet; patch `phase_status` | `stages/implement.md` |
| Linear hooks | Routine / explicit sync | FKs from gate YAML; phase id from Phases table | `stages/linear-sync.md` + hooks |
| Validate | Run validate script | Progressive Phases + quiet Design checks | `scripts/validate` |

## Workflows

### Ordinary create with gate

1. Author accepts Design shape in chat — `stages/create-spec.md` › Chat design approval
2. Create writes lean Design without routing headers or tracker YAML — `templates/spec.md` (revised)
3. Create writes the gate from `templates/gate.md` with frontmatter keys and body Info; Progress at `design` (or `plan` for lean packet); no Phases unless that write also emits the plan — `stages/create-spec.md` › Write
4. Done: folder has Design + gate; Design-stage gates have no Phases entries

### Promote, plan, and run a phase

1. Tech promote settles Present? and refreshes Flow / Progress on the gate; Phases stay absent — `stages/tech-specs.md`
2. Plan write adds or refreshes the body Phases table (no Status) and `phase_status` from the work split; packets land in `.plan.md` without status authority — `stages/plan.md`
3. Implement reads Phases + `phase_status` plus the active packet; status writes only to frontmatter — `stages/implement.md`
4. Linear hooks read Tracker Spec FKs from gate frontmatter and phase ids from the Phases table — `stages/linear-sync.md`

### Dual-read older folder

1. Stage detection finds Progress on Design with no gate, or a plan overview with no gate Phases — `SKILL.md` › Stage detection
2. Stages read and update the historical home; they MUST NOT rewrite archive as a batch — `see R8 (dual-read history)`
3. When normal work next touches that folder and emits a gate or Phases, use the new write homes going forward

## States and transitions

**In short:** Folder Progress values stay the same. Frontmatter grows Progress first; body Phases + `phase_status` appear only after a plan exists.

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| No gate (ordinary create) | Write Design | Not create-spec-for child | Gate at `design` or `plan` | Frontmatter + Info; Phases only if plan written |
| Gate `design` | Tech promote settled | Present? approved | Gate `tech` | Refresh Present? body / Flow / Progress; no Phases |
| Gate `tech` (or lean at plan) | Plan write | Plan accepted | Gate `plan` | Add Phases table + `phase_status` |
| Gate `plan` | First phase leaves Not started | Phases present | Gate `implementing` | Patch `phase_status` only |
| Missing gate + Design Progress | Any Progress write | Historical folder | Design Progress line | Do not invent a gate |
| Plan overview only | Phase status write | No gate Phases yet | Plan overview (dual-read) | Dual-read until touched |

## Conditions and error cases

| Rule | Condition | Behaviour | Handled by | User message |
| ---- | --------- | --------- | ---------- | ------------ |
| R1 (gate at design) | Ordinary create omits gate | Reject emit; write gate with Design | `stages/create-spec.md` | — |
| R2 (child gate delay) | create-spec-for asks for gate now | Refuse; Design only that turn | `stages/create-spec.md` | Child gate waits for a later turn |
| R4 (frontmatter write home) | Status or FK written only in body | Reject; patch frontmatter | stages / validate | — |
| R5 (progressive phases) | Create or tech invents Phases with no plan | Reject; omit Phases | create / tech-specs / validate | — |
| R6 (status gate only) | Status edited on plan after Phases exists | Reject mirror; write gate frontmatter only | implement / Linear status | — |
| R9 (epics gateless) | Promote / implement / plan on epic folder | Refuse gates | Stage detection | Folder is an epic |

## Interactions with existing domain

- **Folder gate** (`skills/spec/SKILL.md` › Spec docs): Today created at Tech or lean packet with body Progress; this change moves ordinary create to emit it with Design and makes frontmatter the write home.
- **Progress home** (`SKILL.md` › Progress): Stays on the gate when present (frontmatter key); historical Design Progress dual-read remains.
- **Present?** (gate body): Same token set; stays a body table; settled at tech promote or lean packet first write.
- **Plan progress overview** (`templates/implementation-plan.md`): Today the status source of truth; becomes dual-read history, then replaced by body Phases + `phase_status` for new work.
- **Linear Store** (`stages/linear-sync.md`): Tracker Spec FKs move from Design YAML to gate frontmatter for feature/bugfix; epic store path unchanged.
