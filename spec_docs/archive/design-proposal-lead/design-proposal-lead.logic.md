# Design proposal lead — business logic

> Created because: four cross-stage emit and validation rules across templates, create, tech promotion, plan, implement, audit, Linear Abstract, and `validate`

Rules for **design-proposal-lead**. [design-proposal-lead.spec.md](./design-proposal-lead.spec.md) owns scope, goals, journeys, and decisions; cite them in full form (`see G1 (proposal lead)`). Do not restate those Design-owned facts here.

## TL;DR

- New Design opens with Proposal and Out of scope, adds a designer experience block for UI changes, and drops code tables, Work split, and empty constraint rows.
- Every feature or bugfix create (standalone or epic child) writes a design-stage gate holding `## Code scope`, and downstream stages read code scope from the gate.
- Stages stay forward-only; `SKILL.md` keeps a one-sentence grace note for older untouched folders, and `validate` scopes new checks so older folders and archive stay green.

## Rules

**In short:** Four rules govern the new Design emit shape, universal gate Code scope, Work split removal, and Linear Abstract targeting, with verified landing sites across every affected skill file.

### R1 (proposal emit)

**Lands in:** `skills/spec/templates/spec.md` › top section map and body headings; `skills/spec/stages/create-spec.md` › `## Write <slug>.spec.md`, `## Create spec for an epic`, `## Self-review`; `skills/spec/writing-style.md` › `## Reader`, `## Skimming`; `skills/spec/analysis-checklist.md` › `## Readability`; `skills/spec/SKILL.md` › `## Spec docs`, `## Stage detection`

- New feature or bugfix Design MUST open with `## Proposal` (**What** and **Why** plain-language one-line bullets with no code identifiers, short prose, and optional **Who and when** bullet), followed immediately by `## Out of scope`, then `## Goals and acceptance criteria` (`see G1 (proposal lead)` and `D2 (intro in proposal)`).
- New Design MUST NOT emit `## TL;DR`, `## Proposed solution`, `## Non-goals`, or a default `### Capabilities (v1)`.
- New Design section order and optional-section rules MUST match the 14-item list in `G1 (proposal lead)`:
  - Goal `Source:` lines MUST be optional (include only when tracing to a work-item acceptance criterion or epic section).
  - `## Users and context` MAY be omitted when folded into a Proposal **Who and when** bullet.
  - UI-primary features MUST open `## User journeys` with a compact **Experience and states** block (surfaces, layout regions, default/empty/error/permission states, copy notes, and companion wireframe or design link).
  - `## Problem and current behaviour` MUST be optional for features and contain plain-language context only (no file-path table).
  - `## Constraints` MUST list only constraints that apply across all specs (no `n/a` padding rows; omit the section when none apply).
  - `## Technical notes (folded)`, when emitted, MUST be preceded by a horizontal rule and a one-line stop cue for non-technical readers.
- Creating a child spec from an epic MUST map epic `What` and `Why` into child `## Proposal`, `v1 excludes` into child `## Out of scope`, and `v1 includes` plus `Outcomes` into child `## Goals and acceptance criteria` (`skills/spec/stages/create-spec.md` › `## Create spec for an epic`).
- Epic overviews MUST keep `## TL;DR` until a later epic redesign (`see` Non-goals in `design-proposal-lead.spec.md`).

> **Agent — Preserve:** Quiet Design rules still hold (no `Kind`, `Epic`, `Depends on`, top-of-doc `Source`, `Progress`, `Depth`, `Present?`, `Doc index`, or tracker YAML on Design). **Concerns** and **Open questions** stay in their lower slots (do not add a top "needs review" callout).

### R2 (code scope home)

**Lands in:** `skills/spec/templates/gate.md` › `## Code scope` (new); `skills/spec/stages/create-spec.md` › `## Convention lookup`, `## Create spec for an epic`, `## Investigate`, `## Write <slug>.spec.md`, `## Self-review`, `## Stop`; `skills/spec/stages/tech-specs.md` › `## What to write`; `skills/spec/stages/plan.md` › top Convention lookup; `skills/spec/stages/implement.md` › `## Preconditions`; `skills/spec/stages/fill-conventions.md` › Multi-tree lookup; `skills/spec/templates/business-logic.md`, `contracts.md`, `ui.md` › author header comment; `skills/spec/stages/linear-sync.md` › `## Store`, `## Explicit sync › Epic child parent`; `skills/spec/analysis-checklist.md` › `## Conflicts — external`; `skills/spec/SKILL.md` › `## Spec docs`, `## Touched paths` (renamed `## Code scope`), `## Work items`; `skills/spec/scripts/validate` › `check_quiet_design`, `check_child_folder_links`, Proposal/Code scope checks; `skills/spec/scripts/fixtures/`

- New Design MUST NOT emit `## Touched paths`, `| Path | What it does today |`, or a code-module Root cause table. Bugfix Design keeps plain-language cause; module-level paths belong on the gate or in folded technical notes (`see D3 (code scope on gate)`).
- Every feature or bugfix create — including `/spec create spec for` an epic — MUST write `<slug>.gate.md` at `progress: design` seeded with `## Code scope` (`Path`, `Area`, `Today`, `Change`) from Investigate (`see G2 (code scope on gate)` and `D5 (child gate at create)`).
- Epic child create MUST store `epic` and `depends_on` in `<child>.gate.md` frontmatter (no temporary `epic` frontmatter on quiet Design) and MUST still stop at `progress: design` with no tech siblings and no plan.
- Create, tech promotion, plan, implement, fill-conventions, tech templates, and audit MUST read code paths from gate `## Code scope`. Code scope MUST NOT relocate author-chosen home tree selection.
- `skills/spec/scripts/validate` MUST:
  - Read child `epic` and `depends_on` from `<child>.gate.md` frontmatter (falling back to Design frontmatter only when no gate exists on an older folder).
  - Enforce the new Design bans (no `## TL;DR`, `## Proposed solution`, `## Touched paths`, `## Work split`, or `## Non-goals`) **only** when `## Proposal` or gate `## Code scope` is present, so untouched older folders and archive stay green until `/spec update` (`see D6 (defer migration)`).
  - Update active fixtures under `skills/spec/scripts/fixtures/` to cover the Proposal plus gate `## Code scope` shape.

> **Agent — Preserve:** Epics remain gateless (`<slug>.epic.md` has no gate and no Code scope). `SKILL.md` keeps a one-sentence grace note that older untouched folders remain readable until a future `/spec update` migration; do not add multi-stage dual-read branches across stages (`see D6 (defer migration)`).

### R3 (plan invents phases)

**Lands in:** `skills/spec/stages/plan.md` › `## What to write`; `skills/spec/templates/spec.md`; `skills/spec/stages/create-spec.md` › `## Analysis`, `## Write <slug>.spec.md`; `skills/spec/analysis-checklist.md` › `## Missing — docs`, `## Conflicts — internal`, `## Reviewer habits`; `skills/spec/SKILL.md` › `## Kind`; `skills/spec/templates/spec-docs-readme.md` › `## How to use`; `README.md` › `### Kind`, `### Write and iterate`; `spec_docs/README.md` › `## How to use`

- New feature Design MUST omit `## Work split`, matching bugfix Design (`see G3 (no design work split)` and `D4 (no design work split)`).
- Plan MUST invent phases from `## Goals and acceptance criteria`, `## User journeys` (or bugfix behaviour lists), and settled Concerns or Decisions — never requiring a Design Work split.
- Early delivery-slice talk MAY live in `## Notes` or `## Open questions` until plan.
- `skills/spec/analysis-checklist.md` MUST remove **Work split** requirements and **Work split vs phases** checks, keeping goal-ID **Covers** traceability.

> **Agent — Preserve:** Plan still points **Covers** at full goal IDs, and first plan write still adds gate `## Phases` and `phase_status` as today.

### R4 (abstract proposal)

**Lands in:** `skills/spec/stages/linear-sync.md` › `## Explicit sync › Asks › Issue body`; `skills/spec/stages/linear-sync/link-document.md` › `## Description › Content`, `## Description › Refresh`; `skills/spec/stages/tech-specs.md` › `## Update folder Progress`; `skills/spec/SKILL.md` › `## Infer, otherwise ask`

- For `<slug>.spec.md`, Linear **Abstract** MUST use the `#` title plus `## Proposal` (**What**, **Why**, and short prose) — not `## TL;DR` (`see G4 (abstract proposal)`).
- For `<slug>.epic.md`, Linear **Abstract** MUST continue using `## TL;DR` until a later epic redesign.
- Editing `## Proposal`, `## Out of scope`, or `## Goals and acceptance criteria` on a Linear-linked `.spec.md` MUST mark the Linear description stale and instruct the author to run `/spec linear sync`.

> **Agent — Preserve:** The canon line and the four Issue body choices (`Full`, `Abstract`, `Custom`, `Skip`) remain unchanged.

## Interactions with existing domain

- **Quiet Design** (`skills/spec/templates/spec.md`, `skills/spec/scripts/validate`): Proposal and Out of scope replace the old summary and solution sections, and removing the child-gate delay eliminates the last frontmatter exception on Design (`see D5 (child gate at create)`).
- **Gate control plane** (`skills/spec/templates/gate.md`): `## Code scope` is a new design-stage body section beside `## Source`, `## Flow`, and `## Present?`. `## Phases` and `phase_status` remain plan-or-later only.
- **Convention lookup** (`skills/spec/stages/create-spec.md` › `## Convention lookup`): Preserves home, then covering package trees, then root order; changes only the path-table source from Design Touched paths to gate `## Code scope`.
- **Deferred migration** (`spec_docs/todos.md`): Forward-only stage rules and scoped `validate` checks avoid accumulating multi-stage dual-read branches before a versioned `/spec update` command exists (`see D6 (defer migration)`).
