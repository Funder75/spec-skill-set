# Stakeholder-first Design gate — implementation plan

Phases for [stakeholder-first-design-gate.spec.md](./stakeholder-first-design-gate.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

Two phases — create-time lean Design (work split items 1–2), then promote/routing/validate (item 3). Split so create emit can verify before stage detection and Progress writers change.

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Done | Lean Design emit | Medium | automated | — | — |
| **2** | Done | Gate promote and routing | High | automated | 1 | — |

## Phase 1 — Lean Design emit

**Tracker phase:** n/a

**Goal:** Create emits stakeholder-lean Design (and optional epic layout note) with writing style aimed at non-technicals; simple wires allowed; no pre-Tech gate file.

**Covers:** G1 (stakeholder accept), G2 (create emit), G3 (wire placement), G4 (writing audience), R1 (no gate lines), R2 (no pre-tech gate), R6 (simple wires allowed), R7 (companions by reference), R8 (design reader), R9 (epic layout note)

**Read first:**

- [stakeholder-first-design-gate.logic.md › R1 (no gate lines)](./stakeholder-first-design-gate.logic.md#r1-no-gate-lines)
- [stakeholder-first-design-gate.logic.md › R2 (no pre-tech gate)](./stakeholder-first-design-gate.logic.md#r2-no-pre-tech-gate)
- [stakeholder-first-design-gate.logic.md › R6 (simple wires allowed)](./stakeholder-first-design-gate.logic.md#r6-simple-wires-allowed)
- [stakeholder-first-design-gate.logic.md › R7 (companions by reference)](./stakeholder-first-design-gate.logic.md#r7-companions-by-reference)
- [stakeholder-first-design-gate.logic.md › R8 (design reader)](./stakeholder-first-design-gate.logic.md#r8-design-reader)
- [stakeholder-first-design-gate.logic.md › R9 (epic layout note)](./stakeholder-first-design-gate.logic.md#r9-epic-layout-note)
- [stakeholder-first-design-gate.plan.md › D15 (lite gate at plan)](./stakeholder-first-design-gate.plan.md#d15-lite-gate-at-plan)

**Tier:** Medium — local design within known template/stage patterns; many coupled emit rules

**Close:** automated

**Not in this phase:** `<slug>.gate.md` creation for standard/full Tech promote; SKILL stage detection rewrite; validate lean/gate rules; Progress writers on plan/implement; project README Progress-location updates

**Deliverables:**

- `skills/spec/templates/spec.md` — extend: stakeholder section order; Kind and epic as body lines; drop Progress, Depth, and Doc index from the Design seed
- `skills/spec/templates/epic.md` — extend: optional short layout / simple wire / companion ref when UI-shaped
- `skills/spec/writing-style.md` — extend: Design primary reader = non-technical; developers secondary
- `skills/spec/stages/create-spec.md` — extend: lean emit; reverse “no wireframes in Design” for simple wires; companions by reference only; no gate before first Progress write; lite writes gate when setting Progress to `plan` (D15 (lite gate at plan))

**Approach** (advisory):

1. Reshape `skills/spec/templates/spec.md` so TL;DR / problem / goals / journeys / UI intent lead. Keep `**Kind:**` and a plain epic body line. Remove seed lines for Progress, Depth, and Doc index.
2. Update `skills/spec/writing-style.md` › Reader so Design text targets PM / designer / product owner first.
3. In `skills/spec/stages/create-spec.md` › Write / MUST NOT: allow optional simple wires in Design; keep Chalk/image/Figma as companion offer + Design reference only; do not write `<slug>.gate.md` on standard/full create.
4. Depth round still runs for routing (lite vs standard/full). Do not write Depth onto Design. For lite, when create sets Progress to `plan`, write `<slug>.gate.md` with Kind, epic (when applicable), Depth, and `**Progress:** plan` (D15 (lite gate at plan)).
5. Epic template: optional advisory layout note only when UI-shaped (R9 (epic layout note)).

### Acceptance scenarios

- [x] **A1.1 — Stakeholder skim has no gate scaffolding**
  - Journey: Accept Design without Tech, step 2
  - Check: agent
  - Given the Design template seed after this phase
  - When a reviewer opens the emitted Design body order
  - Then TL;DR, problem, goals, journeys, and UI intent lead, and Progress, Depth, and Doc index are absent from Design

- [x] **A1.2 — Kind and epic are plain Design body text**
  - Journey: Author creates Design with optional wire, step 1
  - Check: agent
  - Given create guidance and the Design template
  - When create writes a feature or epic-child Design
  - Then Kind (and epic link when applicable) appear as plain body text, not as the primary gate block

- [x] **A1.3 — Design writing style is non-technical first**
  - Journey: Accept Design without Tech, step 1
  - Check: agent
  - Given `skills/spec/writing-style.md` after this phase
  - When an author follows Design guidance
  - Then the primary reader is a PM, designer, or product owner, with developers secondary

- [x] **A1.4 — Simple wires allowed; companions by reference; no pre-Progress gate**
  - Journey: Author creates Design with optional wire, steps 2–3
  - Check: agent
  - Given create-spec wire rules after this phase
  - When the work is UI-shaped
  - Then simple ASCII/markdown wires may sit inline in Design, Chalk/image/Figma stay companions Design only refers to, and create does not write `<slug>.gate.md` before the first Progress write

- [x] **A1.5 — Lite create writes gate at Progress plan**
  - Journey: — (D15 (lite gate at plan))
  - Check: agent
  - Given Depth lite create that writes the thin plan
  - When create sets Progress to `plan`
  - Then `<slug>.gate.md` exists with Kind, Depth, and `**Progress:** plan`, and Design still has no Progress or Depth lines

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/stakeholder-first-design-gate/` from repo root)
- [x] Create-spec no longer forbids simple wires in Design; companion paste into Design remains forbidden
- [x] Design template seed has no Progress, Depth, or Doc index lines

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/Medium validate on this folder | automated | Close-out command result |
| A1.1–A1.5 | agent | Close-out note + cited paths / excerpts |

**Ask-before:** —

### Close-out

- Verified:
  - **Validate (automated):** pass — `/bin/sh skills/spec/scripts/validate spec_docs/stakeholder-first-design-gate/` exit 0 (empty findings).
  - **A1.1:** `skills/spec/templates/spec.md` seed opens with Kind/Epic then TL;DR; no Progress, Depth, or Doc index seed lines; Simple wire / Screen depth sit with journeys.
  - **A1.2:** Template body `**Kind:**` / `**Epic:**`; create-spec Write sets Kind (and Epic when child) as plain body text, not a gate block.
  - **A1.3:** `skills/spec/writing-style.md` › Reader — Design primary = PM/designer/product owner; developers secondary.
  - **A1.4:** create-spec UI-primary `MAY` simple ASCII/markdown wires (R6 (simple wires allowed)); `MUST NOT` paste Chalk/image/Figma (R7 (companions by reference)); standard/full MUST NOT write gate before first Progress (R2 (no pre-tech gate)).
  - **A1.5:** create-spec Lite step 4 writes `<slug>.gate.md` with Kind, epic when applicable, Depth, `**Progress:** plan` (D15 (lite gate at plan)); Design stays Progress/Depth-free.
- Deviations: none
- Follow-ups: Phase 2 — gate promote, stage detection, validate lean/gate rules, Progress writers, project README Progress home
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Gate promote and routing

**Tracker phase:** n/a

**Goal:** Tech promote creates `<slug>.gate.md`; stages infer design until then and read Progress from the gate after; validate and Progress writers match; project docs name the new Progress home.

**Covers:** G2 (create emit), R3 (promote creates gate), R4 (infer design), R5 (design readonly gate), R10 (validate lean gate)

**Read first:**

- [stakeholder-first-design-gate.logic.md › R3 (promote creates gate)](./stakeholder-first-design-gate.logic.md#r3-promote-creates-gate)
- [stakeholder-first-design-gate.logic.md › R4 (infer design)](./stakeholder-first-design-gate.logic.md#r4-infer-design)
- [stakeholder-first-design-gate.logic.md › R5 (design readonly gate)](./stakeholder-first-design-gate.logic.md#r5-design-readonly-gate)
- [stakeholder-first-design-gate.logic.md › R10 (validate lean gate)](./stakeholder-first-design-gate.logic.md#r10-validate-lean-gate)
- [stakeholder-first-design-gate.logic.md › Workflows › Create lean Design, then promote gate](./stakeholder-first-design-gate.logic.md#create-lean-design-then-promote-gate)
- [stakeholder-first-design-gate.spec.md › Technical notes › Contracts](./stakeholder-first-design-gate.spec.md#contracts)

**Tier:** High — folder-gate contract many stages rely on; dual-shape compatibility with historical Progress-on-Design folders

**Close:** automated

**Not in this phase:** Rewriting historical corpus folders; Depth removal (S4 (promotion contract)); Doc index / Present? on the gate; plan template lean; tech sibling portfolio

**Deliverables:**

- `skills/spec/stages/tech-specs.md` — extend: on first Tech promote, create `<slug>.gate.md` with Kind, epic when applicable, `**Progress:** tech`, Depth; do not write Progress/Depth/Doc index back into Design; omit Doc index / Present? on the gate
- `skills/spec/SKILL.md` — extend: skill filename role map adds gate; Stage detection infers design when Design exists and gate absent; after gate exists, read Progress from the gate; epic match unchanged
- `skills/spec/stages/plan.md` — extend: Progress updates target the gate when present
- `skills/spec/stages/implement.md` — extend: Progress updates (including archive) target the gate when present
- `skills/spec/scripts/validate` — extend: lean Design without Progress when no gate; require Progress on gate when gate exists; reject Progress/Depth on Design under new rules; keep compatibility path for historical Progress-on-Design folders; no phase status or Present? required on gate
- `README.md` — extend: Progress / gate location per Documenting changes
- `spec_docs/README.md` — extend: Progress lives on `<slug>.gate.md` after first Progress write; Design stays lean
- `skills/spec/templates/spec-docs-readme.md` — extend: same Progress / gate wording as project README seed

**Approach** (advisory):

1. In `tech-specs.md` › Update: if Design exists and gate is missing, create `<slug>.gate.md` with the four field lines from Technical notes › Contracts. Copy Kind/epic from Design; set Progress `tech` and Depth from the settled create value. Leave Design unchanged for gate fields.
2. In `SKILL.md` › Stage detection: prefer epic match; else if Design exists and gate missing → design; else read Progress from gate. Keep a compatibility branch for folders that still have Progress on Design and no gate.
3. Point plan and implement Progress writers at the gate when it exists; do not rewrite Design for Progress.
4. Teach validate the lean + gate rules (R10 (validate lean gate)) without requiring Present? or phase status on the gate.
5. Update project docs that still say Progress lives only on Design.

**Do:**

```text
# gate body shape (promote or lite first Progress)
**Kind:** feature
**Progress:** tech
**Depth:** standard
# epic plain line when applicable
```

**Do not:** Put Doc index / Present? or phase status on the gate; write Progress back into Design after the gate exists.

### Acceptance scenarios

- [x] **A2.1 — Tech promote creates the gate**
  - Journey: Author creates Design with optional wire, end state → promote
  - Check: agent
  - Given a folder with lean Design and no gate
  - When Tech promote runs
  - Then `<slug>.gate.md` appears with Kind, epic when applicable, Progress `tech`, and Depth, and Design is unchanged for those gate fields

- [x] **A2.2 — Missing gate means design**
  - Journey: Author creates Design with optional wire, step 3
  - Check: agent
  - Given Design exists and `<slug>.gate.md` does not
  - When stage detection or `/spec next` runs
  - Then the folder is treated as Progress `design` and promote-to-tech is the next offer for standard/full

- [x] **A2.3 — Later Progress writes the gate only**
  - Journey: —
  - Check: agent
  - Given a folder that already has `<slug>.gate.md`
  - When plan or implement advances Progress
  - Then only the gate Progress line changes, and Design is not rewritten for Progress, Depth, or Doc index

- [x] **A2.4 — Validate accepts lean Design and gated Progress**
  - Journey: —
  - Check: automated
  - Given validate after this phase
  - When run on a lean Design folder without a gate, and on a folder with a gate
  - Then missing Design Progress is accepted without a gate; gate Progress is required when the gate exists; Progress or Depth on Design under new rules is a defect; historical Progress-on-Design folders still have a compatibility path

- [x] **A2.5 — Project docs name the gate as Progress home**
  - Journey: —
  - Check: agent
  - Given Documenting changes policy
  - When README and spec-docs README seeds are read after this phase
  - Then they describe lean Design and Progress on `<slug>.gate.md` after the first Progress write

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/stakeholder-first-design-gate/` from repo root)
- [x] Project docs / other markdown updated per Documenting changes
- [x] Stage detection and Progress writers no longer require Progress on Design for new emits
- [x] Historical Progress-on-Design compatibility path is named in validate or SKILL (not a corpus rewrite)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| High validate on this folder | automated | Close-out command result |
| A2.1–A2.3, A2.5 | agent | Close-out note + cited paths / excerpts |
| A2.4 | automated | Close-out validate result (lean + gated fixtures or equivalent) |

**Ask-before:** —

### Close-out

- Verified:
  - **Validate (automated):** pass — `/bin/sh skills/spec/scripts/validate spec_docs/stakeholder-first-design-gate/` exit 0 (empty findings). Historical Progress-on-Design folder still accepted (no gate).
  - **A2.1 (agent):** `skills/spec/stages/tech-specs.md` › Update folder gate — when Design exists, gate missing, and Design has no Progress, create `<slug>.gate.md` with Kind, epic when applicable, `**Progress:** tech`, Depth; MUST NOT write Progress/Depth/Doc index back into Design (R3 (promote creates gate)).
  - **A2.2 (agent):** `skills/spec/SKILL.md` › Stage detection › Resolve Progress step 3 — Design present, gate absent, no Design Progress → treat as `design` (R4 (infer design)); standard/full next offer remains promote to tech specs.
  - **A2.3 (agent):** `skills/spec/stages/plan.md` › Update folder Progress; `skills/spec/stages/implement.md` (implementing + archive) — Progress home is the gate when present; do not rewrite Design for Progress/Depth/Doc index (R5 (design readonly gate)).
  - **A2.4 (automated):** temp fixtures under `/tmp/sfdg-a24-*` — lean-no-gate exit 0; gated-ok exit 0; gated-bad-design exit 1 (`Progress`/`Depth` not allowed on Design when gate exists); historical Progress-on-Design exit 0; gate-no-progress exit 1 (missing Progress on gate). Script comments name historical Progress-on-Design compatibility (R10 (validate lean gate)).
  - **A2.5 (agent):** `README.md`, `spec_docs/README.md`, `skills/spec/templates/spec-docs-readme.md` — lean Design; Progress on `<slug>.gate.md` after first Progress write; historical compatibility noted.
  - **Failure-mode checks:** missing gate → design inferred (A2.2 / SKILL Resolve Progress); gate present → Progress only on gate (A2.3 / plan+implement); validate rejects Progress on Design when gate exists (A2.4 gated-bad-design); historical Progress-on-Design still accepted (A2.4 historical + this folder validate); lite gate-at-plan path unchanged in create-spec (D15 (lite gate at plan)) — not broken by Phase 2 writers (gate-when-present preference).
- Deviations: none. Tech promote creates a gate only for lean Design (no Progress on Design); historical Progress-on-Design folders keep updating Design Progress without inventing a gate (compatibility until migration) — matches dual-shape risk mitigation, not a corpus rewrite.
- Follow-ups: audit.md / analysis-checklist.md / linear-sync/status.md still mention Progress on Design in places — align readers when convenient; Depth removal and Present? on gate wait for S4 (promotion contract); optional later migration of historical Progress-on-Design corpus.
- Blocked: —
- Ran while awaiting: —

## Risks

- **Dual-shape folders.** New emits are lean; existing folders still have Progress on Design. Mitigation: compatibility path in stage detection and validate until a later migration; do not rewrite corpus in this child.
- **Lite vs D2 (no sidecar before tech).** Inferred design with no Progress store would trap lite at design forever. Mitigation: D15 (lite gate at plan) — lite’s first Progress write creates the gate.

## Decisions

### D15 (lite gate at plan) — Lite create writes the gate when Progress becomes `plan`

- **Date:** 2026-11-21 · **Area:** gates
- **Why:** R4 (infer design) treats “Design present, gate absent” as design. Lite never runs Tech promote, but must reach Progress `plan` in the same create session. The first Progress write for lite is therefore the gate create, with Progress `plan` and Depth, same field set as D4 (promote sidecar).
- **Rejected:** Progress on Design for lite only; gate at create with Progress `design` for every Depth; leaving lite broken until S4 (promotion contract)
