<!-- Author guidance is in HTML comments. Strip every HTML comment when writing the doc. {{…}} is fill-in. Follow writing-style.md in the skill folder. -->

<!-- Section map (Tech): keep Design cite; optional Design reference; adapt zones — Shared only when ≥2 slices share an item; Vertical Slices (multi-concern) or flat body (single-concern); optional Cross-cutting boundaries and rollout (a11y / responsive / host / i18n when cross-slice). Per-slice / flat local subsections only when used: Rules, Data shapes, Interfaces, State or storage, Flows or states, Errors, UI. MUST NOT require top TL;DR or emitted Created-because (R12 (no tech chrome), D5 (drop tech chrome)). Skim: Shared then one owning slice. Each slice (or flat body) opens with a short description and one boundary sentence before Rules. Role is the unified tech sibling — emit as {{feature-slug}}.tech.md from this seed only (R14 (retire horizontal seeds)). Never emit a separate {{feature-slug}}.ui.md. -->

<!-- Seed basename tech.md stays on disk (R6 (template seeds stay)). Emitted filename is {{feature-slug}}.tech.md. Each **Lands in** line is the file list. Do not add a second list from a code-scope table (Shared/R2 (one file contract)). Binding: additive rules, field tables, interface payloads, state ownership, flows, errors, UI interaction/state/copy tables when used, and each **Lands in** path and symbol. A sketch next to the type it clarifies is binding shape. Chalk wireframes stay advisory. Phase **Approach**, when present, stays advisory. MUST NOT restate Design goals, journeys, Out of scope, layout intent, or wires — cite Design (`see G1 (short name)`, journey title, or path). MUST NOT create a rule solely to reword a goal or attach file paths (R7 (additive rules only)); a refinement uses `see G<n> (short name)` and states only the technical delta. A behaviour {{feature-slug}}.design.md did not decide is a QDn item there (or root ## Open questions as Qn when Design is locked), pointed at with > **Open:** QD1 (short name) or > **Open:** Q1 (short name). Do not fill the gap here. Implementable UI lives in optional ### UI subsections (or Shared / Cross-cutting) — omit unused UI blocks. -->

<!-- Slicing (R3 (four cohesion tests), R4 (shared promotion), R5 (slice antipatterns), R6 (bad slice smells), D6 (shared ui ownership)): when emitting tech and the surface splits beyond one concern, pick slice boundaries that pass all four cohesion tests; promote to Shared only when a second slice depends; shared UI belongs in its own slice or the first slice that needs it — later slices depend on that owner; about two to six slices when split; check Bad slice smells before finish (including UI duplication across slices). Single-concern features collapse to one flat vertical body (no forced SL wrappers). Flat R<m> (short name) stays valid for collapsed tech; multi-slice uses SL<n> (short name) headings, SL<n>/R<m> (short name) local rules, Shared/R<m> (short name) shared rules (R8 (scoped rule ids)). Every citation uses the full form. External boundaries live in the slice lead that owns them, or in Cross-cutting when they span slices — do not emit a system-footprint table. -->

<!-- Agent notes tier (writing-style.md › Agent notes): brief agent-only notes use > **Agent — …:** callouts (D2 (callout family)); nest tables or fences under ### Agent — {{topic}} instead (D1 (subsection label)); MUST NOT default to HTML/details; MUST NOT rename human-primary Rules / Data shapes / UI into Agent subsections (R4 (human sections)). -->

# {{Feature title}} — technical

Technical surface for **{{feature-slug}}**. [{{feature-slug}}.design.md](./{{feature-slug}}.design.md) owns scope, non-goals, glossary, journeys, layout intent, wires, and decisions; cite them in full form (`see D3 (short name)`). Do not restate those Design-owned facts here.

<!-- Before filling shapes, interfaces, persistence, or UI landing paths: read Stack notes for spec docs via Convention lookup (create-spec.md). After this file exists, a package-tree README applies to Lands in paths under that package. There is no walk of a code-scope table. Do not hard-code only root spec_docs/README.md. -->

<!-- include when: a Design-owned wireframe companion or design-tool link helps implementers without pasting layout. -->

**Design reference:** {{`./{{feature-slug}}.wire.html` (Chalk, advisory), design-tool link, or omit}}

<!-- Zones below adapt: omit Shared / Cross-cutting when unused. Multi-concern → ## SL<n> (short name) sections. Single-concern → flat body (same local subsections, no SL wrappers). Heading levels: document title #; zone / slice headings ##; local subsection wrappers ###; individual rules ####. Inclusive Read first ranges: multi-slice → start at a slice ## and end before the next ##; flat body → first content heading through end of file (or through Cross-cutting ## when present). Flat-body plans link the tech file once — do not invent fake SL wrappers. Each slice, and a flat body once at the top, opens with a short description and one boundary sentence before Rules. -->

## Shared

Only items a second slice depends on.

<!-- include when: any type, helper, state atom, storage key, UI component/composable/token, or invariant is used by ≥2 slices. Omit when empty (R4 (shared promotion)). -->

<!-- Callouts (R4 (mirror callers), R2 (omit or pin)): at most one Mirror and one Update callers for Shared. Place after the Shared lead and before Rules. Omit when unused — empty callouts are refused. Before omitting, Writing searches Lands in symbols and nearby tests. When the caller note is a table, use ### Agent — Update callers (writing-style Heavy out). -->

> **Agent — Mirror:** `{{path}}` › `{{symbol}}`. {{One sentence on what to copy. Omit when no nearby pattern.}}

> **Agent — Update callers:**
>
> - `{{path}}` › `{{symbol}}`
>
> {{Omit when no caller must change. One path › symbol per caller.}}

### Rules

<!-- include when: shared additive invariants exist. Binding. Full form Shared/R<m> (short name). A multi-condition rule (precedence, bootstrap, or two inputs) MUST carry a decision table or two input-to-output examples under the rule (R3 (branch evidence)). Single-condition stays a bullet. Omit empty branch tables (R2 (omit or pin)). -->

#### Shared/R1 ({{short name}})

**Lands in:** `{{path}}` › `{{existing symbol, or "new"}}`

- {{The system MUST …}}

> **Agent — Preserve:** {{existing behaviour this rule must not break. Omit the callout when there is nothing to preserve.}}

### Data shapes

<!-- include when: shared types change. Field tables are binding. A sketch next to the type is binding shape. -->

#### {{TypeName}}

**Lands in:** `{{path}}` — {{extend `ExistingSymbol` / new}}

{{purpose}}

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| {{…}} | {{…}} | {{yes / no}} | {{rule, or —}} | {{user / API / derived}} |

### Interfaces

<!-- include when: a shared command, API, or message exists. Omit ### Interfaces when none (R2 (omit or pin)). Each entry lists every Interface entry field in this order: Kind; Lands in; Command or route; Flags; Environment; Parameters; Exit or status; Format markers; Payload; Side effects. Kind is command, API, or message. A filled line MUST be an exact token or `n/a` — paraphrase MUST NOT replace the token (R1 (wire lines)). Format markers appear as literals. Guidance-only edits do not bump SCHEMA_VERSION (R6 (no schema hop)). -->

#### {{Name}}

- **Kind:** {{command / API / message}} · **Lands in:** `{{path}}` › `{{symbol}}`
- **Command or route:** {{exact command or route, or n/a}}
- **Flags:** {{exact flag tokens, or n/a}}
- **Environment:** {{exact variable names, or n/a}}
- **Parameters:** {{name plus position or type, or n/a}}
- **Exit or status:** {{exact codes, or n/a}}
- **Format markers:** {{literal markers, or n/a}}
- **Payload:** {{binding fields}}
- **Side effects:** {{effect, or n/a}}

### State or storage

<!-- include when: shared ownership, keys, or lifecycle. -->

### UI

<!-- include when: shared components, composables, tokens, or UI principles used by ≥2 slices. -->

| Item | Lands in | Usage |
| ---- | -------- | ----- |
| {{name}} | `{{path}}` | {{about 10 words}} |

## SL1 ({{short name}})

<!-- Multi-concern: one ## SL<n> (short name) per slice. Single-concern: drop SL wrappers and use the same ### subsections as a flat body. Include only used local subsections. Before Rules, write a short description and one boundary sentence (G1 (slice lead)). Flat body: put that lead once at the top of the body. -->

{{This slice owns one capability.}}

{{It leaves unrelated work to another slice.}}

<!-- Callouts (R4 (mirror callers), R2 (omit or pin)): at most one Mirror and one Update callers per slice (flat body counts as one). Place after the slice lead and before Rules. Omit when unused — empty callouts are refused. Before omitting, Writing searches Lands in symbols and nearby tests. When the caller note is a table, use ### Agent — Update callers (writing-style Heavy out). -->

> **Agent — Mirror:** `{{path}}` › `{{symbol}}`. {{One sentence on what to copy. Omit when no nearby pattern.}}

> **Agent — Update callers:**
>
> - `{{path}}` › `{{symbol}}`
>
> {{Omit when no caller must change. One path › symbol per caller.}}

### Rules

<!-- include when: this slice has additive domain invariants. Omit entirely when none (R7 (additive rules only)). Flat body may use #### R1 (short name) instead of SL…/R…. A multi-condition rule (precedence, bootstrap, or two inputs) MUST carry a decision table or two input-to-output examples under the rule (R3 (branch evidence)). Single-condition stays a bullet. Omit empty branch tables (R2 (omit or pin)). -->

#### SL1/R1 ({{short name}})

**Lands in:** `{{path}}` › `{{existing symbol, or "new"}}`

- {{The system MUST … — technical delta only; cite see G<n> (short name) when refining a goal}}

> **Agent — Preserve:** {{existing behaviour this rule must not break. Omit when unused.}}

### Data shapes

<!-- include when: types or fields change in this slice. -->

#### {{TypeName}}

**Lands in:** `{{path}}` — {{extend / new}}

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| {{…}} | {{…}} | {{yes / no}} | {{…}} | {{…}} |

<!-- include when: the shape would otherwise be ambiguous. Binding shape for the type it clarifies. -->

```ts
export interface {{TypeName}} {
  // {{fields}}
}
```

### Interfaces

<!-- include when: a command, API, or message is added or changed. Omit ### Interfaces when none (R2 (omit or pin)). Each entry lists every Interface entry field in this order: Kind; Lands in; Command or route; Flags; Environment; Parameters; Exit or status; Format markers; Payload; Side effects. Kind is command, API, or message. A filled line MUST be an exact token or `n/a` — paraphrase MUST NOT replace the token (R1 (wire lines)). Format markers appear as literals. Guidance-only edits do not bump SCHEMA_VERSION (R6 (no schema hop)). -->

#### {{Name}}

- **Kind:** {{command / API / message}} · **Lands in:** `{{path}}` › `{{symbol}}`
- **Command or route:** {{exact command or route, or n/a}}
- **Flags:** {{exact flag tokens, or n/a}}
- **Environment:** {{exact variable names, or n/a}}
- **Parameters:** {{name plus position or type, or n/a}}
- **Exit or status:** {{exact codes, or n/a}}
- **Format markers:** {{literal markers, or n/a}}
- **Payload:** {{binding fields}}
- **Side effects:** {{effect, or n/a}}

### State or storage

<!-- include when: this slice owns state, keys, or lifecycle. -->

| State | Owner | Load | Refresh | Invalidate | Persisted? |
| ----- | ----- | ---- | ------- | ---------- | ---------- |
| {{…}} | `{{path}}` › `{{owner}}` | {{when}} | {{when, or —}} | {{when, or —}} | {{yes / no}} |

### Flows or states

<!-- include when: transitions are non-obvious. -->

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| {{…}} | {{…}} | {{… or —}} | {{…}} | {{… or —}} |

### Errors

<!-- include when: validations or error cases. Binding. -->

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| {{…}} | {{reject / allow / degrade}} | `{{path}}` › `{{fn}}` |

### UI

<!-- include when: this slice has implementable UI beyond Design Experience and states. Omit on non-UI slices. Do not restate Design layout or wires — cite Design reference. Shared UI: own it here if this is the first requiring slice, or cite the owning slice / Shared. -->

**Location / opens from:** {{…}}

**Component:** `{{path}}` — {{extend `ExistingComponent`, or new because: one-line reason}}

#### Interactions

<!-- Binding. Detail beyond Design Experience and states. -->

| Action | Control | Result |
| ------ | ------- | ------ |
| {{action}} | {{control}} | {{result}} |

#### States

<!-- Binding. Write n/a when a state cannot happen. -->

- **Empty:** {{copy and next step}}
- **Loading:** {{… or n/a}}
- **Error:** {{inline or toast, and the copy}}
- **No permission:** {{… or n/a}}
- **Success:** {{feedback, or n/a}}

#### Copy

<!-- include when: the surface has user-facing strings / i18n keys to land -->

| String | i18n key |
| ------ | -------- |
| {{exact copy}} | {{key, or —}} |

#### Components to reuse

<!-- include when: an existing local component is reused (not already in Shared) -->

| Component | Location | Usage |
| --------- | -------- | ----- |
| {{name}} | `{{path}}` | {{about 10 words}} |

## Cross-cutting boundaries and rollout

<!-- include when: multi-slice schema, security, privileges, secrets, build/packaging, compatibility, accessibility, responsive breakpoints, i18n/theming, or authentication / iframe / host UI constraints. Feeds plan Pre-flight / human Close (R11 (crosscut to gates)). Secret names only — never secret values. Prefer agent-owned checks for observable visual/layout/copy; human-owned for auth, host, device, and non-observable behaviour. -->

- **{{Boundary}}.** {{what changes}} · **Maps to:** {{Pre-flight / Ask-before / human Close / Gates}}

## Open questions

<!-- include when: a technical or phase-blocking gap needs a person (G2 (tech meaning), SL2/R1 (tech may hold questions)).
     Blocks-style fields. Use QTn (short name) — Tech sequence, independent of Design QDn and root Qn.
     Omit this section when empty. Priority is high when the answer would change tech or phases; otherwise —. -->

### QT{{n}} ({{short name}}) — {{question in one line}}

- **Priority:** {{high / —}} · **Blocks:** {{phase id, gate, or —}} · **Owner:** {{…}}
- **Options:**
  - **A.** {{…}}
  - **B.** {{…}}
