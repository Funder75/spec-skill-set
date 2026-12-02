<!-- Author guidance is in HTML comments. Strip every HTML comment when writing the doc. {{…}} is fill-in. Follow writing-style.md in the skill folder. -->

<!-- Section map (Logic): keep Created because, TL;DR, Rules (primary skim); keep Actors, Workflows, States, Conditions and error cases, Interactions with existing domain when used; cite → Design for goals / journeys / layout / wires (do not restate). Skim: Rules (and TL;DR) before optional workflow/state blocks. Role stays logic sibling — no role reopen. -->

<!-- Seed basename business-logic.md stays on disk (R6). Emitted filename is {{feature-slug}}.logic.md (R2 (short roles only)). Write this after reading each module in {{feature-slug}}.gate.md ## Code scope. Each rule names the file it is expected to change, and the existing symbol when there is one. Each workflow step and error case names the function that handles it, when that function exists or is about to be added. Rules are binding; paths are advisory. MUST NOT restate Design goals, journeys, Out of scope, layout intent, or wires — cite Design instead (`see G1 (short name)`, journey title, or path). Keep this sibling's job: rules, workflows, states. A behaviour {{feature-slug}}.spec.md did not decide is a Q item there, pointed at with > **Open:** Q1 (short name). Do not fill the gap here. -->

<!-- Agent notes tier (writing-style.md › Agent notes): brief agent-only notes use > **Agent — …:** callouts (D2 (callout family)); nest tables or fences under ### Agent — {{topic}} instead (D1 (subsection label)); MUST NOT default to HTML/details; MUST NOT rename human-primary Rules into Agent subsections (R4 (human sections)). -->

# {{Feature title}} — business logic

> Created because: {{one line — for example "6 validation rules and a 3-state transition"}}

Rules for **{{feature-slug}}**. [{{feature-slug}}.spec.md](./{{feature-slug}}.spec.md) owns scope, non-goals, glossary, journeys, layout intent, wires, and decisions; cite them in full form (`see D3 (short name)`). Do not restate those Design-owned facts here.

## TL;DR

<!-- required. At most three one-line bullets. -->

- {{…}}

## Rules

<!-- required. Binding. Primary Tech skim — lead with this section. The name in parentheses is used in every citation. Use MUST, MUST NOT, SHOULD. -->

### R1 ({{short name}})

**Lands in:** `{{path}}` › `{{existing symbol, or "new"}}`

- {{The system MUST …}}

> **Agent — Preserve:** {{existing behaviour this rule must not break. Omit the callout when there is nothing to preserve.}}

<!-- When an agent table or fence would nest in a callout, use a subsection instead of stuffing it in >:

### Agent — {{topic}}

| … | … |
| - | - |
| … | … |
-->

## Actors and entry points

<!-- include when: more than one entry point -->

| Entry point | User action | System response | Handled by |
| ----------- | ----------- | --------------- | ---------- |
| {{surface or API}} | {{action}} | {{result}} | `{{path}}` › `{{fn}}` |

## Workflows

<!-- include when: a multi-step workflow. The diagram is advisory; the numbered steps are binding. -->

### {{Workflow name}}

```mermaid
sequenceDiagram
    participant User
    participant Surface as {{surface}}
    participant Logic as {{logic owner}}
    participant Data as {{data source}}

    User->>Surface: {{trigger}}
    Surface->>Logic: {{command}}
    Logic->>Data: {{read or write}}
    Data-->>Surface: {{result}}
```

1. {{step}} — `{{path}}` › `{{fn}}`
2. {{step}} — `{{path}}` › `{{fn}}`
3. {{done state}}

## States and transitions

<!-- include when: the feature has states. Binding. Prefer this table; add a state diagram only when the table is hard to follow. -->

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| {{…}} | {{…}} | {{… or —}} | {{…}} | {{… or —}} |

## Conditions and error cases

<!-- include when: there are validations or error cases. Binding. Short cells; put copy longer than about 10 words in a list under the table. -->

| Rule | Condition | Behaviour | Handled by | User message |
| ---- | --------- | --------- | ---------- | ------------ |
| R1 ({{short name}}) | {{…}} | {{reject / allow / degrade}} | `{{path}}` › `{{fn}}` | {{copy, or —}} |

## Interactions with existing domain

<!-- include when: the feature uses an existing concept -->

- **{{Existing concept}}** (`{{path}}`): {{how this feature uses it}}
