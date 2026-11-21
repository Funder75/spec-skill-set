# Technical promotion contract — business logic

> Created because: 7+ distinct Present? / Depth-removal rules plus multi-step promote and create workflows with dual-read transitions

Rules for **technical-promotion-contract**. [technical-promotion-contract.spec.md](./technical-promotion-contract.spec.md) owns scope, non-goals, glossary, journeys, and decisions; cite them in full form.

## TL;DR

- At Design → Tech, the agent proposes gate Present? rows from the sibling emit bar; the author approves or edits, then emit runs.
- New folders never write Depth; create has no lite / standard / full round (D2 (drop depth), D3 (promote only)).
- Older Depth lines stay dual-readable; this child does not rewrite the corpus (D5 (compat only)).

## Rules

### R1 (propose present)

**Lands in:** `skills/spec/stages/tech-specs.md` › promote propose step (new)

- At Design → Tech promote, the agent MUST analyse Design and the sibling emit bar for the S2 (tech portfolio) set (logic, contracts, UI).
- The agent MUST propose a concrete Present? value for each of those roles, plus a short emit-bar reason per row (G1 (propose present), D4 (propose approve)).
- The agent MUST NOT ask the author to invent Present? from a blank form.
- The agent MUST NOT ask lite / standard / full as the sibling-shape decision.

> **Preserve:** Existing sibling emit bar and restatement defect in `skills/spec/stages/tech-specs.md` stay the analysis input; this rule adds the propose-then-approve gate around them.

### R2 (approve then emit)

**Lands in:** `skills/spec/stages/tech-specs.md` › write after confirmation

- The agent MUST wait for author approve or edit of the proposed Present? rows before writing siblings or folds.
- After settlement, the agent MUST emit, fold, or skip exactly per those rows, then update the gate (G3 (gate present)).
- Edited rows MUST keep an allowed Present? token (see R4 (gate present)).

### R3 (no depth write)

**Lands in:** `skills/spec/SKILL.md` › Depth / Stage detection; `skills/spec/stages/create-spec.md`; `skills/spec/stages/tech-specs.md`; `skills/spec/stages/plan.md`; `skills/spec/templates/spec-docs-readme.md`; `spec_docs/README.md`

- New folders MUST NOT write a Depth line on Design or on the gate under the recommended model (G2 (no depth contract), D2 (drop depth)).
- Create MUST NOT run a lite / standard / full Depth round (D3 (promote only)).
- Skill help, README seed, and stage detection MUST describe Present? and Progress for new work, not Depth as the sibling contract.
- Plan and implement stages MUST stop branching sibling shape on Depth for new folders.

> **Preserve:** Monotonic Progress semantics and lean Design without Progress / Depth / Doc index (S1 (stakeholder design)).

### R4 (gate present)

**Lands in:** `skills/spec/stages/tech-specs.md` › Update folder gate; `skills/spec/SKILL.md` › Spec docs role map / gate Role; `skills/spec/templates/spec-docs-readme.md`; `skills/spec/scripts/validate`

- After promote (or when the gate first appears for a lean packet), the gate MUST record Present? for logic, contracts, and UI (S2 (tech portfolio) set) (G3 (gate present), D1 (gate present)).
- Each Present? cell MUST be one of: `yes`, `folded → …` (anchor or equal), `not needed`, or `pending`.
- Folded tech MUST point at Design Technical notes (or equal) via Present?, not via a Depth label.
- Design MUST stay free of Progress, Depth, Present?, and Doc index (S1 (stakeholder design) preserve).
- Implement MUST remove D14 (omit present until s4) wording; gate Present? is in scope for this child.

**Advisory gate Present? sketch** (paths advisory; tokens binding):

```text
**Kind:** feature
**Progress:** tech
**Epic:** `spec_docs/…`   # when applicable

## Present?

| Doc | Present? | Reason |
| --- | -------- | ------ |
| logic | yes | emit bar: … |
| contracts | folded → [Technical notes › Contracts](…) | … |
| ui | not needed | … |
```

### R5 (lean packet)

**Lands in:** `skills/spec/stages/create-spec.md`; `skills/spec/SKILL.md` › Stage detection

- When all tech concerns fold or are not needed and a thin plan belongs in-session, create MUST follow that lean packet without a Depth enum (G2 (no depth contract)).
- When that gate first appears, Present? MUST record folded / not needed for tech roles, and plan Present? as appropriate (G3 (gate present)).
- Create MUST NOT require a Depth pick to choose the lean packet.

### R6 (depth dual-read)

**Lands in:** `skills/spec/SKILL.md` › Stage detection / Depth; `skills/spec/stages/tech-specs.md`; `skills/spec/stages/plan.md`; `skills/spec/stages/create-spec.md`; `skills/spec/stages/implement.md`; `skills/spec/scripts/validate`

- When Present? is absent on an older folder, stages MUST dual-read historical Depth for routing (D5 (compat only)).
- This child MUST NOT rewrite historical folders to strip Depth (non-goals / D5 (compat only)).
- Validate MUST accept gate Present? on new gates and MUST keep historical Depth / Progress-on-Design compatibility paths readable.

### R7 (proposal quality)

**Lands in:** `skills/spec/stages/tech-specs.md` › propose Present? chat shape

- Each proposed Present? row MUST name which emit-bar clause applied (or why fold / not needed).
- A proposal that only lists roles without reasons MUST NOT count as meeting G1 (propose present).

## Actors and entry points

| Entry point | User action | System response | Handled by |
| ----------- | ----------- | --------------- | ---------- |
| Promote to tech | Author asks promote | Propose Present?; wait; emit; update gate | `skills/spec/stages/tech-specs.md` |
| Create lean packet | Author creates small feature | No Depth round; lean Design + thin plan; gate Present? | `skills/spec/stages/create-spec.md` |
| Older Depth folder | Author opens historical folder | Dual-read Depth when Present? missing | Stage detection in `skills/spec/SKILL.md` |

## Workflows

### Promote with propose-then-approve Present?

**In short:** Analyse → propose rows → author approve or edit → write → gate Present? + Progress tech.

```mermaid
sequenceDiagram
    participant Author
    participant Tech as tech-specs stage
    participant Gate as slug.gate.md
    participant Sib as tech siblings or folds

    Author->>Tech: promote to tech specs
    Tech->>Tech: analyse Design + emit bar
    Tech->>Author: propose Present? rows + reasons
    Author->>Tech: approve or edit rows
    Tech->>Sib: emit / fold / skip per settled rows
    Tech->>Gate: Progress tech; Present? table; no Depth
```

1. Author asks promote while Progress is design (lean: no gate yet) — `skills/spec/stages/tech-specs.md` › Preconditions
2. Agent analyses Design against the sibling emit bar — R1 (propose present)
3. Agent proposes Present? for logic, contracts, and UI with reasons — R1 (propose present), R7 (proposal quality)
4. Author approves or edits specific rows — R2 (approve then emit)
5. Agent writes siblings or folds; creates or updates the gate with Present? and Progress tech; MUST NOT write Depth — R3 (no depth write), R4 (gate present)

### Create lean packet without Depth

**In short:** No Depth ask; lean Design; fold or not needed; thin plan; gate Present? records that shape.

1. Create skips lite / standard / full — R3 (no depth write), R5 (lean packet)
2. Session writes lean Design; folds or marks tech not needed; writes thin plan when the packet applies — R5 (lean packet)
3. Gate first write records Present? folded / not needed (and plan as appropriate); no Depth line — R4 (gate present)

## States and transitions

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| design (no gate) | promote; Present? settled | emit bar applied | tech | Gate created; Present? written; no Depth |
| design (no gate) | create lean packet | all tech fold / not needed | plan | Gate with Present? folded / not needed; thin plan |
| historical Depth, no Present? | any stage read | Present? absent | same Progress | Dual-read Depth only (R6 (depth dual-read)) |

## Conditions and error cases

| Rule | Condition | Behaviour | Handled by | User message |
| ---- | --------- | --------- | ---------- | ------------ |
| R1 (propose present) | Author asked to fill blank Present? | Reject; propose rows first | `tech-specs.md` | Propose matrix with reasons |
| R1 (propose present) | Promote asks Depth as sibling pick | Reject; use Present? proposal | `tech-specs.md` | — |
| R3 (no depth write) | New folder would write Depth | Do not write Depth | create / tech-specs / plan | — |
| R4 (gate present) | Present? written onto Design | Reject; write gate only | tech-specs / create | — |
| R6 (depth dual-read) | Old folder has Depth, no Present? | Dual-read; do not strip | SKILL / stages / validate | — |

## Interactions with existing domain

- **Sibling emit bar** (`skills/spec/stages/tech-specs.md`): Input to R1 (propose present); unchanged role set from S2 (tech portfolio).
- **Folder gate** (`<slug>.gate.md`): Gains Present?; loses Depth on new folders (R3 (no depth write), R4 (gate present)). Today still carries Depth until this child ships (D14 (omit present until s4) removed by implement).
- **Lean Design** (`<slug>.spec.md`): Stays free of Progress, Depth, and Doc index (S1 (stakeholder design)); cite [technical-promotion-contract.spec.md](./technical-promotion-contract.spec.md) › Constraints.
- **Historical Depth:** Compatibility only via R6 (depth dual-read); see D5 (compat only).
