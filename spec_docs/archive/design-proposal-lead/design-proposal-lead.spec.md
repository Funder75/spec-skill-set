# Design proposal lead

## TL;DR

- **What:** Open every Design spec with a plain-language Proposal and Out of scope section, move all file-path tables to the gate file, and drop the Work split from Design
- **Why:** Stakeholders and designers still hit repeated scope summaries, buried solutions, empty constraint lines, and code-path tables before reaching the actual proposal
- **v1 includes:** Proposal-first Design order with Out of scope; designer experience block; no empty constraint rows; all code paths on the gate for standalone and epic child specs; plan invents phases; Linear summaries read Proposal
- **v1 excludes:** Epic summary redesign; a Design metadata footer; multi-stage backward-compatibility rules or archive migration; acceptance scenarios on the gate; renaming goals or goal IDs

## Problem and current behaviour

**In short:** Moving workflow metadata onto the gate file cleaned up the top of Design, but stakeholders and designers still wade through repeated summaries, code-path tables, and developer-shaped planning slices.

- **Buried proposal.** The proposed solution sits near the bottom of Design, after constraints and concerns. Authors edit it most, yet reviewers find it last.
- **Repeated scope lists.** Summary bullets ("what is included" and "what is excluded") repeat Goals and Non-goals within forty lines and drift out of sync.
- **Code tables on a stakeholder doc.** Both the opened-modules table ("what it does today") and the touched-paths table are developer read-scope, not acceptance scope.
- **Work split belongs in planning.** Ordered delivery slices are implementation-shaped. Bugfixes already omit them, while feature Design still requires them.
- **Clutter for designers and reviewers.** Design still pads Constraints with "not applicable" rows, adds empty source lines under goals, and hides user interface states inside numbered journey steps.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/templates/spec.md` | Opens on summary bullets; buries solution; keeps two code tables and Work split |
| `skills/spec/templates/gate.md` | Holds workflow status, source, flow, and Present?; has no code-scope table |
| `skills/spec/stages/create-spec.md` | Writes summary bullets, code tables, and Work split on Design; skips gate on epic children |
| `skills/spec/stages/tech-specs.md` | Reads touched paths from Design; checks stale summary bullets |
| `skills/spec/stages/plan.md` | Refines Design Work split and reads Design touched paths |
| `skills/spec/stages/implement.md` | Reads touched paths for convention lookup |
| `skills/spec/stages/linear-sync.md` | Builds Linear Abstract from title and summary bullets |
| `skills/spec/analysis-checklist.md` | Audits Design for summary bullets, touched paths, and Work split |
| `skills/spec/writing-style.md` | Opens Design skim on title and summary bullets |

## Goals and acceptance criteria

**In short:** Four goals reshape Design for stakeholders and designers, move all code paths onto the gate for every spec, let planning invent phases, and point Linear summaries at the new Proposal section.

### G1 (proposal lead) — Design opens on Proposal and trims stakeholder noise

- New feature and bugfix Design documents omit the separate summary heading, separate Proposed solution heading, separate Non-goals heading, and default Capabilities subsection.
- New Design documents follow this exact section order:
  1. **Title** (`# <Feature title>`).
  2. **Proposal** (`## Proposal`, required): plain-language **What** and **Why** bullets (one short line each, no code identifiers), short prose, and an optional **Who and when** bullet when a separate Users section is unnecessary.
  3. **Out of scope** (`## Out of scope`, required): concrete deferrals, replacing both the old exclusion bullet and the separate Non-goals section.
  4. **Goals and acceptance criteria** (`## Goals and acceptance criteria`, required): the single binding list of what is included; goal **Source** lines are optional and included only when tracing to a work-item criterion or epic section.
  5. **Users and context** (`## Users and context`, optional): omit when folded into the Proposal **Who and when** bullet.
  6. **Behaviour section** (required, by kind): for features, `## User journeys` (or a one-line explanation when there is no user-facing flow). When a feature changes the user interface, open with a compact **Experience and states** block (surfaces touched, layout regions, default, empty, error, and permission states, copy notes, and wireframe or design-tool links) so designers see visual scope immediately. For bugfixes, `## Problem and expected behaviour` with Current, Expected, and Unchanged behaviour lists plus a plain-language cause.
  7. **Problem and current behaviour** (`## Problem and current behaviour`, optional for features): plain-language context only, omitted when Proposal already covers it, with no file-path table.
  8. **Constraints** (`## Constraints`, optional for all specs): list only constraints that apply; omit "not applicable" padding rows, and omit the section when none apply.
  9. **Concerns** (`## Concerns`, optional): omit when empty.
  10. **Open questions** (`## Open questions`, optional): omit when empty.
  11. **Notes** (`## Notes`, optional): omit when empty.
  12. **Decisions** (`## Decisions`, optional): omit when empty.
  13. **Glossary** (`## Glossary`, optional): omit when empty.
  14. **Technical notes (folded)** (`## Technical notes (folded)`, optional): preceded by a horizontal rule and a one-line stop cue telling non-technical readers the stakeholder section has ended.

### G2 (code scope on gate) — All code-path tables live on the gate for every spec

- New Design documents carry no Touched paths table, no "what it does today" file-path table, and no code-module Root cause table (bugfix module paths land on the gate or in folded technical notes).
- Every feature or bugfix create — both standalone specs and child specs created from an epic — writes a design-stage gate file (`<slug>.gate.md`) seeded with `## Code scope` (`Path`, `Area`, `Today`, `Change`).
- Writing the design-stage gate on epic child specs removes the temporary `epic` frontmatter exception on Design; epic children still stop at the design stage with no tech siblings and no plan in that turn.
- Create, tech promotion, plan, implement, fill-conventions, audit, and the three tech templates read code scope from gate `## Code scope`.

### G3 (no design work split) — Plan invents phases directly from Design

- New feature Design omits Work split, matching bugfix Design.
- Plan invents phases from Goals, User journeys or bugfix behaviour lists, and settled Concerns or Decisions.
- Early delivery-slice thoughts may stay in Notes or Open questions until planning.
- Audit checks no longer expect or compare against a Design Work split.

### G4 (abstract proposal) — Linear summaries follow Proposal on specs

- For feature and bugfix specs, Linear Abstract and stale-description warnings use the title and `## Proposal` (What, Why, and short prose) rather than the old summary heading.
- For epic overviews, Linear Abstract continues to use the epic summary section until a later epic redesign.
- Creating a child spec from an epic maps the epic seed's What and Why bullets into child `## Proposal`, its exclusions into child `## Out of scope`, and its inclusions plus outcomes into child `## Goals and acceptance criteria`.

## Non-goals

- Redesigning epic overview summaries (later)
- Adding a Design metadata footer (already replaced by the gate file)
- Multi-stage backward-compatibility dual-read or rewriting archived folders — deferred to a future versioned spec-update command; see D6 (defer migration)
- Moving Concerns or Open questions to the top of Design or adding a top "needs review" callout
- Placing acceptance scenarios, Done when, Gates evidence, or Close-out on the gate file
- Renaming Goals or changing goal citation rules
- Renaming the implementation plan's per-phase Approach section

## Users and context

- **Primary user:** Product manager, designer, or stakeholder reviewing Design scope; spec author creating or promoting a spec
- **When:** Creating and accepting Design, promoting to tech specs or a plan, auditing a folder, or syncing Linear descriptions
- **Who may do this:** Anyone using `/spec` in this repository, and agents running the skill stages

## User journeys

**In short:** Stakeholders review Proposal and Out of scope without seeing code tables; designers see visual states up front; authors get a consistent gate with Code scope for every spec; planning and Linear sync read the new homes cleanly.

### Stakeholder or designer reviews Design

Starting point: A non-technical reviewer or designer opens `<slug>.spec.md` without opening the gate or plan.

1. They read the title, the Proposal What and Why opener, and short prose.
2. They check Out of scope and Goals to verify boundaries without seeing repeated lists.
3. On a user-interface change, a designer reads the Experience and states block and wireframe link before scanning journeys.
4. They stop cleanly at the divider before any folded technical notes and never see file-path tables, empty constraint lines, or work-split slices.

End state: Scope and design intent are accepted from Design alone.

Goes wrong when:

- Summary bullets, code-path tables, Work split, or empty constraint rows appear on Design — fails G1 (proposal lead), G2 (code scope on gate), or G3 (no design work split).

Covers: G1 (proposal lead), G2 (code scope on gate), G3 (no design work split)

### Author creates a standalone or epic-child spec

Starting point: An author runs ordinary create or creates a child spec from an epic.

1. The author approves the Design shape in chat.
2. Create writes the Proposal-led Design file with no code tables, no Work split, and no frontmatter metadata.
3. In the same turn, create writes `<slug>.gate.md` with workflow metadata and `## Code scope` filled from investigation.
4. For an epic child, create stops at the design stage with no tech siblings and no plan.

End state: Both standalone and epic-child folders share the exact same quiet Design and gate-with-Code-scope structure.

Goes wrong when:

- An epic child still delays its gate or writes temporary `epic` metadata onto Design — fails G2 (code scope on gate).
- Code scope is missing on the new gate — fails G2 (code scope on gate).

Covers: G1 (proposal lead), G2 (code scope on gate), G3 (no design work split)

### Promoting, planning, and syncing Linear

Starting point: Design is accepted and the author promotes to tech specs, creates a plan, or runs Linear sync.

1. Tech promotion, planning, implementation, and convention lookup read `## Code scope` from the gate.
2. Planning invents phases directly from Goals, journeys or behaviour lists, and Decisions without looking for a Work split.
3. Linear sync builds a spec's Abstract from its title and Proposal, while leaving epic Abstracts unchanged.

End state: Downstream stages and Linear sync operate on the new Design and gate structure with zero leftover references to removed sections.

Goes wrong when:

- Tech promotion, audit, or a tech template still asks for Design Touched paths or Work split — fails G2 (code scope on gate) or G3 (no design work split).
- Linear Abstract still expects the old summary heading on a spec — fails G4 (abstract proposal).

Covers: G2 (code scope on gate), G3 (no design work split), G4 (abstract proposal)

## Constraints

- **Preserve:** Quiet Design (no workflow metadata, source headers, progress, or tracker identifiers on Design); gate ownership of progress and phase status; existing epic summary layout until a later epic redesign; existing archived folders remain untouched.
- **Security:** Never write secret values into Design, gate, plan, or Linear descriptions.

## Concerns

- **Temporary shape lag during rollout.** This Design file still uses the current repository template headings until implementation lands. If left unnoted: a reviewer might copy this file's headings instead of following G1 (proposal lead) — treat the numbered list in G1 (proposal lead) as the target shape.
- **Spec-versus-epic Abstract split.** Specs read Proposal while epics still read their summary section. If left unclear in `linear-sync.md`: an agent could refresh the wrong heading on an epic — document the split explicitly under G4 (abstract proposal).

## Proposed solution

Reorder and slim the Design template so stakeholders and designers read the proposal, boundaries, goals, and visual experience first, while moving every file-path table onto the gate file under `## Code scope`. Make the design-stage gate universal across standalone and epic-child specs so Code scope always has one home and Design never needs temporary metadata. Update every stage, template, audit checklist, and validator check forward-only, leaving a single grace note in `SKILL.md` for older untouched folders until a future versioned migration command ships.

## Touched paths

**In short:** Every template, stage, checklist, validator check, and guide that creates, reads, audits, or documents Design headings, Touched paths, Work split, or epic child gates.

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/templates/spec.md` | domain | Proposal lead, Out of scope, designer states, no code tables or Work split |
| `skills/spec/templates/gate.md` | domain | Add `## Code scope` table (`Path`, `Area`, `Today`, `Change`) |
| `skills/spec/templates/business-logic.md` | domain | Read gate Code scope instead of Design Touched paths |
| `skills/spec/templates/contracts.md` | domain | Read gate Code scope instead of Design Touched paths |
| `skills/spec/templates/ui.md` | domain | Read gate Code scope instead of Design Touched paths |
| `skills/spec/templates/spec-docs-readme.md` | domain | Update Design, gate Code scope, and child-gate role notes |
| `skills/spec/stages/create-spec.md` | domain | Emit Proposal and Out of scope; write gate Code scope for standalone and child specs |
| `skills/spec/stages/tech-specs.md` | domain | Read gate Code scope; stale Proposal or goals refresh note |
| `skills/spec/stages/plan.md` | domain | Invent phases without Work split; read gate Code scope |
| `skills/spec/stages/implement.md` | domain | Read gate Code scope for convention lookup |
| `skills/spec/stages/fill-conventions.md` | domain | Cite gate Code scope in multi-tree lookup note |
| `skills/spec/stages/linear-sync.md` | domain | Abstract uses Proposal on specs; child epic lookup uses gate frontmatter |
| `skills/spec/stages/linear-sync/link-document.md` | domain | Abstract content and refresh rules use Proposal on specs |
| `skills/spec/analysis-checklist.md` | domain | Audit Proposal, Out of scope, gate Code scope, no Work split or empty constraints |
| `skills/spec/writing-style.md` | domain | Update Design skim path and plain-language opener rules |
| `skills/spec/SKILL.md` | domain | Role map, Kind shape, Code scope section, child gate rule, migration grace note |
| `skills/spec/scripts/validate` | domain | Scope Proposal and Code scope checks; read child epic links from gate |
| `skills/spec/scripts/fixtures/` | domain | Update active fixtures and add Proposal plus Code scope coverage |
| `README.md` | domain | Overview of Proposal lead, Out of scope, gate Code scope, and no Work split |
| `spec_docs/README.md` | domain | Mirror updated role notes from the README template |

## Work split

1. **Proposal-led Design template and stakeholder rules.** Covers G1 (proposal lead), G4 (abstract proposal). Outcome: Design template, writing style, create-spec emit rules, epic child seeding, and Linear Abstract use Proposal and Out of scope with designer states and trimmed noise. Main surface: Design template, create-spec, writing style, Linear sync.
2. **Gate Code scope, universal child gates, and downstream stages.** Covers G2 (code scope on gate), G3 (no design work split). Outcome: gate template seeds Code scope for both standalone and epic-child specs; tech promotion, plan, implement, fill-conventions, tech templates, audit checklist, validator, fixtures, and README guides point to gate Code scope and drop Design Work split. Main surface: gate template, downstream stages, audit checklist, validator, docs.

## Decisions

**In short:** Six settled choices cover the section name, the Out of scope merge, moving all code paths onto the gate, dropping Work split, writing gates for epic children, and deferring old-folder migration.

### D1 (proposal name) — Lead section is Proposal

- **Date:** 2026-12-02 · **Area:** design
- **Why:** Clearly tells a stakeholder what they are reading and avoids colliding with the implementation plan's per-phase Approach heading.
- **Rejected:** Approach, The change, What changes, Solution, Direction, Overview

### D2 (intro in proposal) — Proposal opens with What and Why, followed by Out of scope

- **Date:** 2026-12-03 · **Area:** design
- **Why:** Keeping only What and Why in Proposal, moving all exclusions into a single Out of scope section right below it, and letting Goals own everything in scope eliminates three-way scope duplication.
- **Rejected:** Keep four summary bullets plus a separate Non-goals section; drop summary bullets completely

### D3 (code scope on gate) — All code-path tables move to gate Code scope

- **Date:** 2026-12-03 · **Area:** gate
- **Why:** Agents need code paths and current-role notes from design creation, while stakeholders and designers should not see file-path tables on Design.
- **Rejected:** Keep Touched paths or opened-modules tables on Design; wait until plan Deliverables

### D4 (no design work split) — Plan invents phases without Design Work split

- **Date:** 2026-12-02 · **Area:** plan
- **Why:** Delivery slices are implementation-shaped and unnecessary for Design scope acceptance.
- **Rejected:** Keep required feature Work split on Design

### D5 (child gate at create) — Epic child specs write a design-stage gate at create

- **Date:** 2026-12-03 · **Area:** gate
- **Why:** Gives epic children a clean home for Code scope immediately and removes the temporary `epic` frontmatter exception on Design. Children still stop at the design stage without tech siblings or a plan.
- **Rejected:** Keep delaying child gates and leave child specs without Code scope until first promote

### D6 (defer migration) — Keep stages forward-only and defer migration to `/spec update`

- **Date:** 2026-12-03 · **Area:** compatibility
- **Why:** Very few unarchived specs exist today, so multi-stage dual-read rules add heavy maintenance cost for little benefit. Versioned migration belongs in a future `/spec update` command; `validate` scopes new checks to Proposal-led folders so untouched older folders and archive stay green.
- **Rejected:** Maintain formal dual-read rules across every stage for old summary and Touched paths layouts
