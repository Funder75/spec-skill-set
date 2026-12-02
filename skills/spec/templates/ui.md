<!-- Author guidance is in HTML comments. Strip every HTML comment when writing the doc. {{…}} is fill-in. Follow writing-style.md in the skill folder. -->

<!-- Section map (UI): keep Design reference, TL;DR; keep Principles, Information architecture (beyond Design screen depth only); keep Surface / Interactions / States, Copy, Components to reuse when used; keep Accessibility, Responsive (beyond Design constraints only); drop journey tables / layout prose / wire blocks (do not reintroduce); cite → Design for layout/wires; role / emit bar cite → S2 (tech portfolio) + tech-specs — section map only, no role reopen. Skim: Design reference + surfaces before optional a11y/responsive. -->

<!-- Seed basename ui.md stays on disk (R6). Emitted filename is {{feature-slug}}.ui.md. Emit only when the UI sibling emit bar is met (binding interaction/state tables plus component paths beyond Design screen depth); otherwise fold into Technical notes or mark not needed. Write this after reading each module in {{feature-slug}}.gate.md ## Code scope. This sibling is tech-only: components, routes or IA, binding interactions and states, i18n keys, implementable a11y. Cite Design (or a Design-owned companion such as ./{{feature-slug}}.wire.html) for layout intent and wires — do not re-author them here. Do not restate journey tables or Design-owned layout prose. Do not reintroduce journey/layout/wire dump sections. Each surface names the component file it is expected to change, and the existing component when there is one. Follow the patterns already in those files. Interactions and states are binding; paths are advisory. A behaviour {{feature-slug}}.spec.md did not decide is a Q item there, pointed at with > **Open:** Q1 (short name). Do not fill the gap here. -->

<!-- Agent notes tier (writing-style.md › Agent notes): brief agent-only notes use > **Agent — …:** callouts (D2 (callout family)); nest tables or fences under ### Agent — {{topic}} instead (D1 (subsection label)); MUST NOT default to HTML/details; MUST NOT rename human-primary Surfaces into Agent subsections (R4 (human sections)). -->

# {{Feature title}} — UI

> Created because: {{one line — implementable UI detail beyond Design screen depth}}

Implementable UI for **{{feature-slug}}**. [{{feature-slug}}.spec.md](./{{feature-slug}}.spec.md) owns scope, journeys, layout intent, and wires; cite them in full form (`see D3 (short name)`). Do not restate Design-owned layout or wireframes here.

Read **Stack notes for spec docs** in `spec_docs/README.md` before filling this file. Do not guess component props.

**Design reference:** {{`./feature-slug.wire.html` (Chalk, advisory), Figma link, screenshot path, or "none" — cite for layout and wires; do not paste Design layout prose or wire markup into this file}}

## TL;DR

<!-- required. At most three one-line bullets. -->

- {{…}}

## Principles

<!-- include when: a constraint is specific to this feature's implementable UI. Do not restate general UI rules or Design layout intent. -->

- {{…}}

## Information architecture

<!-- include when: routes or locations go beyond what Design screen depth already stated. -->

| Surface | Route / location | Route name | Auth | Iframe | Change |
| ------- | ---------------- | ---------- | ---- | ------ | ------ |
| {{view or panel}} | {{path, or where it opens from}} | {{ROUTE_NAMES value, or —}} | {{required / opt-out / —}} | {{behaviour, or n/a}} | {{what changes}} |

## {{Surface}}

<!-- required. Repeat this section per surface that needs implementable detail beyond Design. -->

**Location / opens from:** {{…}}

**Component:** `{{path}}` — {{extend `ExistingComponent`, or new because: one-line reason}}

### Interactions

<!-- Binding. Detail beyond Design screen depth. -->

| Action | Control | Result |
| ------ | ------- | ------ |
| {{action}} | {{control}} | {{result}} |

### States

<!-- Binding. Write n/a when a state cannot happen. Name the component or composable that renders or sets the state when it is not the surface component. -->

- **Empty:** {{copy and next step}}
- **Loading:** {{… or n/a}}
- **Error:** {{inline or toast, and the copy}}
- **No permission:** {{… or n/a}}
- **Success:** {{feedback, or n/a}}

### Copy

<!-- include when: the surface has user-facing strings / i18n keys to land -->

| String | i18n key |
| ------ | -------- |
| {{exact copy}} | {{key, or —}} |

### Components to reuse

<!-- include when: an existing component is reused -->

| Component | Location | Usage |
| --------- | -------- | ----- |
| {{name}} | `{{path}}` | {{about 10 words}} |

## Accessibility

<!-- include when: focus, labels, or reduced motion need implementable detail beyond Design Constraints -->

- {{…}}

## Responsive

<!-- include when: a breakpoint or mobile deferral changes implementable behaviour beyond Design -->

- {{…}}
