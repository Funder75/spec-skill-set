---
work_item: n/a
tracker_spec_url: n/a
epic: n/a
---

# Gate control plane

**Kind:** feature
**Depends on:** —

## TL;DR

- **What:** Make the folder gate the single control plane for progress and folder info, and turn the plan into implementation packets only
- **Why:** Kind, tracker links, epic pointers, Source, and phase status are noise on Design and the plan; authors and agents need one place to orient
- **v1 includes:** Gate template with progressive sections; gate at Design write with Info + Progress; Phases only when the plan exists; gate YAML frontmatter for Kind / epic / Depends on, tracker ids, Progress, and per-phase status only; Present? and Phases table stay in the body (Status column removed from the table); metadata collapse off Design onto the gate; quiet Design; plan packets without a status overview; dual-read for older folders; epics stay without a gate
- **v1 excludes:** Lead with Approach / TL;DR→Approach reorder; a Design Meta footer; rewriting archived folders; epic gates; a cross-folder status command; Approach, scenarios, or Close-out on the gate; renaming the plan file

## Source

> Chat analysis of Alternative A (full control-plane gate), plus prior gate sidecar work under `spec_docs/archive/stakeholder-first-design-gate/`. Metadata collapse taken from Cursor plan `spec_template_reorder` (Lead with Approach deferred). Settled in create: design-only packet, Approach A (keep `.plan.md` name; phase status on gate only). Later settled: gate YAML frontmatter as write home for identity, tracker ids, Progress, and per-phase Status only; Present? stays body (`see D10 (frontmatter write home)`).

## Problem and current behaviour

**In short:** Progress already moved to the gate, but identity and phase status still sit on Design and the plan. There is no gate template, so stages invent shape, and nothing stops a premature Phases table.

- **Design header noise.** Kind, Epic, and Depends on sit above the TL;DR. Tracker ids live in Design YAML. Source is a rarely edited blockquote. Stakeholders who only need scope still see routing plumbing.
- **No gate seed.** Stages paste Kind / Progress / Flow / Present? by prose. There is no `templates/gate.md`, so Info, progressive sections, and validate lack one emit contract.
- **Two status homes.** Folder Progress is on the gate. Phase status, tier, close, and phase Depends on live in the plan progress overview. Agents must open both to know where work stands.
- **Plan is a hybrid.** The same file holds the overview (order and status) and the implementation packets (goal, deliverables, approach, scenarios). That mixes planning glance with runbook detail.
- **Accepted redundancy.** Kind and epic are copied onto the gate after promote (historical Kind-redundancy copy). Design stays the temporary home before the gate exists. That was a bridge, not the end state.
- **Explicit prior bound.** Stakeholder-first Design kept phase status on the plan on purpose (historical D11 (phase status stays)). This change revisits that bound with a short gate Phases table, not a second full plan.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/SKILL.md` | Role map; Progress on gate; Kind on Design; historical Kind-redundancy copy |
| `skills/spec/stages/create-spec.md` | Design-only skips gate; lean packet creates gate at plan |
| `skills/spec/stages/tech-specs.md` | Creates or updates gate; no phase status (historical gate-only ban) |
| `skills/spec/stages/plan.md` | Progress overview on plan; Linear phase hooks |
| `skills/spec/stages/implement.md` | Reads plan overview + active phase for status |
| `skills/spec/stages/linear-sync.md` | Tracker FKs on Design or epic frontmatter |
| `skills/spec/templates/spec.md` | Kind / Epic / Depends on above TL;DR; YAML FKs; Source section |
| `skills/spec/templates/implementation-plan.md` | Progress overview + phase packets in one file |
| `skills/spec/templates/gate.md` | Missing — stages invent gate body |
| `skills/spec/scripts/validate` | Gate Progress rules; plan Close / Gates checks |
| `spec_docs/README.md` | Documents current gate and plan roles |

## Goals and acceptance criteria

### G1 (gate control plane) — The gate is the folder control plane

Source: chat Alternative A · chat frontmatter write-home

- The gate holds body Info and Progress (frontmatter), and holds a Phases overview once a plan exists.
- Selected machine fields live in gate YAML frontmatter (identity, tracker ids, Progress, per-phase Status); Present? and Phases structure stay in body Info (`see D10 (frontmatter write home)`).
- An agent or author can answer “what is this folder and where is it?” from the gate alone.
- The gate does not hold Design Approach / Proposed solution, acceptance scenarios, Done when, or Close-out.

### G2 (quiet design) — Design is stakeholder scope only

Source: chat Alternative A · Spec template reorder › metadata collapse

- New Design opens on the title and TL;DR with no Kind, Epic, or Depends on header cluster.
- New Design has no tracker foreign-key YAML and no top-of-doc Source section.
- Kind, Epic, Depends on, Source, and tracker FKs live on the gate (not a Design `## Meta` footer).
- Scope, journeys, goals, and decisions stay on Design. TL;DR and Proposed solution stay where they are in v1.

### G3 (implementation packets) — The plan is packets, not the status board

Source: chat Alternative A · Approach A

- The plan file keeps the `.plan.md` name.
- Each phase block still carries Goal, Covers, Read first, Deliverables, Approach, scenarios, Done when, Gates, and Close-out.
- The plan no longer owns the progress overview table as the status source of truth.

### G4 (single status home) — Phase status has one write home

Source: chat Approach A · chat frontmatter write-home

- Per-phase Status lives only in gate frontmatter (`phase_status`); it is removed from the body Phases table (D6 (phase columns), D10 (frontmatter write home)).
- Tier, Close, phase Depends on, Combinable with, name, and tracker phase id stay in the body Phases table once a plan exists.
- Implement and Linear hooks update frontmatter for phase Status; they do not mirror status onto the plan.
- Tracker phase ids live on the gate Phases row (or cite it); packets do not become a second FK store.

### G5 (compat dual-read) — Older folders keep working

Source: chat out-of-scope · prior Depth / Progress-on-Design posture

- Folders that still keep Progress on Design with no gate remain readable and updatable until a later migration.
- Folders that still keep the progress overview only on the plan remain readable; stages dual-read until those folders are touched by normal work.
- Archive corpus is not rewritten as part of this change.

### G6 (progressive gate) — Gate template expands by promote stage

Source: chat review · create / tech / plan stage shapes · chat frontmatter write-home

- `skills/spec/templates/gate.md` is the single emit seed for new gates.
- At Design create the gate has Info + Progress frontmatter (+ Flow body glance; Present? body as applicable) and **no** Phases table or `phase_status`.
- Tech promote refreshes Present? (body), Flow, and Progress (frontmatter) only — still no Phases.
- Plan write adds or refreshes the body Phases table (no Status column) and matching `phase_status` frontmatter from the work split; lean packet that writes plan in-session may do that in the same write.
- Validate accepts missing Phases / `phase_status` when Progress is still `design` or `tech` (or when no plan file exists yet).

## Non-goals

- Lead with Approach: dropping TL;DR, renaming Proposed solution to Approach, or reordering Design sections for churn (later — Spec template reorder remainder)
- A Design `## Meta` footer (superseded by the gate)
- Rewriting historical or archived folders to the new shape
- Adding a gate to epic folders
- Shipping a cross-folder `/spec status` command in this folder (later)
- Putting Design Approach / Proposed solution, scenarios, Done when, Gates evidence, or Close-out on the gate
- Renaming `.plan.md` to `.implementation.md`
- Adding a new tracker product beyond moving existing Linear foreign keys onto the gate
- Changing Close / Gates / Pre-flight / Awaiting sign-off ownership semantics beyond where status is stored
## Users and context

- **Primary user:** Spec author or reviewer who needs a quiet Design and a clear “where are we?” glance
- **When:** Creating a folder, promoting, planning, implementing a phase, or skimming status
- **Who may do this:** Authors using `/spec` in this repo; agents running the skill stages

## User journeys

### Create with an immediate gate

Starting point: An author creates a feature or bugfix folder (design-only or lean packet).

1. They approve Design shape in chat as today.
2. Create writes lean Design without Kind / Epic / Depends / Source headers and without tracker YAML.
3. Create also writes the gate from `templates/gate.md` with frontmatter keys and body Info (including Source), Progress at `design` (or `plan` for lean packet), Flow, and Present? as applicable — **no Phases** unless that same write also emits the plan (lean packet). create-spec-for children still skip the gate in that turn (`see D7 (child gate delay)`).
4. They review Design for scope; they open the gate only when they care about routing or progress.

End state: The folder has Design plus a gate (except a create-spec-for child, which waits). Metadata does not live on Design. Design-stage gates have no Phases entries.

Goes wrong when:

- Create still leaves Kind, Source, or tracker ids on Design — fails G2 (quiet design).
- An ordinary (non-child) create leaves the gate missing until Tech — fails G1 (gate control plane) / D3 (gate at design).
- Design-stage gate invents empty Phases entries before a plan exists — fails G6 (progressive gate).

Covers: G1 (gate control plane), G2 (quiet design), G6 (progressive gate)

### Promote, plan, and run a phase

Starting point: Design is accepted. The author promotes to tech and then to plan, or continues a lean packet into implement.

1. Tech promote updates Present? and Flow on the gate; Progress moves forward on the gate only. Phases stay absent.
2. Plan write adds or refreshes the body Phases table (no Status column) and `phase_status` frontmatter from the work split; phase packets land in `.plan.md` without a competing status overview.
3. Implement reads the Phases table plus `phase_status` and the active packet. Phase Status changes write only to frontmatter.
4. Linear routine hooks read tracker FKs from gate frontmatter and phase ids from the Phases table.

End state: Progress and phase status are visible on the gate. Packets stay the how-to-build text.

Goes wrong when:

- Status is still edited on the plan — fails G4 (single status home).
- The gate grows Design Approach / scenarios — fails G1 (gate control plane).
- Tech promote invents Phases entries with no plan — fails G6 (progressive gate).

Covers: G1 (gate control plane), G3 (implementation packets), G4 (single status home), G6 (progressive gate)

### Stakeholder accepts Design without the gate

Starting point: A non-technical reviewer opens Design only.

1. They read TL;DR, problem, goals, and journeys.
2. They do not need Kind, Source, tracker urls, or phase tables to accept scope.
3. If they ask “are we in plan yet?”, someone points them at the gate Flow / Progress.

End state: Design acceptance does not require reading the gate.

Goes wrong when:

- Routing fields return above the TL;DR — fails G2 (quiet design).

Covers: G2 (quiet design)

## Constraints

- **Preserve:** Close, Gates, Pre-flight, and Awaiting sign-off semantics stay as today except for the status store location
- **i18n:** n/a
- **Accessibility:** n/a
- **Security:** Never write secret values into the gate, Design, plan, or Linear
- **Performance:** n/a

## Notes

- **Prior D11 (phase status stays).** Stakeholder-first Design excluded moving phase status onto the sidecar. This folder revisits that with a bounded Phases table only.
- **Analysis canvas.** The chat analysis and canvas remain advisory context; this Design is binding for v1.
- **Spec template reorder split.** Metadata collapse (Kind / Epic / Depends / Source / tracker YAML off Design) lands here on the gate. Lead with Approach (drop TL;DR, rename Proposed solution, reorder sections) stays deferred on that Cursor plan.

## Concerns

- **Fat gate.** If packets leak onto the gate, the control plane stops being a glance. If left: G1 (gate control plane) fails and agents re-open the dual-doc mess.
- **Stage detection.** Inferring `design` from a missing gate must change for ordinary new folders once they always have a gate; create-spec-for children still lack a gate until a later turn (`see D7 (child gate delay)`). If left: create and `/spec next` disagree about Progress.
- **Premature Phases.** If create or tech invents Phases entries before a plan exists, agents chase empty rows. If left: G6 (progressive gate) fails.
- **Dual write homes.** If body markdown and frontmatter both claim Progress or phase status, agents diverge. If left: D10 (frontmatter write home) fails.

## Proposed solution

- **Control plane.** The gate holds identity and tracker info, folder Progress, and a phase index that appears only when a plan exists.
- **Frontmatter vs body.** Identity / tracker keys, Progress, and per-phase Status live in YAML (`see D10 (frontmatter write home)`). Present? and Phases (no Status column) stay body markdown.
- **Template and emit.** Ship `templates/gate.md` and expand it by stage (`see D8 (progressive gate)`). Ordinary create writes that gate with Design (`see D3 (gate at design)`); create-spec-for children still delay the gate (`see D7 (child gate delay)`).
- **Quiet Design.** Routing metadata collapses onto the gate (`see D9 (metadata on gate)`). Design keeps stakeholder scope only.
- **Packets.** The plan keeps the `.plan.md` name and phase packets; it drops ownership of phase status.
- **Compat.** Folded contracts pin the frontmatter and Phases column split. Stages and validate dual-read older folders. Epics stay gateless. Lead with Approach stays out of this folder.

### Capabilities (v1)

- **Gate template.** `skills/spec/templates/gate.md` seeds frontmatter keys, body Info, and progressive Phases emit (plan-or-later only).
- **Frontmatter write home.** Kind, epic, Depends on, tracker FKs / urls, Progress, and `phase_status` (when Phases exist) are YAML; stages patch those keys (D10 (frontmatter write home)). Present? stays body — not frontmatter.
- **Progressive emit.** Design → Info + Progress keys; Tech → refresh Present? / Flow / Progress; Plan → add body Phases table + `phase_status` (`see D8 (progressive gate)`).
- **Body Info.** Source, Flow, Present?, and Phases (without Status) stay readable markdown (`see D9 (metadata on gate)`).
- **Phases table.** Phase id, name, tier, close, depends, combinable, tracker phase id in the body; Status only in frontmatter (`see D6 (phase columns)`).
- **Dual-read.** Historical Progress-on-Design and plan-overview-only folders keep working without a corpus rewrite.

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/SKILL.md` | domain | Role map; gate-at-design; status home; Kind home; progressive Phases |
| `skills/spec/stages/create-spec.md` | domain | Emit gate from template with Design; strip Design metadata |
| `skills/spec/stages/tech-specs.md` | domain | Gate update rules; no Phases yet; drop historical gate-only ban |
| `skills/spec/stages/plan.md` | domain | First write of Phases on gate; packets on plan |
| `skills/spec/stages/implement.md` | domain | Patch `phase_status`; read body Phases |
| `skills/spec/stages/linear-sync.md` | domain | FK store on gate frontmatter; phase id from Phases table |
| `skills/spec/stages/linear-sync/link-document.md` | domain | Frontmatter path on gate |
| `skills/spec/stages/linear-sync/tracker-phases.md` | domain | Depends on / ids from body Phases table |
| `skills/spec/stages/linear-sync/status.md` | domain | Progress key on gate frontmatter |
| `skills/spec/templates/gate.md` | domain | New seed; YAML write home + body Info; progressive Phases |
| `skills/spec/templates/spec.md` | domain | Remove Kind / Epic / Depends / Source / FK YAML |
| `skills/spec/templates/implementation-plan.md` | domain | Packet-only; no status overview authority |
| `skills/spec/templates/spec-docs-readme.md` | domain | Document new gate / plan roles |
| `skills/spec/design-quality.md` | domain | Cite gate Phases for overview rules |
| `skills/spec/writing-style.md` | domain | Gate and plan reader notes; quiet Design skim |
| `skills/spec/scripts/validate` | domain | Gate Info / progressive Phases; Design quiet checks |
| `skills/spec/scripts/fixtures/` | domain | Fixtures for design-only gate and post-plan Phases |
| `spec_docs/README.md` | domain | Tree README role table |
| `README.md` | domain | Project overview: gate-at-design, quiet Design, packet vs status |

## Work split

1. **Gate template and Info.** Covers G1 (gate control plane), G2 (quiet design), G6 (progressive gate). Outcome: `templates/gate.md` exists with frontmatter write home; new creates write Info + Progress keys only; Design has no metadata cluster, Source section, or tracker YAML; Linear reads FKs from gate frontmatter; `design-gate-ok` fixture and README / seed wording cover the design-stage gate. Main surface: gate template, create-spec, spec template, linear-sync, validate, fixtures, README seeds.
2. **Phases index.** Covers G1 (gate control plane), G4 (single status home), G5 (compat dual-read), G6 (progressive gate). Outcome: plan first-writes body Phases (no Status) + `phase_status`; implement patches status in frontmatter only; tech never invents Phases; dual-read for older plans; `plan-gate-ok` and README dual-read notes land here. Main surface: plan, implement, tracker-phases, SKILL, fixtures, README seeds.
3. **Packet reframe.** Covers G3 (implementation packets). Outcome: plan template and stage prose describe packets only; overview ownership points at the gate; writing-style and README packet wording catch up. Main surface: implementation-plan template, plan stage, design-quality, writing-style, README seeds.

## Glossary

- **Control plane:** The gate’s job as progress plus folder info, not stakeholder Design and not implementation packets.
- **Info:** Gate body markdown only — Source, Flow, Present?, and Phases (without Status). Not frontmatter.
- **Frontmatter write home:** Gate YAML keys stages patch often — Kind / epic / Depends on, tracker ids, Progress, and `phase_status` only — so routine status writes mostly change values, not tables.
- **Metadata collapse:** Moving Kind / Epic / Depends / Source / tracker YAML off Design onto the gate (YAML for Kind / epic / Depends / tracker ids; body Info for Source) so stakeholders skip routing chrome.
- **Progressive gate:** Emitting gate sections only when that stage has facts — Phases appear with the plan, not at Design or Tech alone.
- **Phases table:** Body overview of phase order and planning columns (no Status); replaces the plan progress overview as the structural source of truth. Per-phase Status lives in frontmatter.
- **Implementation packet:** One phase’s how-to-build block in `.plan.md` (goal through Close-out).

## Technical notes (folded)

### Contracts

**In short:** Gate frontmatter holds identity, tracker ids, folder Progress, and per-phase Status only. Present? and Phases (minus Status) stay in the body. Binding for `templates/gate.md`, stages, and validate.

**Lands in:** `skills/spec/templates/gate.md` · Linear Store reads · `scripts/validate`

#### Gate frontmatter keys

| Key | Values | Required | Notes |
| --- | ------ | -------- | ----- |
| `kind` | `feature` \| `bugfix` | yes | Copied off Design; Design no longer carries Kind |
| `epic` | slug \| `n/a` | yes | Omit meaning only when key absent on historical gates; new emits use `n/a` |
| `depends_on` | path, name, or `—` | yes | Folder-level Depends on |
| `work_item` | id \| `n/a` \| `pending` | yes | Tracker Spec id; epic folders keep theirs on the epic file |
| `tracker_spec_url` | url \| `n/a` | yes | Companion to `work_item` |
| `progress` | `design` \| `tech` \| `plan` \| `implementing` \| `archived` | yes | Canonical folder Progress; Flow mirrors it |
| `phase_status` | map of phase id → status | no until plan | Omit before Phases exist; see below |

`phase_status` values match today’s phase statuses: `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`.

#### Not in frontmatter

| Concern | Home | Why |
| ------- | ---- | --- |
| Present? | Body `## Present?` table | Settled once at promote / lean packet; not a routine status patch |
| Phases columns except Status | Body `## Phases` table | Structural / planning glance; Status alone moves to `phase_status` |
| Source | Body Info | Prose provenance |
| Flow | Body checklist | Stakeholder glance; mirrors `progress` |

#### Body Phases columns (when present)

| Column | In body table? |
| ------ | -------------- |
| Phase | yes |
| Status | no — frontmatter `phase_status` only |
| Name | yes |
| Tier | yes |
| Close | yes |
| Depends on | yes |
| Combinable with | yes |
| Tracker phase | yes |

### Agent — Gate YAML sketch

Advisory shape for implement; the tables above are binding.

```yaml
---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
phase_status:
  "1": Not started
  "2": Not started
---
```

## Decisions

### D1 (keep plan name) — Keep the `.plan.md` filename

- **Date:** 2026-03-02 · **Area:** plan
- **Why:** Full Alternative A needs a packet reframe, not a rename tax across stages and Linear notes
- **Rejected:** Rename to `.implementation.md` in the same change

### D2 (status gate only) — Phase status writes only on the gate

- **Date:** 2026-03-02 · **Area:** gate
- **Why:** A mirror on the plan recreates dual-write drift after removing Kind duplication
- **Rejected:** Soft migrate with dual-written status on gate and plan

### D3 (gate at design) — Create writes the gate with Design

- **Date:** 2026-03-02 · **Area:** create
- **Why:** Info and tracker keys need a home before Tech; otherwise Design stays a temporary store
- **Rejected:** Keep infer-design from a missing gate for new folders

### D4 (epics gateless) — Epic folders stay without a gate in v1

- **Date:** 2026-03-02 · **Area:** epic
- **Why:** Epics already refuse Progress and plan; forcing a gate is out of scope
- **Rejected:** Epic control-plane gate in this folder

### D5 (no corpus rewrite) — Dual-read history; do not rewrite archive

- **Date:** 2026-03-02 · **Area:** compat
- **Why:** Same posture as historical Depth and Progress-on-Design
- **Rejected:** One-shot migration of all archived folders

### D6 (phase columns) — Gate Phases match today’s overview plus tracker phase id

- **Date:** 2026-12-02 · **Area:** gate
- **Why:** One glance must keep order, close, combinable, and Linear phase id without reopening the packet
- **Rejected:** Drop Combinable with from the gate and keep it only in packet prose
- **Note:** Body Phases table keeps those columns except Status. Status is frontmatter-only under D10 (frontmatter write home).

### D7 (child gate delay) — create-spec-for children still delay the gate

- **Date:** 2026-12-02 · **Area:** create
- **Why:** Skill one-child turn stays Design-only; Info and Progress wait for the later gate write, which then uses the new control-plane shape (carve-out from D3 (gate at design))
- **Rejected:** Write the child gate in the same create-spec-for turn so Info exists immediately

### D8 (progressive gate) — Phases appear only when a plan exists

- **Date:** 2026-12-02 · **Area:** gate
- **Why:** Implementation phases do not exist before the plan; an empty Phases table would invent work
- **Rejected:** Emit a full Phases skeleton (or placeholder rows) at Design or Tech create

### D9 (metadata on gate) — Collapse Design routing metadata onto the gate

- **Date:** 2026-12-02 · **Area:** design
- **Why:** Same quiet-Design intent as Spec template reorder Meta collapse, but the gate is already the control plane — a Design Meta footer would keep a second home
- **Homes:** Kind, epic, Depends on, and tracker FKs go to gate frontmatter (`see D10 (frontmatter write home)`). Source goes to body Info.
- **Rejected:** Design `## Meta` footer for Kind / Epic / Depends / Source while tracker FKs stay in Design YAML

### D10 (frontmatter write home) — Selected gate fields live in YAML frontmatter

- **Date:** 2026-12-02 · **Area:** gate
- **Why:** Routine status writes should mostly patch Progress and per-phase Status (plus identity / tracker keys); Present? and Phases structure stay readable body tables
- **Rejected:** Present? in frontmatter; full phase rows in frontmatter; Info body as write home for Tracker Spec ids; Status remaining as a Phases table column
