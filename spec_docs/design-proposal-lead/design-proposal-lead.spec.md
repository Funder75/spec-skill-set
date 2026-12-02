# Design proposal lead

## TL;DR

- **What:** Lead Design with a Proposal section, move code paths to the gate, and drop Work split from Design
- **Why:** Stakeholders still hit TL;DR overlap, buried solution text, and implementer tables before the living proposal
- **v1 includes:** `## Proposal` with What/Why/includes/excludes intro plus prose; Design section reorder; gate `## Code scope`; no Design Work split; plan invents phases; Linear Abstract on Proposal for `.spec.md`; dual-read for older folders
- **v1 excludes:** Epic TL;DR redesign; Design Meta footer; corpus rewrite; scenarios or Done when on the gate; renaming Goals or G# cites

## Problem and current behaviour

**In short:** Quiet Design removed routing chrome, but the living proposal is still late, TL;DR duplicates goals, and Touched paths / Work split stay implementer noise on the stakeholder doc.

- **Buried solution.** Proposed solution sits after constraints and concerns. Authors rewrite it most; stakeholders find it last.
- **TL;DR drift.** Separate What / Why / includes / excludes often restates Goals and Non-goals and goes stale.
- **Code table on Design.** Touched paths is agent read-scope, not acceptance scope. It fights quiet Design.
- **Work split foreshadows the plan.** Ordered slices and main surfaces belong with planning, not Design acceptance. Bugfix already omits Work split; feature Design still requires it.
- **Deferred sibling.** Gate control plane shipped metadata off Design and left this reorder out of scope.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/templates/spec.md` | Quiet Design; TL;DR first; Proposed solution late; Touched paths + Work split |
| `skills/spec/templates/gate.md` | Control plane; Source / Flow / Present?; no Code scope |
| `skills/spec/stages/create-spec.md` | Seeds TL;DR; writes Touched paths on Design; requires feature Work split |
| `skills/spec/stages/plan.md` | Phases may refine Design Work split |
| `skills/spec/stages/linear-sync.md` | Abstract = title + TL;DR on overview files |
| `skills/spec/writing-style.md` | Design skim opens on title and TL;DR |

## Goals and acceptance criteria

### G1 (proposal lead) — Design opens on Proposal

Source: Cursor plan `spec_template_reorder` › Settled · chat approval

- New Design has no separate `## TL;DR` and no `## Proposed solution`.
- New Design opens with `## Proposal`: required What / Why / v1 includes / v1 excludes bullets, then short prose, then optional Capabilities.
- Section order matches the settled Design body order (Proposal → goals → non-goals → users → journeys or bugfix problem → optional feature problem → constraints → concerns → open questions → notes → decisions → glossary / folded tech).

### G2 (code scope on gate) — Code paths leave Design

Source: Cursor plan › Settled · chat approval

- New Design has no Touched paths table.
- New gates seed `## Code scope` (path / area / change) from design create.
- Create, plan, and implement read Code scope from the gate (dual-read historical Design Touched paths until touched).

### G3 (no design work split) — Plan invents phases

Source: Cursor plan › Settled · chat approval

- New feature Design has no Work split section (same as bugfix today).
- Plan invents phases from Goals, journeys or bugfix behaviour lists, and settled Concerns / Decisions — not from a Design Work split.
- Early delivery-slice talk may land in Notes or Open questions until plan.

### G4 (abstract proposal) — Tracker Abstract follows Proposal on specs

Source: Cursor plan › Companion updates

- For `.spec.md`, Abstract and stale-description refresh use the Proposal intro (and title), not TL;DR.
- For `.epic.md`, Abstract still uses TL;DR until a later epic redesign.
- Create-spec epic→child seed maps the four bullets into the child Proposal intro.

### G5 (compat dual-read) — Older folders keep working

Source: gate-control-plane posture · Cursor plan out of scope

- Missing Proposal → treat historical TL;DR + Proposed solution when present.
- Missing gate Code scope → treat historical Design Touched paths when present.
- Archive corpus is not rewritten in this folder.

## Non-goals

- Epic TL;DR → Proposal redesign (later)
- A Design `## Meta` footer (superseded by the gate)
- Rewriting historical or archived folders
- Putting acceptance scenarios, Done when, Gates evidence, or Close-out on the gate
- Renaming Goals or changing G# citation rules
- Renaming plan-phase Approach

## Users and context

- **Primary user:** Spec author or stakeholder reviewing Design scope
- **When:** Creating or accepting Design; planning phases; refreshing Linear Abstract
- **Who may do this:** Authors using `/spec` in this repo; agents running skill stages

## User journeys

### Stakeholder accepts Design

Starting point: A non-technical reviewer opens Design only.

1. They read the title and Proposal intro bullets.
2. They skim Proposal prose, goals, and journeys (or bugfix behaviour lists).
3. They do not need Code scope, Work split, or routing chrome to accept scope.

End state: Scope acceptance does not require the gate or the plan.

Goes wrong when:

- A separate TL;DR returns, or Proposed solution stays buried — fails G1 (proposal lead).
- Touched paths or Work split return on Design — fails G2 (code scope on gate) / G3 (no design work split).

Covers: G1 (proposal lead), G2 (code scope on gate), G3 (no design work split)

### Author creates a feature folder

Starting point: An author creates a feature or bugfix with ordinary create.

1. They approve Design shape in chat as today.
2. Create writes lean Design led by Proposal (no TL;DR, Touched paths, or Work split).
3. Create writes the gate with Code scope filled from investigate, plus Source / Flow / Present?.
4. They review Design for scope; they open the gate when they need code footprint or progress.

End state: Folder has Proposal-led Design and a design-stage gate with Code scope.

Goes wrong when:

- Create still writes TL;DR, Touched paths, or Work split on Design — fails G1 (proposal lead), G2 (code scope on gate), or G3 (no design work split).
- Code scope is missing on a new gate — fails G2 (code scope on gate).

Covers: G1 (proposal lead), G2 (code scope on gate), G3 (no design work split)

### Plan from accepted Design

Starting point: Design is accepted. The author promotes to plan (or continues a lean packet).

1. Plan invents phases from Goals and journeys (or bugfix lists), not from a Design Work split.
2. Gate Phases appears on plan write as today.
3. Convention lookup uses gate Code scope (or dual-read historical Design Touched paths).

End state: Packets exist without requiring a Design Work split.

Goes wrong when:

- Plan stage still requires Design Work split — fails G3 (no design work split).

Covers: G3 (no design work split), G2 (code scope on gate)

### Linear Abstract tracks Proposal

Starting point: A `.spec.md` folder is linked to a Tracker Spec.

1. Link or refresh builds Abstract from the title and Proposal intro.
2. Epic overviews still use TL;DR for Abstract.
3. A Proposal or goals change can stale the description the same way TL;DR did.

End state: Spec Abstract matches the living Proposal skim.

Goes wrong when:

- Abstract still requires TL;DR on `.spec.md` — fails G4 (abstract proposal).

Covers: G4 (abstract proposal)

## Constraints

- **Preserve:** Quiet Design (no Kind / Epic / Depends / Source / tracker YAML on Design); gate control-plane homes from gate-control-plane; epic TL;DR until a later redesign
- **i18n:** n/a
- **Accessibility:** n/a
- **Security:** Never write secret values into Design, gate, plan, or Linear
- **Performance:** n/a

## Notes

- **Prior deferral.** Archived gate-control-plane excluded Lead with Approach / TL;DR→Approach and kept TL;DR + Proposed solution in place for that v1.
- **Name rejection.** Approach was rejected: opaque for stakeholders and collides with plan-phase Approach.
- **Cursor plan.** Settled choices lived in Cursor plan `spec_template_reorder` before this folder.

## Concerns

- **Dogfood lag.** This Design itself still uses TL;DR / Touched paths / Work split until implement lands. If left: reviewers may confuse current emit with the target shape — mitigate by reading Goals, not this file’s headings, as the target.
- **Abstract split.** Specs and epics use different Abstract targets. If left: agents may refresh the wrong section on epics — document the split in linear-sync (G4 (abstract proposal)).

## Proposed solution

- **Proposal lead.** Replace TL;DR + Proposed solution with one `## Proposal`: required intro bullets, then short prose, optional Capabilities. Reorder high-churn Design sections so Proposal and goals lead.
- **Code scope.** Move the coarse path table to gate `## Code scope`. Retarget create / plan / implement reads. Dual-read historical Design Touched paths.
- **No Design Work split.** Feature Design matches bugfix: no Work split. Plan invents phases from Goals and journeys (or behaviour lists).
- **Abstract.** Retarget `.spec.md` Abstract to Proposal intro; keep epic TL;DR until epic redesign.
- **Compat.** Dual-read old shapes; no corpus rewrite.

### Capabilities (v1)

- **Proposal section.** Required intro bullets + prose; Linear Abstract and create seed target.
- **Gate Code scope.** Design-stage path / area / change table on the gate.
- **Plan without Work split.** Phase invent from Design goals and journeys.
- **Dual-read.** Historical TL;DR + Proposed solution; historical Design Touched paths.

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/templates/spec.md` | domain | Proposal lead; new order; drop Touched paths / Work split |
| `skills/spec/templates/gate.md` | domain | Seed `## Code scope` |
| `skills/spec/stages/create-spec.md` | domain | Proposal seed; Code scope on gate; no Work split |
| `skills/spec/stages/plan.md` | domain | Invent phases without Design Work split; Code scope lookup |
| `skills/spec/stages/implement.md` | domain | Code scope / Touched paths dual-read |
| `skills/spec/stages/linear-sync.md` | domain | Abstract → Proposal on `.spec.md` |
| `skills/spec/stages/linear-sync/link-document.md` | domain | Abstract source for specs |
| `skills/spec/writing-style.md` | domain | Skim path Proposal → goals → journeys |
| `skills/spec/SKILL.md` | domain | Role map and Design overview blurb |
| `skills/spec/templates/spec-docs-readme.md` | domain | Document Proposal / Code scope roles |
| `skills/spec/scripts/validate` | domain | Quiet Design / Code scope checks as needed |
| `skills/spec/scripts/fixtures/` | domain | Fixtures for Proposal-led Design + gate Code scope |
| `README.md` | domain | Overview: Proposal lead, Code scope, no Design Work split |
| `spec_docs/README.md` | domain | Tree README role notes |

## Work split

1. **Proposal Design template.** Covers G1 (proposal lead), G4 (abstract proposal). Outcome: `templates/spec.md` and create-spec / writing-style / Abstract use Proposal; epic→child seeds Proposal intro; epic Abstract stays TL;DR. Main surface: spec template, create-spec, linear-sync, writing-style.
2. **Code scope and no Work split.** Covers G2 (code scope on gate), G3 (no design work split), G5 (compat dual-read). Outcome: gate seeds Code scope; Design drops Touched paths and Work split; plan invents phases; dual-read notes and fixtures land. Main surface: gate template, plan, implement, validate, fixtures, README seeds.

## Decisions

### D1 (proposal name) — Lead section is Proposal

- **Date:** 2026-12-02 · **Area:** design
- **Why:** Tells a stakeholder what the section is; avoids collision with plan-phase Approach
- **Rejected:** Approach; The change; What changes; Solution; Direction; Overview

### D2 (intro in proposal) — Fold TL;DR bullets into Proposal

- **Date:** 2026-12-02 · **Area:** design
- **Why:** Keep the skim target without a second heading that drifts from the living proposal
- **Rejected:** Drop the four bullets entirely; keep a separate `## TL;DR`

### D3 (code scope on gate) — Touched paths become gate Code scope

- **Date:** 2026-12-02 · **Area:** gate
- **Why:** Agents need durable read-scope from design create; stakeholders should not see it on Design
- **Rejected:** Keep Design tail; wait until plan Deliverables only

### D4 (no design work split) — Plan invents phases without Design Work split

- **Date:** 2026-12-02 · **Area:** plan
- **Why:** Delivery slices are implementation-shaped; Design acceptance does not need them
- **Rejected:** Keep required feature Work split on Design
