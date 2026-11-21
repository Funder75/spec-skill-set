# Stakeholder-first Design gate — business logic

> Created because: 10+ distinct emit and routing rules, create-to-promote workflow, and non-obvious design inference from a missing gate file

Rules for **stakeholder-first-design-gate**. [stakeholder-first-design-gate.spec.md](./stakeholder-first-design-gate.spec.md) owns scope, non-goals, glossary, and decisions; cite them in full form.

## TL;DR

- Create emits lean Design: Kind and epic as body text; no Progress, Depth, or Doc index.
- No gate file until Tech promote; then `<slug>.gate.md` holds Kind, epic, and Progress.
- Stage detection treats “Design present, gate absent” as design; after promote it reads Progress from the gate.

## Rules

### R1 (no gate lines)

**Lands in:** `skills/spec/templates/spec.md` › Design body seed; `skills/spec/stages/create-spec.md` › Write branch by Kind

- Create MUST NOT emit `**Progress:**`, `**Depth:**`, or a Doc index section into `<slug>.spec.md`.
- Design MAY keep `**Kind:**` and a plain-text epic link when applicable (see D3 (kind epic body)).

> **Preserve:** Frontmatter tracker keys (`work_item`, `tracker_spec_url`, `epic`) stay YAML for agents (see D10 (linear yaml)).

### R2 (no pre-tech gate)

**Lands in:** `skills/spec/stages/create-spec.md` › Write; Self-review

- Create MUST NOT write `<slug>.gate.md` (see D2 (no sidecar before tech), D12 (gate filename)).
- Lite create MUST still write the thin plan when that path applies; the gate file is not that plan.

### R3 (promote creates gate)

**Lands in:** `skills/spec/stages/tech-specs.md` › Update `<slug>.spec.md` (extend: create gate)

- On first Tech promote for a folder that has Design and no gate, Tech promote MUST create `<slug>.gate.md` with Kind, epic link when applicable, `**Progress:** tech`, and Depth (see D4 (promote sidecar), D13 (depth on gate)).
- Tech promote MUST NOT write Progress or Depth back into Design (see D7 (redundancy ok) for Kind/epic copy only).
- Tech promote MUST NOT write Doc index / Present? onto the gate (D14 (omit present until s4)).

### R4 (infer design)

**Lands in:** `skills/spec/SKILL.md` › Stage detection

- When `<slug>.spec.md` exists and `<slug>.gate.md` does not, stages MUST treat the folder as Progress `design`.
- When `<slug>.gate.md` exists, stages MUST read Progress from that file, not from Design.
- Epic folders still match on `<slug>.epic.md` first; this rule does not change epic refuse gates.

### R5 (design readonly gate)

**Lands in:** `skills/spec/stages/tech-specs.md`; later Progress writers (`plan.md`, `implement.md`)

- After the gate exists, Progress updates MUST target `<slug>.gate.md` only.
- Stages MUST NOT rewrite Design to move Progress, Depth, or Doc index.

### R6 (simple wires allowed)

**Lands in:** `skills/spec/stages/create-spec.md` › Write (reverse today’s “no wireframes in Design”); `skills/spec/templates/spec.md`

- Create MUST allow optional simple wires (ASCII or markdown layout) inline in Design when the work is UI-shaped (see G3 (wire placement), D6 (wire epic and feature)).
- Simple wires MUST stay advisory. They MUST NOT appear in Done when, Gates, or acceptance.

### R7 (companions by reference)

**Lands in:** `skills/spec/stages/create-spec.md` › Chalk wireframe; `skills/spec/templates/spec.md`

- Chalk HTML, images, and Figma (or equal) MUST stay companion files or links.
- Design MUST only refer to them. Create MUST NOT paste companion markup into Design.

### R8 (design reader)

**Lands in:** `skills/spec/writing-style.md` › Reader (Design scope); create/template author notes that cite it

- Writing-style guidance for Design MUST assume a non-technical primary reader (PM, designer, product owner).
- Developers remain a secondary audience for the same Design text (see G4 (writing audience)).

### R9 (epic layout note)

**Lands in:** `skills/spec/templates/epic.md`

- When an epic is UI-shaped, the epic template MAY include a short layout note, simple wire, or companion reference (see D6 (wire epic and feature)).
- That note MUST stay optional and advisory.

### R10 (validate lean gate)

**Lands in:** `skills/spec/scripts/validate`

- Validate MUST accept lean Design without a Progress line when no gate file exists yet.
- Validate MUST require Progress on `<slug>.gate.md` (not on Design) once that file exists.
- Validate MUST reject Progress or Depth lines on Design under the new emit rules.
- Validate MUST NOT require or invent phase status on the gate (see D8 (gate only), D11 (phase status stays)).
- Validate MUST NOT require Doc index / Present? on the gate until S4 (promotion contract) (D14 (omit present until s4)).

## Actors and entry points

| Entry point | User action | System response | Handled by |
| ----------- | ----------- | --------------- | ---------- |
| Create feature / bugfix | Author runs create | Lean Design; no gate | `create-spec.md` › Write |
| Create from epic | Author runs create spec for | Child lean Design; no gate | `create-spec.md` › Create spec for an epic |
| Promote to tech | Author promotes | Gate created; Progress `tech` | `tech-specs.md` |
| `/spec next` / stage detect | Author asks next | Infer design or read gate | `SKILL.md` › Stage detection |

## Workflows

### Create lean Design, then promote gate

**In short:** Create writes stakeholder Design only. Promote adds the gate. Later Progress moves live only on the gate.

```mermaid
sequenceDiagram
    participant Author
    participant Create as create-spec.md
    participant Design as slug.spec.md
    participant Promote as tech-specs.md
    participant Gate as slug.gate.md
    participant Detect as SKILL stage detection

    Author->>Create: create feature
    Create->>Design: lean body (Kind, epic; no Progress/Depth/Doc index)
    Note over Gate: absent
    Author->>Detect: /spec next
    Detect-->>Author: offer promote (design inferred)
    Author->>Promote: promote to tech specs
    Promote->>Gate: create Kind, epic, Progress tech
    Note over Design: unchanged for gate fields
```

1. Create writes lean Design per R1 (no gate lines) and R2 (no pre-tech gate) — `skills/spec/stages/create-spec.md` › Write.
2. Optional simple wire or companion offer runs per R6 (simple wires allowed) and R7 (companions by reference) — same stage › wire sections.
3. Stage detection infers design while the gate is absent — R4 (infer design).
4. Tech promote creates `<slug>.gate.md` and sets Progress to `tech` — R3 (promote creates gate).
5. Later Progress updates write the gate only — R5 (design readonly gate).

## States and transitions

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| No Design | Create succeeds | — | Design, no gate | Lean Design written |
| Design, no gate | Promote to tech | Design accepted | Design + gate | Gate Progress = `tech` |
| Gate Progress `tech` | Plan written | — | Gate Progress `plan` | Plan file exists; Design unchanged |
| Gate Progress `plan` / `implementing` | First phase leaves Not started | — | Gate Progress `implementing` | Existing implement rule, gate target |
| All phases Done (or Done + Deferred) | Archive confirmed | — | Gate Progress `archived` | Folder moves to archive |

## Conditions and error cases

| Rule | Condition | Behaviour | Handled by | User message |
| ---- | --------- | --------- | ---------- | ------------ |
| R2 (no pre-tech gate) | Create would write gate early | reject | `create-spec.md` | — |
| R3 (promote creates gate) | Promote and gate already exists | resume tech docs; do not wipe gate | `tech-specs.md` | — |
| R4 (infer design) | Design missing Progress and gate missing | treat as design | `SKILL.md` › Stage detection | — |
| R10 (validate lean gate) | Design has Progress after new rules | emit defect | `scripts/validate` | — |
| R10 (validate lean gate) | Gate missing Progress when gate file exists | emit defect | `scripts/validate` | — |

## Interactions with existing domain

- **Depth model** (`skills/spec/SKILL.md` › Depth): Still in the skill until S4 (promotion contract). This child forbids Depth on Design (D5 (no depth on design)); after promote, Depth lives on the gate body (D13 (depth on gate)). Pre-Tech there is no gate, so Depth is unused until promote / S4 (promotion contract).
- **Doc index Present?** (parent epic emit-contract goal / S4 (promotion contract)): Not part of lean Design skim. Gate omits Present? until S4 (promotion contract) (D14 (omit present until s4)); agents list the folder.
- **Phase status** (`<slug>.plan.md`): Unchanged authority (D8 (gate only), D11 (phase status stays)).
- **Historical folders:** Not rewritten by this child (non-goal). Validate and stage detection SHOULD keep a compatibility path for today’s Progress-on-Design folders until a later migration decides otherwise.
