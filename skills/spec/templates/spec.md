<!-- Author guidance is in HTML comments. Strip every HTML comment when writing the spec doc. {{…}} is fill-in. Follow writing-style.md in the skill folder. -->

<!-- Section map (Design): keep Proposal, Out of scope, Goals; keep Users (optional), User journeys with Experience and states for UI-primary (or bugfix Problem and expected behaviour), optional Problem and current behaviour (features), Constraints (only when they apply), Notes, Concerns, Decisions, Open questions, Glossary, Technical notes (folded); drop TL;DR, Proposed solution, Non-goals, Capabilities, Touched paths, Work split, and Path / What it does today tables from this emit (quiet Design, R3 (quiet design), D9 (metadata on gate); code paths live off Design). Skim: title → Proposal → Out of scope → Goals → journeys or behaviour. Same-concern headings in this file → merge (D4); cross-doc facts → cite owner. -->

<!-- This doc is the stakeholder Design overview. Proposal, Out of scope, goals, journeys or behaviour, and UI intent lead. Do not emit Kind, Epic, Depends on, Source, Progress, Depth, Present?, Doc index, or tracker FK YAML here — those live on <slug>.gate.md (every feature/bugfix create, including create-spec-for, writes the gate with Design and Code scope). Tech docs translate accepted behaviour. Code sketches, per-field type tables, and component props belong in tech siblings or Technical notes (folded), not here. UI tech detail usually folds; emit {{feature-slug}}.ui.md only when the promote emit bar is met. A long {{feature-slug}}.spec.md is fine; a hard-to-skim one is not. Emitted filename is {{feature-slug}}.spec.md (R1 (filename pattern)). -->

# {{Feature title}}

## Proposal

<!-- required. Lead section. Plain-language What and Why (one short line each, no code identifiers), short prose, and optional Who and when when Users and context is omitted. -->

- **What:** {{…}}
- **Why:** {{…}}

{{Short prose: what changes for the reader, in plain words.}}

<!-- include when: Users and context is omitted. -->

- **Who and when:** {{persona and workflow moment}}

## Out of scope

<!-- required. Binding. Concrete deferrals. Replaces the old exclusion bullet and the separate Non-goals section. Nothing listed here may be built in this spec. Mark a later item with "(later)". Cite the decision behind a deferral in full form. -->

- {{…}}

## Goals and acceptance criteria

<!-- required. Binding. One subsection per outcome. The name in parentheses is 2–4 lowercase words and is used in every citation. Source is optional — include only when tracing to a work-item acceptance criterion or an epic section. -->

### G1 ({{short name}}) — {{goal in one line}}

<!-- include when: tracing to a work-item criterion or epic section. -->

Source: {{…}}

- {{observable acceptance criterion}}

## Users and context

<!-- include when: not already covered by Proposal Who and when. Omit when folded into that bullet. -->

- **Primary user:** {{persona}}
- **When:** {{workflow moment}}
- **Who may do this:** {{roles or permissions}}

## User journeys

<!-- Kind: feature — required. One subsection per journey. Steps are from the user's side, with no code names. A feature with no user-facing flow replaces this section with one line: "n/a — {{why}}".
     Kind: bugfix — omit this whole section (not an n/a stub). Use Problem and expected behaviour instead. -->

<!-- UI-primary feature (any goal needs a user-visible change, including copy-only): open with Experience and states before numbered journey steps. Cover surfaces, layout regions, default / empty / error / permission states, copy notes, and companion wireframe or design link. Optional simple wires (ASCII or markdown layout) stay advisory and MUST NOT appear in Done when, Gates, or acceptance. Do not paste Chalk HTML, images, or Figma markup here — companions stay files or links Design only refers to. Component props and binding tables belong in Technical notes (folded) by default, or in a rare {{feature-slug}}.ui.md when the promote emit bar is met. Scale layout detail to the change. Skip for bugfix. -->

<!-- include when: UI-primary. Required before numbered journey steps. -->

### Experience and states

- **Surfaces:** {{…}}
- **Layout regions:** {{…}}
- **Default / empty / error / permission:** {{…}}
- **Copy notes:** {{…}}
- **Companion:** {{path, design-tool link, or omit}}

### {{Journey title}}

Starting point: {{who, and what they want}}.

1. {{step}}
2. {{step}}
3. {{step}}

End state: {{…}}

Goes wrong when:

- {{failure, and the goal that prevents or handles it}}

Covers: {{G1 (short name), …}}

<!-- include when: UI-shaped and a simple wire helps. Advisory ASCII or markdown layout only. Omit when unused. -->

```text
{{ASCII or markdown layout}}
```

## Problem and expected behaviour

<!-- Kind: bugfix — required. Binding lists plus a plain-language cause (no code-module path table on Design).
     Kind: feature — omit this whole section; use optional Problem and current behaviour below when needed. -->

### Current behaviour

<!-- Kind: bugfix. Binding. Each item: "When … the system …" -->

- When {{…}} the system {{…}}

### Expected behaviour

<!-- Kind: bugfix. Binding. Each item: "When … the system shall …" -->

- When {{…}} the system shall {{…}}

### Unchanged behaviour

<!-- Kind: bugfix. Binding. Each item: "When … the system shall continue to …" -->

- When {{…}} the system shall continue to {{…}}

### Cause

<!-- Kind: bugfix. Plain language. Module-level paths belong off Design. -->

{{…}}

## Problem and current behaviour

<!-- Kind: feature — optional. Plain-language context only when Proposal does not already cover it. No file-path table.
     Kind: bugfix — omit; use Problem and expected behaviour above. -->

**In short:** {{…}}

- **{{Lead-in}}.** {{…}}

## Constraints

<!-- optional for all specs. List only constraints that apply. Do not write n/a padding rows. Omit the whole section when none apply. -->

- **Preserve:** {{behaviour that must survive}}
- **i18n:** {{…}}
- **Accessibility:** {{…}}
- **Security:** {{auth, iframe, data exposure}}
- **Performance:** {{…}}

## Concerns

<!-- include when: something needs a decision or a change. Each item says what would go wrong if it is left, and cites the goal, decision, or question it touches. Omit when empty. -->

- **{{Lead-in}}.** {{the problem}}. If left: {{consequence}}.

## Open questions

<!-- include when: a decision needs a person. A long list at design is normal. Omit when empty — still record unsettled assumptions as Q or D when they exist. Priority is high when the answer would change later specs, the plan, or other goals; otherwise —. Blocks names the phase or gate that cannot proceed, or —. -->

### Q1 ({{short name}}) — {{question in one line}}

- **Priority:** {{high / —}} · **Blocks:** {{phase 1, a gate, or —}} · **Owner:** {{…}}
- **Options:**
  - **A.** {{…}}
  - **B.** {{…}}

## Notes

<!-- include when: context a later reader needs. Omit when empty. -->

- **{{Lead-in}}.** {{…}}

## Decisions

<!-- include when: a choice is settled. Binding. One subsection per decision. No index table. Omit when empty. -->

### D1 ({{short name}}) — {{decision in one line}}

- **Date:** {{…}} · **Area:** {{…}}
- **Why:** {{…}}
- **Rejected:** {{alternatives, or omit the line}}

## Glossary

<!-- include when: a term is ambiguous, or its code name differs from the spec name. Omit when empty. -->

- **{{Term}}:** {{definition}}. In code: {{type or identifier, or omit}}.

---

<!-- One-line stop cue for non-technical readers before any folded technical notes. -->

Stakeholder section ends here. Technical notes below are optional for implementers.

## Technical notes (folded)

<!-- include when: a tech doc was folded at promote-to-tech, or lite folded notes at create. Precede with the horizontal rule and stop cue above. One subsection per folded concern. Delete the subsections that were not folded. Omit the whole section when empty. Name the file each item lands in, as the tech-doc templates do.
     Fold homes for new work: Technical (standalone slice or flat tech layout — replaces separate Rules + Contracts) and UI (FoldedTechnicalNotes). Historical folders may still use Rules / Contracts / UI subsection names until convert. -->

### Technical

<!-- Binding additive rules, shapes, interfaces, state, flows, and errors when tech was folded. Use MUST, MUST NOT, SHOULD. Flat R<m> (short name) is fine here. Field tables are binding; sketches are advisory. -->

{{…}}

### UI

<!-- Optional fold home for tech-only UI detail when {{feature-slug}}.ui.md is not emitted. Do not restate Design layout intent or wires here. -->

{{…}}
