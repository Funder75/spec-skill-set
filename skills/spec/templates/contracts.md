<!-- Author guidance is in HTML comments. Strip every HTML comment when writing the doc. {{…}} is fill-in. Follow writing-style.md in the skill folder. -->

<!-- Section map (Contracts): keep TL;DR, Summary of changes (when multi-layer); keep Existing types, Types and fields, Commands, External contracts (primary skim); keep State ownership, Persistence, Access / Migration / Rollout when used; cite → Design or UI sibling for goals / journeys / layout / wires / UI tech — MUST NOT absorb UI into contracts. Skim: types and commands before optional persistence/rollout. Role stays contracts sibling — no role reopen. -->

<!-- Seed basename contracts.md stays on disk (R6). Emitted filename is {{feature-slug}}.contracts.md. Write this after reading each module in {{feature-slug}}.spec.md Touched paths. Each type, command, and contract names the file it is expected to change, and the existing symbol when there is one. A new symbol names the file it will be added to, following that package's folder layout. Follow the patterns already in those files. Field tables are binding; paths and sketches are advisory. MUST NOT restate Design goals, journeys, non-goals, layout intent, or wires — cite Design instead (`see G1 (short name)`, journey title, or path). Keep this sibling's job: types, commands, storage. MUST NOT absorb UI tech detail as a substitute for {{feature-slug}}.ui.md — cite the UI sibling when that detail lives there. A behaviour {{feature-slug}}.spec.md did not decide is a Q item there, pointed at with > **Open:** Q1 (short name). Do not fill the gap here. -->

<!-- Agent notes tier (writing-style.md › Agent notes): brief agent-only notes use > **Agent — …:** callouts (D2 (callout family)); nest tables or fences under ### Agent — {{topic}} instead (D1 (subsection label)); MUST NOT default to HTML/details; MUST NOT rename human-primary Types / Commands into Agent subsections (R4 (human sections)). -->

# {{Feature title}} — contracts

> Created because: {{one line}}

Types, API contracts, state ownership, and storage for **{{feature-slug}}**. [{{feature-slug}}.spec.md](./{{feature-slug}}.spec.md) owns scope, journeys, layout intent, wires, and decisions; cite them in full form (`see D3 (short name)`). Do not restate those Design-owned facts here. Do not merge UI tech detail into this file — cite `{{feature-slug}}.ui.md` when UI owns the detail.

Read **Stack notes for spec docs** in `spec_docs/README.md` before filling this file.

## TL;DR

<!-- required. At most three one-line bullets. -->

- {{…}}

## Summary of changes

<!-- include when: more than one layer changes -->

| Layer | Change | Lands in | Persisted? |
| ----- | ------ | -------- | ---------- |
| {{types / contract / state / schema}} | {{about 10 words}} | `{{path}}` | {{yes / no}} |

## Existing types reused

<!-- include when: an existing type is reused. No changes unless noted. Primary Tech skim starts here with Types and fields / Commands. -->

| Type | Location | Usage in this feature |
| ---- | -------- | --------------------- |
| `{{TypeName}}` | `{{path}}` | {{about 10 words}} |

## Types and fields

<!-- include when: types change. The table is binding. Primary Tech skim with Commands. -->

### `{{TypeName}}`

**Lands in:** `{{path}}` — {{extend `ExistingSymbol` / new}}

{{purpose}}

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| {{…}} | {{…}} | {{yes / no}} | {{rule, or —}} | {{user / API / derived}} |

<!-- include when: the shape would otherwise be ambiguous. Advisory — the table above is the contract. Match the style of the target file. -->

```ts
export interface {{TypeName}} {
  // {{fields}}
}
```

## Commands

<!-- include when: a command or use-case is added or changed. Primary Tech skim with Types and fields. -->

| Name | Lands in | Validates | Mutates |
| ---- | -------- | --------- | ------- |
| `{{Name}}` | `{{path}}` | {{R1 (short name)}} | {{…}} |

### `{{Name}}`

{{purpose}}

**Payload** (binding):

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| {{…}} | {{…}} | {{yes / no}} | {{…}} | {{…}} |

**Side effects:**

- {{…}}

## External contracts

<!-- include when: the feature calls or changes an API, storage, or message. Binding. One subsection per contract. -->

### {{Client method, route, or store}}

- **Kind:** {{API / storage / message}} · **Lands in:** `{{path}}` › `{{symbol}}`
- **Request:** {{shape}}
- **Response:** {{shape}}
- **Boundary validation:** {{schema or guard, and where it runs}}
- **Errors:** {{how each failure maps to the caller, and the function that handles it}}

## State ownership and lifecycle

<!-- include when: the feature holds state -->

| State | Owner | Load | Refresh | Invalidate | Persisted? |
| ----- | ----- | ---- | ------- | ---------- | ---------- |
| {{…}} | `{{path}}` › `{{composable or component}}` | {{when}} | {{when, or —}} | {{when, or —}} | {{yes / no}} |

## Persistence changes

<!-- include when: schema, migration, or access control changes. Omit subsections that do not apply. -->

### {{Store or table}}

**Lands in:** `{{path}}`

| Column / path | Type | Purpose |
| ------------- | ---- | ------- |
| {{…}} | {{…}} | {{about 10 words}} |

<!-- include when: a sketch helps. Advisory — the table above is the contract. -->

```
{{schema sketch}}
```

### Access control

- {{policy or isolation rule}}

### Migration

1. {{order: add, backfill, enforce}}
2. {{rollback}}

## Rollout and compatibility

<!-- include when: an API version, a stored shape, or a feature flag changes -->

- {{…}}
