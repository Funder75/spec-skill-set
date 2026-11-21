# Workflow template review — business logic

> Created because: multi-step investigation workflow with distinct citation, audience, backlog, and no-skill-edit rules

Rules for **workflow-template-review**. [workflow-template-review.spec.md](./workflow-template-review.spec.md) owns scope, non-goals, glossary, and decisions; cite them in full form (`see D2 (investigation only)`).

## TL;DR

- Investigation outputs live in this logic doc; Design stays the accepted baseline after promote.
- Findings need path citations; this folder never edits `skills/spec`.
- End state is an ordered change backlog for follow-up specs only.

## Flow

**In short:** Visible start-to-finish checklist for this folder (see D8 (flow at tech create)). Update the checkmarks when a gate or work-split step completes.

- [x] **Design** — Scope, goals, and decisions accepted (`Progress: design` → tech).
- [x] **Tech** — Logic emitted; contracts and UI marked not needed (`Progress: tech`).
- [x] **Plan** — Phases for corpus, proposals, backlog, and todos cleanup (`Progress: plan`).
- [x] **Corpus synthesis** — Cited findings written under Findings.
- [x] **Design recommendation** — Stakeholder Design shape under D4 (audience by gate), D5 (wireframes optional), D9 (design readonly after promote).
- [x] **Tech recommendation** — Less re-read, emit flags, agent notes, diff-only.
- [x] **Implementation recommendation** — AI-facing plan under D7 (plan code closeness).
- [x] **Change backlog** — Ordered follow-up specs/tasks; no skill edits here.
- [x] **Todos cleanup** — Absorbed lines removed from `spec_docs/todos.md`.
- [x] **Archive** — Folder moved when every phase is Done or Deferred.

## Rules

### R1 (no skill edits)

**Lands in:** this folder's implement phases · Non-goals in the design overview

- Implement phases in this folder MUST NOT edit files under `skills/spec/`.
- Skill, template, and stage changes MUST appear only as backlog rows for follow-up specs (see D2 (investigation only), G8 (corpus backlog)).

> **Preserve:** Read-only inspection of `skills/spec/` for citations stays allowed.

### R2 (design baseline)

**Lands in:** [workflow-template-review.spec.md](./workflow-template-review.spec.md)

- After Tech promote, the design overview MUST stay the accepted human baseline (see D9 (design readonly after promote)).
- Investigation deliverables MUST be written in this logic file, not by rewriting Design scope, goals, or journeys as a second live surface.
- Allowed design-overview edits: doc index, `Progress`, open questions, and corrections the author explicitly requests.

### R3 (cited findings)

**Lands in:** this file › Findings

- Every finding MUST cite at least one concrete path (archive file, template, stage, or external `spec_docs` path when readable).
- Findings MUST cover redundancy, flow pain, audience mix, and UI timing across the named corpus (see G8 (corpus backlog)).
- When an external project path is not readable from this checkout, the finding MUST say `unavailable` and MUST NOT invent citations.
- Prior skill archives (`reduce-spec-bloat`, `fewer-human-stops`) MUST be named when a recommendation would otherwise repeat them without saying what is still missing.

### R4 (gate audiences)

**Lands in:** this file › Design recommendation · Tech recommendation · Implementation recommendation

- Design recommendation MUST target non-technical readers first (see G1 (stakeholder design), D4 (audience by gate)).
- When the work has a UI, Design recommendation MUST place layout intent and optional wireframes in the Design gate (see G2 (ui pre-tech), D5 (wireframes optional)).
- Tech recommendation MUST show both human and agent surfaces, and MUST limit UI content to tech-only detail after Design.
- Implementation recommendation MUST be mainly agent-facing (see G7 (ai implementation), D4 (audience by gate)).

### R5 (emit and change)

**Lands in:** this file › Tech recommendation

- Tech recommendation MUST treat Doc index `Present?` as the sibling contract and MUST recommend dropping the Depth line (see D6 (emit at promote), D10 (emit flags)).
- Default change awareness MUST be reading the diff only (see G4 (less reread), D11 (diff only)).
- Agent notes MUST use short callouts for brief notes and dedicated agent subsections for heavy nested tables or fences (see D12 (agent note shape)).

### R6 (plan closeness)

**Lands in:** this file › Implementation recommendation

- The recommended Implementation artifact MUST use land-in paths and ordered steps.
- Short code sketches are allowed. Large code blocks MUST NOT appear.
- Detail MUST stay below the Superpowers ceiling (see D7 (plan code closeness), G7 (ai implementation)).

### R7 (ordered backlog)

**Lands in:** this file › Change backlog

- The backlog MUST be an ordered list of follow-up specs or tasks with depends-on hints.
- A backlog row MUST NOT schedule skill edits inside this folder's phases.
- Tracker rewrite, `/spec status`, converge / as-built, and mono-repo interview items MAY appear only as backlog-only rows when a finding warrants them (see Non-goals).

### R8 (todos absorb)

**Lands in:** `spec_docs/todos.md`

- When Findings and recommendations absorb the loose lines for stakeholder-readable specs and integrated wireframes, those lines MUST be removed from `spec_docs/todos.md` (see Notes in the design overview).
- Other todos lines MUST NOT be deleted unless a finding explicitly absorbs them.

## Deliverable shapes

**In short:** Binding shapes for sections implement fills in this file. Paths are advisory; fields are binding.

### Finding

| Field | Required | Rule |
| ----- | -------- | ---- |
| Title | yes | Short plain-language name |
| Pattern | yes | redundancy / flow / audience / ui-timing |
| Evidence | yes | One or more cited paths |
| Implication | yes | What should change, or backlog only |
| Related | no | Goal or decision id in full form |

### Recommendation section

| Field | Required | Rule |
| ----- | -------- | ---- |
| Audience | yes | Who owns the gate under D4 (audience by gate) |
| Shape | yes | What the artifact contains at that gate |
| Friction | yes | What today's path does wrong |
| Backlog hooks | yes | Which follow-up rows implement it |

### Backlog row

| Field | Required | Rule |
| ----- | -------- | ---- |
| Order | yes | Integer; lower runs first |
| Kind | yes | `spec` or `task` |
| Name | yes | Slug hint or task title |
| Depends on | yes | `—` or earlier row names |
| Touches | yes | Skill paths or docs to change later |

## Actors and entry points

| Entry point | User action | System response | Handled by |
| ----------- | ----------- | --------------- | ---------- |
| Maintain investigation | Open this folder | Read Design baseline; edit this file | Author / agent |
| Corpus pass | Read archives and templates | Append Findings with citations | This file › Findings |
| Stakeholder review | Read Design recommendation | Accept or flag gaps as Q/D on design overview | Design recommendation |
| Publish backlog | Finish ordered rows | Ready for `/spec create` follow-ups | Change backlog |
| Todos cleanup | Absorbed ideas landed | Remove matching lines | `spec_docs/todos.md` |

## Workflows

### Run the investigation

1. Read the design overview for scope and decisions — [workflow-template-review.spec.md](./workflow-template-review.spec.md).
2. Read reference archives and templates listed in Touched paths — R3 (cited findings).
3. Write Findings in this file — Findings section.
4. Draft Design, Tech, and Implementation recommendations — R4 (gate audiences), R5 (emit and change), R6 (plan closeness).
5. Publish the ordered Change backlog — R7 (ordered backlog).
6. Remove absorbed lines from `spec_docs/todos.md` — R8 (todos absorb).
7. Update Flow checkmarks as each step completes — Flow.

Goes wrong when:

- A finding has no path citation — reject under R3 (cited findings).
- A phase edits `skills/spec/` — reject under R1 (no skill edits).

### Stakeholder reviews proposed Design shape

1. Reviewer receives Design recommendation only — not the full plan machinery.
2. They judge scope, journeys, and UI/wireframe placement before Tech — R4 (gate audiences).
3. Gaps become Decisions or Open questions on the design overview — R2 (design baseline).

Goes wrong when:

- The proposal leads with agent scaffolding — fails G1 (stakeholder design).
- UI is deferred entirely to Tech — fails G2 (ui pre-tech).

## Conditions and error cases

| Rule | Condition | Behaviour | Handled by | User message |
| ---- | --------- | --------- | ---------- | ------------ |
| R3 (cited findings) | Finding lacks a path | Reject / rewrite | Findings author | — |
| R3 (cited findings) | External corpus unreadable | Mark `unavailable` | Findings author | — |
| R1 (no skill edits) | Phase would edit `skills/spec/` | Stop; move to backlog | Implement Close-out | — |
| R7 (ordered backlog) | Row schedules skill edit here | Reject row | Change backlog | — |

## Findings

**In short:** The corpus shows four backlog-worthy gaps. Process copies drift, phase packets stay heavy, audiences share one surface, and UI detail lands at inconsistent gates.

### Copied process guides drift

- **Title:** Copied process guides drift
- **Pattern:** redundancy
- **Evidence:**
  - `skills/spec/templates/spec-docs-readme.md`
  - `/Users/dan/Documents/smart-home/spec_docs/README.md`
  - `/Users/dan/Documents/combat-system-app/spec_docs/README.md`
  - `/Users/dafc/Work/enity/services/ems-frontend/spec_docs/README.md`
  - `/Users/dafc/Work/enity/services/lumen/spec_docs/README.md`
- **Implication:** Project copies repeat the workflow and status vocabulary, then age separately. Backlog work should reduce copied process text or make drift visible.
- **Related:** G8 (corpus backlog)

### Phase packets still repeat context

- **Title:** Phase packets still repeat context
- **Pattern:** flow
- **Evidence:**
  - `spec_docs/archive/reduce-spec-bloat/reduce-spec-bloat.spec.md`
  - `spec_docs/archive/fewer-human-stops/fewer-human-stops.epic.md`
  - `skills/spec/templates/implementation-plan.md`
  - `skills/spec/stages/implement.md`
  - `/Users/dan/Documents/smart-home/spec_docs/tv-return-home/tv-return-home.plan.md`
  - `/Users/dan/Documents/combat-system-app/spec_docs/archive/timeline-redo/timeline-redo.plan.md`
  - `/Users/dafc/Work/enity/services/ems-frontend/spec_docs/archive/iframe-browser-title/iframe-browser-title.plan.md`
- **Implication:** `reduce-spec-bloat` shortened Lite review, and `fewer-human-stops` improved waiting and sign-off. The remaining backlog gap is repeated phase context and growing Close-out text, not those solved gates.
- **Related:** G8 (corpus backlog)

### One document serves unlike readers

- **Title:** One document serves unlike readers
- **Pattern:** audience
- **Evidence:**
  - `skills/spec/templates/spec.md`
  - `spec_docs/archive/reduce-spec-bloat/reduce-spec-bloat.spec.md`
  - `/Users/dan/Documents/smart-home/spec_docs/tv-return-home/tv-return-home.spec.md`
  - `/Users/dan/Documents/combat-system-app/spec_docs/archive/timeline-redo/timeline-redo.spec.md`
  - `/Users/dafc/Work/enity/services/ems-frontend/spec_docs/energy-model-exclude-restore/energy-model-exclude-restore.spec.md`
  - `/Users/dafc/Work/enity/services/lumen/spec_docs/razor-migration/razor-migration.epic.md`
- **Implication:** Stakeholder scope and journeys share a surface with IDs, doc routing, touched paths, and work decomposition. Backlog work should provide a clear stakeholder skim without creating a second source of truth.
- **Related:** G8 (corpus backlog)

### UI detail lands at different gates

- **Title:** UI detail lands at different gates
- **Pattern:** ui-timing
- **Evidence:**
  - `skills/spec/templates/spec.md`
  - `skills/spec/templates/ui.md`
  - `skills/spec/stages/create-spec.md`
  - `skills/spec/stages/tech-specs.md`
  - `/Users/dan/Documents/smart-home/spec_docs/tv-return-home/tv-return-home.ui.md`
  - `/Users/dan/Documents/combat-system-app/spec_docs/archive/timeline-redo/timeline-redo.spec.md`
  - `/Users/dafc/Work/enity/services/ems-frontend/spec_docs/energy-model-exclude-restore/energy-model-exclude-restore.spec.md`
  - `/Users/dafc/Work/enity/services/lumen/spec_docs/razor-migration/razor-migration.epic.md`
- **Implication:** UI intent ranges from design-stage screen depth to folded detail or a later UI sibling. Backlog work should make stakeholder-visible UI decisions early and reserve component detail for technical promotion.
- **Related:** G8 (corpus backlog)

## Design recommendation

- **Audience:** Non-technical stakeholders lead this gate under D4 (audience by gate). They judge scope, journeys, UI intent, and visible workflow before Tech.
- **Shape:** Provide a short stakeholder skim of scope and journeys. For UI work, include layout intent and optional wireframes under D5 (wireframes optional). When Tech is created, generate a small stakeholder-readable flow diagram or checklist under D8 (flow at tech create). After promotion, Design remains the accepted, fairly readonly baseline under D9 (design readonly after promote).
- **Friction:** One document currently mixes stakeholder decisions with agent routing. UI intent also arrives at inconsistent gates, obscuring review and flow.
- **Backlog hooks:** `Stakeholder-first Design gate`, `Optional Design wireframes`, and `Generated Tech-creation flow`.

## Tech recommendation

- **Audience:** Humans and agents share this gate under D4 (audience by gate). Stakeholders should not need it to understand the approved Design.
- **Shape:** Hold technical decisions, constraints, and technical UI detail after Design. Show sibling emission with Doc index `Present?`; drop Depth under D10 (emit flags).
- **Friction:** Re-reading repeated context hides changes. Default to diff-only awareness under D11 (diff only), preserving Design as the stable stakeholder view.
- **Backlog hooks:** `Technical promotion contract`, `Diff-only Tech updates`, and `Tiered agent notes`. Brief notes use callouts; nested tables or fences use agent subsections.

## Implementation recommendation

- **Audience:** Agents are the primary readers under D4 (audience by gate). Humans can skim execution order and intended landing points.
- **Shape:** Require land-in paths and ordered steps under D7 (plan code closeness). Allow short sketches, forbid large code blocks, and stay below Superpowers detail.
- **Friction:** Repeated phase context increases re-reading, while code-heavy plans duplicate implementation and become stale before agents execute them.
- **Backlog hooks:** `Code-close Implementation plan` and `Lean phase handoff`.

## Change backlog

**In short:** Ordered follow-up work from the gate recommendations. Rows are specs or tasks for later folders. This folder never edits `skills/spec`.

### 1 — Stakeholder-first Design gate

- **Order:** 1
- **Kind:** spec
- **Name:** Stakeholder-first Design gate
- **Depends on:** —
- **Touches:** `skills/spec/templates/spec.md`, `skills/spec/stages/create-spec.md`, `skills/spec/writing-style.md`

### 2 — Optional Design wireframes

- **Order:** 2
- **Kind:** spec
- **Name:** Optional Design wireframes
- **Depends on:** Stakeholder-first Design gate
- **Touches:** `skills/spec/templates/spec.md`, `skills/spec/stages/create-spec.md`, `skills/spec/templates/ui.md`

### 3 — Technical promotion contract

- **Order:** 3
- **Kind:** spec
- **Name:** Technical promotion contract
- **Depends on:** Stakeholder-first Design gate
- **Touches:** `skills/spec/stages/tech-specs.md`, `skills/spec/templates/spec.md`, Doc index Present? guidance

### 4 — Generated Tech-creation flow

- **Order:** 4
- **Kind:** spec
- **Name:** Generated Tech-creation flow
- **Depends on:** Technical promotion contract
- **Touches:** `skills/spec/stages/tech-specs.md`, Flow checklist generation

### 5 — Diff-only Tech updates

- **Order:** 5
- **Kind:** spec
- **Name:** Diff-only Tech updates
- **Depends on:** Technical promotion contract
- **Touches:** `skills/spec/stages/tech-specs.md`, `skills/spec/writing-style.md`

### 6 — Tiered agent notes

- **Order:** 6
- **Kind:** spec
- **Name:** Tiered agent notes
- **Depends on:** Technical promotion contract
- **Touches:** `skills/spec/templates/business-logic.md`, `skills/spec/templates/contracts.md`, `skills/spec/writing-style.md`

### 7 — Code-close Implementation plan

- **Order:** 7
- **Kind:** spec
- **Name:** Code-close Implementation plan
- **Depends on:** Technical promotion contract
- **Touches:** `skills/spec/templates/implementation-plan.md`, `skills/spec/stages/plan.md`

### 8 — Lean phase handoff

- **Order:** 8
- **Kind:** spec
- **Name:** Lean phase handoff
- **Depends on:** Code-close Implementation plan
- **Touches:** `skills/spec/stages/implement.md`, `skills/spec/templates/implementation-plan.md`

## Interactions with existing domain

- **Reduce spec bloat** (`spec_docs/archive/reduce-spec-bloat/`): Lite skim and sibling emit bar already shipped. Recommendations MUST say what is still missing for stakeholder Design and less re-reading.
- **Fewer human stops** (`spec_docs/archive/fewer-human-stops/`): Implement-time human stops improved. Recommendations MUST not restate that work as new without naming the remaining gap.
- **Spec templates** (`skills/spec/templates/`, `skills/spec/stages/`): Read-only sources for friction and backlog `Touches` fields. Edits wait for follow-up specs (R1 (no skill edits)).
- **Loose todos** (`spec_docs/todos.md`): Stakeholder-readable and wireframe lines are absorbed by G1 (stakeholder design) and G2 (ui pre-tech); remove under R8 (todos absorb).
