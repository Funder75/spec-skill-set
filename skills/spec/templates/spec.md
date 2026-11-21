---
work_item: {{id, or "n/a"}}
tracker_spec_url: n/a
epic: n/a
---

<!-- Author guidance is in HTML comments. Strip every HTML comment when writing the spec doc. {{…}} is fill-in. Follow writing-style.md in the skill folder. -->

<!-- Section map (Design): keep TL;DR, Source, Problem, Goals, Non-goals, Users; keep User journeys and merge Screen depth into them (bullets under a journey or one short adjacent block); keep Simple wire / Companion (optional under journeys); keep Constraints, Notes, Concerns, Proposed solution, Capabilities, Touched paths, Work split, Glossary, Technical notes (folded), Decisions, Open questions; drop Progress / Depth / Doc index from this emit (they live on <slug>.gate.md). Skim: TL;DR → problem → goals → journeys lead. Same-concern headings in this file → merge (D4); cross-doc facts → cite owner. -->

<!-- This doc is the stakeholder Design overview. TL;DR, problem, goals, journeys, and UI intent lead. Kind and epic (when applicable) are plain body lines. Do not emit Progress, Depth, or a Doc index here — those live on <slug>.gate.md after the first Progress write. Tech docs translate accepted behaviour. Code sketches, per-field type tables, and component props belong in tech siblings or Technical notes (folded), not here. UI tech detail usually folds; emit {{feature-slug}}.ui.md only when the promote emit bar is met. A long {{feature-slug}}.spec.md is fine; a hard-to-skim one is not. Emitted filename is {{feature-slug}}.spec.md (R1 (filename pattern)). -->

# {{Feature title}}

<!-- Kind: feature | bugfix. Chosen at create (explicit as bugfix|feature, one recommend ask on D5 cues, else feature). Missing on older folders → treat as feature. Do not rewrite older folders only to add Kind. -->
**Kind:** {{feature | bugfix}}
<!-- include when: this folder is a child of an epic (frontmatter epic is a slug). Plain body link; omit the line when n/a. -->
**Epic:** {{`spec_docs/<epic-slug>/<epic-slug>.epic.md`, or omit this line}}
**Depends on:** {{`spec_docs/<slug>`, a named external deliverable, or "—"}}

## TL;DR

<!-- required. Exactly these four one-line bullets. No code identifiers. A reader who stops here must not misjudge the scope. -->

- **What:** {{…}}
- **Why:** {{…}}
- **v1 includes:** {{…}}
- **v1 excludes:** {{…}}

## Source

<!-- required. Where this came from: a short note, a document path, or a work-item title plus description. Not the raw work-item payload. Acceptance criteria go under the goals, not here. When this folder was created from an epic (frontmatter epic is a slug), name that epic file and suggested-spec id: spec_docs/<epic-slug>/<epic-slug>.epic.md › S1 (short name). -->

> {{…}}

## Problem and current behaviour

<!-- required. What pain exists today, the current behaviour, and the surfaces it affects. Open with an In short line when the section runs over about 15 lines. Bold lead-ins on bullets. -->

**In short:** {{…}}

- **{{Lead-in}}.** {{…}}

<!-- include when: modules were opened while investigating. Cite only files actually opened. -->

| Path | What it does today |
| ---- | ------------------ |
| `{{path}}` | {{about 10 words}} |

<!-- Kind: bugfix only — emit the three binding lists and Root cause below (or as peer subsections under this heading). Omit User journeys and Work split entirely (not n/a stubs). Kind: feature — omit these lists; keep User journeys and Work split. -->

### Current behaviour

<!-- Kind: bugfix. Binding. Each item: "When … the system …" -->

- When {{…}} the system {{…}}

### Expected behaviour

<!-- Kind: bugfix. Binding. Each item: "When … the system shall …" -->

- When {{…}} the system shall {{…}}

### Unchanged behaviour

<!-- Kind: bugfix. Binding. Each item: "When … the system shall continue to …" -->

- When {{…}} the system shall continue to {{…}}

### Root cause

<!-- Kind: bugfix. Cite only modules opened in Investigate. -->

{{…}}

## Goals and acceptance criteria

<!-- required. Binding. One subsection per outcome. The name in parentheses is 2–4 lowercase words and is used in every citation. Source is the work-item acceptance criterion (for example WI AC2), or —. -->

### G1 ({{short name}}) — {{goal in one line}}

Source: {{…}}

- {{observable acceptance criterion}}

## Non-goals

<!-- required. Binding. Concrete deferrals. Nothing listed here may be built in this spec. Mark a later item with "(later)". Cite the decision behind a deferral in full form. -->

- {{…}}

## Users and context

<!-- required -->

- **Primary user:** {{persona}}
- **When:** {{workflow moment}}
- **Who may do this:** {{roles or permissions}}

## User journeys

<!-- Kind: feature — required. One subsection per journey. Steps are from the user's side, with no code names. A feature with no user-facing flow replaces this section with one line: "n/a — {{why}}".
     Kind: bugfix — omit this whole section (not an n/a stub). Behaviour lists + Root cause replace it. -->

<!-- Screen depth merges here (not a peer dump). UI-primary feature (any goal needs a user-visible change, including copy-only): fold layout regions, main interactions, empty/error states, and glance versus control into the journey steps, or as one short adjacent block under this heading — do not leave a second empty same-concern heading. Optional simple wires (ASCII or markdown layout) and Companion refs may sit under journeys when UI-shaped; they stay advisory and MUST NOT appear in Done when, Gates, or acceptance. Do not paste Chalk HTML, images, or Figma markup here — companions stay files or links Design only refers to. Component props and binding tables belong in Technical notes (folded) by default, or in a rare {{feature-slug}}.ui.md when the promote emit bar is met — not as a second Design pass. Scale layout detail to the change; still name empty or error states when they apply. Skip for bugfix. -->

### {{Journey title}}

Starting point: {{who, and what they want}}.

1. {{step}}
2. {{step}}
3. {{step}}

End state: {{…}}

Goes wrong when:

- {{failure, and the goal that prevents or handles it}}

Covers: {{G1 (short name), …}}

<!-- include when: UI-primary and screen depth is not already folded into the journey steps above. One short adjacent block only — omit for non-UI features. Do not invent a second parallel Screen depth section elsewhere. -->

- **Layout regions:** {{…}}
- **Main interactions:** {{…}}
- **Empty / error:** {{…}}
- **Glance vs control:** {{… or "n/a — only one surface"}}

<!-- include when: UI-shaped and a simple wire helps. Advisory ASCII or markdown layout only. Omit when unused. -->

```text
{{ASCII or markdown layout}}
```

<!-- include when: a Chalk HTML, image, or Figma (or equal) companion exists. Reference only — do not paste companion markup. -->

- **Companion:** {{path or link}}

## Constraints

<!-- required for standard/full: one line each; write n/a when it does not apply.
     Depth lite (R6 (lite constraints)): list only lines that apply — no n/a padding rows. Drop the section only when no line applies. -->

- **Preserve:** {{behaviour that must survive, or n/a}}
- **i18n:** {{… or n/a}}
- **Accessibility:** {{… or n/a}}
- **Security:** {{auth, iframe, data exposure — or n/a}}
- **Performance:** {{… or n/a}}

## Notes

<!-- include when: context a later reader needs. Depth lite (R5 (lite omit empty)): omit this section when empty — do not invent filler. -->

- **{{Lead-in}}.** {{…}}

## Concerns

<!-- include when: something needs a decision or a change. Each item says what would go wrong if it is left, and cites the goal, decision, or question it touches. Depth lite: omit when empty. -->

- **{{Lead-in}}.** {{the problem}}. If left: {{consequence}}.

## Proposed solution

<!-- required. A few short paragraphs. Semi-technical. Not file-level steps. -->

{{…}}

### Capabilities (v1)

<!-- include when: the solution has named capabilities the goals do not already state. Depth lite: omit when empty. -->

- **{{name}}.** {{…}}

## Touched paths

<!-- required. Repo-relative paths this spec changes. A listed path may be read. One row may be "this repo only". -->

| Path | Area | Change |
| ---- | ---- | ------ |
| {{path}} | {{UI / domain / contracts}} | {{about 10 words}} |

## Work split

<!-- Kind: feature — required. Ordered slices for review. The implementation plan turns these into phases. Do not list files, Done when, or acceptance scenarios.
     Kind: bugfix — omit this whole section (not an n/a stub). -->

1. **{{Slice name}}.** Covers {{G1 (short name)}}. Outcome: {{what exists when this slice is done}}. Main surface: {{area — not a file list}}.

## Glossary

<!-- include when: a term is ambiguous, or its code name differs from the spec name. Depth lite (R5 (lite omit empty)): omit when empty. -->

- **{{Term}}:** {{definition}}. In code: {{type or identifier, or omit}}.

## Technical notes (folded)

<!-- include when: a tech doc was folded at promote-to-tech, or lite folded notes at create. One subsection per folded concern. Delete the subsections that were not folded. Omit the whole section when empty (lite R5). Name the file each item lands in, as the tech-doc templates do. -->

### Rules

<!-- Binding. Use MUST, MUST NOT, SHOULD. -->

- **R1 ({{short name}}).** {{…}}

### Contracts

<!-- Field tables are binding. Sketches are advisory. -->

{{…}}

### UI

<!-- Optional fold home for tech-only UI detail when {{feature-slug}}.ui.md is not emitted. Do not restate Design layout intent or wires here. -->

{{…}}

## Decisions

<!-- include when: a choice is settled. Binding. One subsection per decision. No index table. Depth lite: omit when empty. -->

### D1 ({{short name}}) — {{decision in one line}}

- **Date:** {{…}} · **Area:** {{…}}
- **Why:** {{…}}
- **Rejected:** {{alternatives, or omit the line}}

## Open questions

<!-- include when: a decision needs a person. A long list at design is normal (especially full). Depth lite: omit when empty — still record unsettled assumptions as Q or D when they exist. Priority is high when the answer would change later specs, the plan, or other goals; otherwise —. Blocks names the phase or gate that cannot proceed, or —. -->

### Q1 ({{short name}}) — {{question in one line}}

- **Priority:** {{high / —}} · **Blocks:** {{phase 1, a gate, or —}} · **Owner:** {{…}}
- **Options:**
  - **A.** {{…}}
  - **B.** {{…}}
