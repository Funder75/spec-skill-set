# Lean template structure — business logic

> Created because: 8+ distinct section-map, cite-once, audience-order, and README-seed rules with non-obvious merge-vs-cite choices under D4 (merge first)

Rules for **lean-template-structure**. [lean-template-structure.spec.md](./lean-template-structure.spec.md) owns scope, non-goals, glossary, journeys, and decisions; cite them in full form.

## TL;DR

- Surviving templates get keep / merge / cite / drop maps; merge wins inside one template when two sections share a concern (D4 (merge first)).
- Writing style forbids re-authoring settled facts across Design, Tech, and plan; other docs cite the owner.
- README seed process copy shrinks; the skill wins when seed and skill disagree (D2 (skill wins readme)).

## Rules

### R1 (section maps)

**Lands in:** each surviving template under `skills/spec/templates/` (and cite-once text in `skills/spec/writing-style.md`)

- Implement MUST apply the **Section maps** below for every surviving template in scope.
- Each section MUST end as keep, merge (into a named target), cite (owner named), or drop.
- A reviewer MUST be able to name each map without reading S4 (promotion contract) or S9 (lean handoff).

### R2 (merge first)

**Lands in:** template HTML comments / author notes that describe overlapping sections

- When two sections in the same template are the same concern, implement MUST merge structurally (D4 (merge first)).
- Cite-only MUST NOT leave two empty headings authors still fill for that same concern.
- Cite remains required across owning docs (Design ↔ Tech ↔ plan), not as a substitute for same-template merges.

### R3 (cite once)

**Lands in:** `skills/spec/writing-style.md`

- Writing style MUST state that settled facts MUST NOT be re-authored across Design, Tech, and plan by default.
- A second doc that still needs the fact MUST cite the owning doc with a full ID form or path.
- Cite-once MUST cover epic suggested-spec seed versus child Design (see R4 (epic seed size)).

### R4 (epic seed size)

**Lands in:** `skills/spec/templates/epic.md` › Suggested specs author guidance

- An epic suggested-spec section MUST stay long enough to seed `/spec create spec for`, not long enough to replace the child’s Design.
- The seed MUST NOT re-author full journeys, behaviour lists, or plan-ready acceptance prose that the child Design will own.
- Further prose on the seed is allowed only when create would otherwise need another scope interview.

### R5 (audience skim)

**Lands in:** section order in Design, Tech, and plan templates

- Design primary skim MUST stay stakeholder-first: TL;DR, problem, goals, journeys (with UI intent), then constraints and decisions. MUST NOT push Progress, Depth, Doc index, or long agent scaffolding back into that path (S1 (stakeholder design) preserve).
- Tech templates MUST lead with additive implementable detail (rules, types, surfaces), not copied Design journeys or layout.
- Plan template primary skim MUST be agent-first: Progress overview and phase Goal / Deliverables / Done when / Gates lead; Pre-flight stays when Close human or Ask-before exists.

### R6 (plan trace cite)

**Lands in:** `skills/spec/templates/implementation-plan.md` › Acceptance scenarios

- Feature scenarios MUST Trace with Journey title + step (or `Journey: —` for rule-only checks). They MUST NOT paste full Design journey prose.
- Bugfix scenarios MUST Trace 1:1 to a named behaviour-list item. They MUST NOT re-author Expected behaviour as parallel prose when cite-once applies.
- Given / When / Then stay binding observables for the phase; they cite Design behaviour rather than duplicating the Design paragraph.

### R7 (readme seed lean)

**Lands in:** `skills/spec/templates/spec-docs-readme.md`; align `spec_docs/README.md` when it still mirrors the fat process copy

- The seed MUST keep the role/path table and Project conventions placeholders.
- Long How to use / Reading / status-vocabulary process copy MUST be shortened under D1 (approach b).
- The seed MUST state (or keep clear) that the skill wins when seed text and skill text disagree (D2 (skill wins readme)).
- Live `spec_docs/README.md` MUST be aligned when it still carries the fat process copy; Project conventions answers MUST NOT be wiped.

### R8 (stage parity only)

**Lands in:** `skills/spec/stages/*` only when emit guidance names a section this child renames or reorders

- Stage edits MUST be limited to name/order parity with the new maps.
- MUST NOT invent Present? / Depth contract wiring (S4 (promotion contract)).
- MUST NOT change implement-time phase packet lean (S9 (lean handoff)).
- MUST NOT reopen sibling roles settled in S2 (tech portfolio) (D3 (no role reopen)).

### R9 (no role reopen)

**Lands in:** section maps for `templates/ui.md`, `business-logic.md`, `contracts.md`

- Lean maps MUST change section structure and cite rules only.
- MUST NOT retire, merge, or invent sibling *roles* beyond S2 (tech portfolio) fates.

## Section maps

**In short:** Binding keep / merge / cite / drop per surviving template. Paths are advisory land-ins. Apply with R1 (section maps) and R2 (merge first).

### Design — `templates/spec.md`

| Section | Fate | Note |
| ------- | ---- | ---- |
| TL;DR, Source, Problem | keep | Stakeholder lead |
| Goals, Non-goals, Users | keep | Binding scope |
| User journeys | keep + merge target | Screen depth folds here |
| Screen depth (UI-primary) | merge → journeys | Same concern; bullets under journey or short adjacent block |
| Simple wire / Companion | keep | Optional under journeys; advisory |
| Constraints, Notes, Concerns | keep | Omit when empty (existing lite rules) |
| Proposed solution, Capabilities | keep | Semi-technical; not file steps |
| Touched paths, Work split | keep | Feature Kind; bugfix omits Work split |
| Glossary | keep | Omit when empty |
| Technical notes (folded) | keep | Fold home; not primary skim |
| Decisions, Open questions | keep | Omit when empty |
| Progress / Depth / Doc index | drop | Already out of lean Design emit (S1 (stakeholder design)) |

### Logic — `templates/business-logic.md`

| Section | Fate | Note |
| ------- | ---- | ---- |
| Created because, TL;DR | keep | Emit bar + skim |
| Rules | keep | Primary Tech skim |
| Actors, Workflows, States | keep | Include when used |
| Conditions and error cases | keep | Include when used |
| Interactions with existing domain | keep | Include when used |
| Goals / journeys / layout / wires | cite → Design | Author notes already forbid restatement; keep that |

Skim order: Rules (and TL;DR) before optional workflow/state blocks.

### Contracts — `templates/contracts.md`

| Section | Fate | Note |
| ------- | ---- | ---- |
| TL;DR, Summary of changes | keep | When multi-layer |
| Existing types, Types and fields | keep | Primary Tech skim |
| Commands, External contracts | keep | Include when used |
| State ownership, Persistence | keep | Include when used |
| Access / Migration / Rollout | keep | Include when used |
| Goals / journeys / layout / wires / UI tech | cite → Design or UI sibling | No absorb of UI into contracts (S2 (tech portfolio)) |

Skim order: types and commands before optional persistence/rollout.

### UI — `templates/ui.md`

| Section | Fate | Note |
| ------- | ---- | ---- |
| Design reference, TL;DR | keep | Cite Design for layout/wires |
| Principles, Information architecture | keep | Beyond Design screen depth only |
| Surface / Interactions / States | keep | Binding implementable detail |
| Copy, Components to reuse | keep | Include when used |
| Accessibility, Responsive | keep | Beyond Design constraints only |
| Journey tables / layout prose / wire blocks | drop | Already removed by S2 (tech portfolio); do not reintroduce |
| Role / emit bar | cite → S2 (tech portfolio) + tech-specs | Section map only; R9 (no role reopen) |

Skim order: Design reference + surfaces before optional a11y/responsive.

### Plan — `templates/implementation-plan.md`

| Section | Fate | Note |
| ------- | ---- | ---- |
| Pre-flight | keep | When Close human or Ask-before |
| Progress overview | keep | Agent-first lead |
| Prerequisites | keep | Omit when none |
| Phase Goal, Covers, Read first | keep | Agent brief |
| Tier, Close, Not in this phase | keep | Binding control |
| Deliverables, Approach | keep | Approach advisory |
| Sub-tasks | keep | Include when needed |
| Acceptance scenarios | keep + cite | Trace to Design; R6 (plan trace cite) |
| Done when, Gates, Ask-before | keep | Binding |
| Close-out | keep | Filled at implement |
| Follow-ups, Risks, Decisions | keep | Include when used |
| Full Design journey / expected-behaviour dump | drop | Cite via Trace instead |

Skim order: Progress overview → phase Goal / Deliverables / Done when / Gates; scenarios cite, not restate.

### Epic — `templates/epic.md`

| Section | Fate | Note |
| ------- | ---- | ---- |
| TL;DR, Source, Goals, Non-goals | keep | Epic overview |
| Layout note | keep | Optional; advisory |
| Suggested specs seed bullets | keep | What / Why / includes / excludes |
| Outcomes | keep | Become child goals |
| Further seed prose | keep + bound | Only when create needs it; R4 (epic seed size) |
| Full child Design (journeys, work split, decisions dump) | drop from seed | Child owns Design |
| Progress / Depth / file Depends on / doc index | drop | Already forbidden on epic |

### Writing style — `writing-style.md`

| Concern | Fate | Note |
| ------- | ---- | ---- |
| Reader by gate | keep | Design stakeholder-first already |
| Sentences, skim, tables, IDs | keep | Unchanged baseline |
| Cite-once doctrine | keep (add) | R3 (cite once); epic↔child via R4 (epic seed size) |
| Template section lists | cite → this logic | Maps live here / in templates, not duplicated as a second doctrine |

### README seed — `templates/spec-docs-readme.md`

| Section | Fate | Note |
| ------- | ---- | ---- |
| Role/path table | keep | Short overview |
| Project conventions | keep | Placeholders + filled answers |
| How to use (long process) | merge → short pointer | Depth/Kind one-liners + “skill wins”; drop status-vocabulary dump |
| Reading these docs (long) | merge → short marker list | Keep markers table lean; drop duplicate process |
| Live `spec_docs/README.md` | align | Same cuts when still fat; preserve Project conventions |

## Actors and entry points

| Entry point | User action | System response | Handled by |
| ----------- | ----------- | --------------- | ---------- |
| Inventory maps | Author implements G1 (section maps) | Apply Section maps | templates + this file |
| Cite-once edit | Author updates writing-style | Forbid parallel restatement | `writing-style.md` |
| README lean | Author shortens seed | Skill-wins + short process | `spec-docs-readme.md` (+ live README) |
| Stage parity | Section rename/reorder | Match emit names only | `stages/*` per R8 (stage parity only) |

## Workflows

### Apply lean maps without role reopen

**In short:** Inventory each surviving template. Merge same-concern sections. Put cross-doc ownership in writing-style. Touch stages only for name parity.

```mermaid
sequenceDiagram
    participant Author
    participant Maps as Section maps
    participant Templates as skills/spec/templates
    participant Style as writing-style.md
    participant Readme as spec-docs-readme.md
    participant Stages as stages

    Author->>Maps: inventory surviving templates
    Maps->>Templates: keep / merge / cite / drop
    Author->>Style: cite-once + epic↔child
    Author->>Readme: shorten process; skill wins
    alt section emit name changed
        Author->>Stages: name/order parity only
    else no rename
        Author-->>Stages: skip
    end
```

1. Apply R1 (section maps) and R2 (merge first) to each template — land-ins in the Section maps tables.
2. Apply R3 (cite once) and R4 (epic seed size) in writing-style and epic seed guidance.
3. Apply R5 (audience skim) and R6 (plan trace cite) for order and plan Trace.
4. Apply R7 (readme seed lean) to the seed and live README if needed.
5. Apply R8 (stage parity only) and R9 (no role reopen) as bounds.

## Conditions and error cases

| Rule | Condition | Behaviour | Handled by | User message |
| ---- | --------- | --------- | ---------- | ------------ |
| R2 (merge first) | Two same-concern headings left empty | Merge; do not cite-only | template author notes | — |
| R3 (cite once) | Tech/plan copies Design journey prose | Rewrite to cite | writing-style + templates | — |
| R4 (epic seed size) | Seed reads like full child Design | Cut to seed size | `templates/epic.md` | — |
| R5 (audience skim) | Progress/Depth/Doc index return on Design | Remove from Design emit | `templates/spec.md` | — |
| R6 (plan trace cite) | Scenario pastes Expected behaviour paragraph | Trace + short Then only | `implementation-plan.md` | — |
| R7 (readme seed lean) | Seed still long How to use dump | Shorten; skill wins | `spec-docs-readme.md` | — |
| R8 (stage parity only) | Edit invents Present?/Depth wiring | Reject; defer S4 (promotion contract) | `stages/*` | — |
| R9 (no role reopen) | Map tries to drop UI role | Reject; defer to S2 (tech portfolio) fates | section maps | — |

## Interactions with existing domain

- **S1 (stakeholder design)** (`stakeholder-first-design-gate`): Lean Design emit (no Progress / Depth / Doc index) is preserved by R5 (audience skim).
- **S2 (tech portfolio)** (`tech-sibling-portfolio`): Sibling fates and UI fold-default stay; R9 (no role reopen). Logic/contracts/UI restatement author notes stay and are extended by cite-once, not replaced.
- **S4 (promotion contract) / S9 (lean handoff):** Out of scope. R8 (stage parity only) bounds stage edits.
- **Restatement defect** (`stages/tech-specs.md`): Still covers goals, journeys, non-goals, layout, and wires. Cite-once in writing-style is the cross-layer author rule; do not weaken the promote defect.
