# Tech sibling portfolio — business logic

> Created because: 8+ distinct promote and template rules, UI fold-default workflow, and non-obvious emit bar beyond “surface changed”

Rules for **tech-sibling-portfolio**. [tech-sibling-portfolio.spec.md](./tech-sibling-portfolio.spec.md) owns scope, non-goals, glossary, and decisions; cite them in full form.

## TL;DR

- Portfolio fates stay keep+slim for logic and contracts; UI keeps the role with a slim template and fold-by-default emit.
- Promote treats UI as fold or `not needed` unless binding tables plus paths exceed Design screen depth.
- Restatement covers Design-owned layout and wires, not only goals and journeys.

## Rules

### R1 (portfolio fates)

**Lands in:** `skills/spec/stages/tech-specs.md` › Sibling emit bar / portfolio guidance

- Tech promote MUST apply the fates in D4 (portfolio fates): logic keep+slim; contracts keep+slim; UI keep role + slim template + fold-by-default; Technical notes keep as fold home; no merge or drop of a role in v1 beyond UI’s default fold path.
- A reviewer MUST be able to name each fate from tech-specs or this rule set without reading S3 (lean structure) or S4 (promotion contract).

### R2 (tech-only ui)

**Lands in:** `skills/spec/templates/ui.md`

- The UI seed MUST hold implementable detail only: components, routes or IA, binding interactions and states, i18n keys, implementable a11y.
- The seed MUST NOT re-author Design layout intent, journey prose, or wireframe blocks.
- When the sibling emits, it MUST cite Design (or a companion reference Design owns) for layout and wires (see D1 (ui slim fold)).

> **Preserve:** The skill role-map UI entry in `skills/spec/SKILL.md` stays so a rare emit still has a named land-in.

### R3 (ui fold default)

**Lands in:** `skills/spec/stages/tech-specs.md` › Sibling emit bar (UI row)

- At promote, UI Present? / emit choice MUST default to fold into Technical notes or `not needed`.
- Emit `<slug>.ui.md` MUST NOT happen only because a surface is new or significantly changed when Design already holds the visual intent.

### R4 (ui emit bar)

**Lands in:** `skills/spec/stages/tech-specs.md` › Sibling emit bar (UI row); examples near that bar

- Emit `<slug>.ui.md` only when binding interaction or state tables **plus** component paths exceed what Design screen depth already stated (D5 (ui emit examples)).
- Path-only naming of a new or changed component MUST NOT force emit.
- i18n keys or implementable a11y alone MUST NOT force emit; they MAY stay folded into Technical notes.

### R5 (restatement visuals)

**Lands in:** `skills/spec/stages/tech-specs.md` › Restatement defect

- The restatement defect MUST treat re-authoring Design layout intent or wires in Tech as a fold-back defect (D3 (restatement extend)).
- Existing coverage of goals, journeys, and non-goals MUST remain.

> **Preserve:** Do not invent Present? enum or Depth-contract changes reserved for S4 (promotion contract).

### R6 (logic slim notes)

**Lands in:** `skills/spec/templates/business-logic.md` › author guidance / seed notes

- Author notes MUST forbid restating Design goals, journeys, non-goals, layout intent, or wires.
- The logic sibling’s job (rules, workflows, states) MUST stay unchanged (D2 (logic contracts keep)).

### R7 (contracts slim notes)

**Lands in:** `skills/spec/templates/contracts.md` › author guidance / seed notes

- Author notes MUST forbid restating Design goals, journeys, non-goals, layout intent, or wires.
- The contracts sibling’s job (types, commands, storage) MUST stay unchanged (D2 (logic contracts keep)).
- MUST NOT merge UI tech detail into `contracts.md` as a substitute sibling (non-goal).

### R8 (role copy)

**Lands in:** `skills/spec/templates/spec.md` (Technical notes / role copy when present); `skills/spec/SKILL.md` › skill role-map wording if needed; `skills/spec/templates/spec-docs-readme.md` only if it contradicts the portfolio

- Role copy MUST describe UI as optional and tech-only after this portfolio.
- Role copy MUST NOT invent Present? / Depth wiring reserved for S4 (promotion contract).
- Touch `spec-docs-readme.md` only when its role text contradicts the portfolio; otherwise leave it.

## Actors and entry points

| Entry point | User action | System response | Handled by |
| ----------- | ----------- | --------------- | ---------- |
| Promote to tech | Author promotes after Design | Apply fates; UI fold-default | `tech-specs.md` |
| Rare UI emit | D5 (ui emit examples) met | Emit tech-only `ui.md` | `tech-specs.md` + `templates/ui.md` |
| Review Tech | Human opens Tech after Design | Additive rules/types/UI detail only | templates + stage bar |

## Workflows

### Promote Tech without restating Design

**In short:** After Design acceptance, promote applies portfolio fates. UI usually folds. A rare emit is tech-only.

```mermaid
sequenceDiagram
    participant Author
    participant Promote as tech-specs.md
    participant Design as slug.spec.md
    participant Logic as slug.logic.md
    participant UI as slug.ui.md
    participant Notes as Technical notes

    Author->>Promote: promote to tech specs
    Promote->>Design: cite for layout and wires
    alt logic or contracts bar met
        Promote->>Logic: emit slim sibling
    else fold or not needed
        Promote->>Notes: fold or skip
    end
    alt D5 (ui emit examples) met
        Promote->>UI: emit tech-only ui.md
    else default
        Promote->>Notes: fold UI or not needed
    end
```

1. Apply R1 (portfolio fates) — `skills/spec/stages/tech-specs.md`.
2. Decide logic and contracts with the existing bar, plus slim notes from R6 (logic slim notes) and R7 (contracts slim notes).
3. Decide UI with R3 (ui fold default) and R4 (ui emit bar); if emit, seed must satisfy R2 (tech-only ui).
4. Reject restated layout or wires per R5 (restatement visuals).
5. Adjust role copy only as R8 (role copy) requires.

## Conditions and error cases

| Rule | Condition | Behaviour | Handled by | User message |
| ---- | --------- | --------- | ---------- | ------------ |
| R3 (ui fold default) | Surface new/changed; Design holds visuals | fold or `not needed` | `tech-specs.md` | — |
| R4 (ui emit bar) | Only component paths named | MUST NOT emit `ui.md` | `tech-specs.md` | — |
| R4 (ui emit bar) | Only i18n or a11y folded long | MUST NOT emit `ui.md` | `tech-specs.md` | — |
| R5 (restatement visuals) | Tech body rewrites Design wires/layout | fold back or drop | `tech-specs.md` | — |
| R2 (tech-only ui) | UI seed still has journey/wire sections | rewrite seed | `templates/ui.md` | — |

## Interactions with existing domain

- **Sibling emit bar** (`skills/spec/stages/tech-specs.md`): Logic and contracts bars stay the starting point; UI row is replaced by R3 (ui fold default) and R4 (ui emit bar).
- **Restatement defect** (`tech-specs.md`): Extended by R5 (restatement visuals); do not remove prior goal/journey/non-goal coverage.
- **Stakeholder Design** (`stakeholder-first-design-gate`): Assumed baseline for layout intent and wires on Design.
- **S3 (lean structure) / S4 (promotion contract):** Out of scope. Keep cuts to restatement and UI job split (Concerns › S3 overlap).
