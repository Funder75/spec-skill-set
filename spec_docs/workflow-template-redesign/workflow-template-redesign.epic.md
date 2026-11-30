---
work_item: n/a
tracker_spec_url: n/a
linear_project: n/a
linear_project_url: n/a
---

# Workflow template redesign

**Kind:** epic

## TL;DR

- **What:** Redesign Spec Design, Tech, and Implementation so each gate has a clear human versus agent audience, and templates skim without restating the same facts
- **Why:** Corpus review showed mixed audiences, late UI, Depth not matching file shape, heavy re-reading, and redundant sections across Design / Tech / plan
- **v1 includes:** Nine ordered skill-change specs for templates, stages, writing style, tech sibling set, and lean structure
- **v1 excludes:** Between-gate analysis checks; tracker, status, and converge work; Superpowers-level plans; product work in corpus repos

## Source

> Follow-up from `spec_docs/archive/workflow-template-review/` (investigation complete). Gate recommendations and Change backlog in `workflow-template-review.logic.md`. Settled decisions there include audience by gate, optional Design wireframes, Doc index Present? instead of Depth, diff-only change awareness, agent-note shape, plan code closeness, and flow at tech create. Chat approved epic shape and slug `workflow-template-redesign` on 2026-11-21. Chat on 2026-11-21 further: simple wireframes live inline in Design (Chalk/image/Figma are references only; wireframes are not a separate spec doc); add an explicit tech-sibling portfolio pass (including redesign-or-retire of `ui.md`). Chat on 2026-11-21 further: audience and sibling portfolio alone are not enough — add an explicit template restructure / anti-redundancy pass (fold, cite-once, split; cut overlapping sections; easier skim).

## Goals and acceptance criteria

### G1 (stakeholder design) — Non-technicals can own Design before Tech

Source: workflow-template-review › G1 (stakeholder design)

- A product owner, designer, or PM can accept scope, journeys, and UI intent from the Design artifact alone.
- The primary skim path does not require agent scaffolding, implementer paths, or plan Gates.

### G2 (ui pre-tech) — Layout intent and optional wireframes live in Design

Source: workflow-template-review › G2 (ui pre-tech); chat 2026-11-21 (wireframe placement)

- When work has a UI, Design includes layout intent and an optional wireframe (or an equal visual).
- Simple wireframes (ASCII / markdown layout) are written inline in Design. Chalk HTML, images, and Figma (or equal) stay as companion files or links; Design only refers to them.
- Wireframes are not a separate spec document and stay optional and non-binding.
- Tech covers technical UI detail only after Design is accepted.

### G3 (tech portfolio) — Tech siblings match post-Design responsibilities

Source: chat 2026-11-21 (tech docs inventory); workflow-template-review › Tech recommendation

- After stakeholder Design, each tech sibling (`logic`, `contracts`, UI-related surface, folded Technical notes) is explicitly kept, slimmed, merged, or dropped.
- No tech sibling primarily restates Design scope, journeys, layout intent, or inline wireframes.
- `ui.md` is redesigned for tech-only content or retired / folded when it no longer earns a file.

### G4 (emit contract) — Doc index Present? replaces Depth at promote

Source: workflow-template-review › D6 (emit at promote), D10 (emit flags)

- Sibling emit is chosen when promoting Design to Tech.
- Doc index `Present?` is the sibling contract (`yes` / `folded → …` / `not needed` / `pending`).
- The Depth line is removed from the recommended model.

### G5 (lean structure) — Templates cut restatement and skim cleanly

Source: workflow-template-review › Problem (redundancy across layers); G4 (less reread) fold / cite-once / split; chat 2026-11-21 (template restructure)

- Surviving Design, Tech, and plan templates have a deliberate section order for their primary audience.
- Facts that used to repeat (journeys vs UI depth, expected behaviour vs logic rules vs plan acceptance, epic suggested-spec prose vs child specs) use fold, cite-once, or split — not parallel restatement.
- A reader can finish the primary skim without wading through agent scaffolding or duplicated context blocks.
- Copied process-guide bloat in `spec-docs-readme` seeds is reduced or made obviously drift-prone (corpus finding: copied process guides drift).

### G6 (less reread) — Diff-only awareness and leaner phase handoff

Source: workflow-template-review › G4 (less reread), D11 (diff only)

- Default change awareness is reading the diff, not maintaining change logs.
- Tech and Implementation avoid “re-read every sibling on every edit” as the default habit.
- Phase packets stop repeating settled Design context that agents can open by path.

### G7 (ai plan) — Implementation plan is mainly agent-facing

Source: workflow-template-review › G7 (ai implementation), D7 (plan code closeness)

- The plan uses land-in paths and ordered steps.
- Short sketches are allowed; large code blocks are forbidden.
- Detail stays below the Superpowers ceiling.

## Non-goals

- Optional analysis or audit checks between Design, Tech, and Implementation.
- Tracker rewrite, generic tracker naming, `/spec status`, converge / as-built, collaborate tools, and mono-repo interview work (unless a later epic).
- Shipping product features in the corpus repos (smart-home, combat-system-app, ems-frontend, lumen).
- Maintaining long change logs or a second “what changed” surface beyond the diff.
- Implementing all nine suggested specs inside one child folder.
- A second peer skill for planning or TDD.
- Treating wireframes as their own sibling role or suggested-spec surface.
- Rewriting historical specs in other repos to the new lean shape (guidance applies to new/edited folders).

## Suggested specs

### S1 (stakeholder design) — Make Design stakeholder-first

**Slug:** stakeholder-first-design-gate
**Depends on:** —
**Status:** done

- **What:** Reshape the Design template and create stage so non-technicals skim scope, journeys, and UI intent first — including optional wireframes in Design.
- **Why:** Today one document mixes stakeholder decisions with agent routing and implementer paths; UI visuals land at inconsistent gates.
- **v1 includes:** Stakeholder skim path in `templates/spec.md`; create-spec guidance (including reversing “no wireframes in Design” for simple wires); Chalk offer that writes a companion file Design only refers to; writing-style reader update for Design.
- **v1 excludes:** Tech sibling keep/slim/drop (S2 (tech portfolio)); cross-template lean / cite-once surgery (S3 (lean structure)); Depth removal (S4 (promotion contract)); plan template changes; making wireframes binding.

**In short:** Design becomes human-friendly only. Simple wires are inline; external visuals are references. Agent scaffolding moves out of the primary skim or into clearly marked agent surfaces.

Direction from the investigation and chat:

- Audience for Design is non-technical first (workflow-template-review D4 (audience by gate)).
- D5 (wireframes optional): optional, not binding; simple form inline in Design; Chalk/image/Figma referred to only — never a separate spec doc.
- After Tech promote, Design stays a fairly readonly accepted baseline (D9 (design readonly after promote)).
- Prior skill work (`reduce-spec-bloat`, `fewer-human-stops`) did not solve stakeholder-primary Design; this child must say what is still missing.
- Epic-level versus feature-level wireframe placement: decide in the child if the seed leaves a fork.

Likely touched paths: `skills/spec/templates/spec.md`, `skills/spec/stages/create-spec.md`, `skills/spec/writing-style.md`.

**Outcomes:**

- A non-technical reviewer can accept Design (including layout intent / optional wires) without reading logic, contracts, or the plan.
- Create-spec emits a Design artifact whose primary skim matches that audience.
- Simple wireframes may appear inline in Design; Chalk/image/Figma are companion references only.
- Writing style for Design no longer assumes only a developer reader.

### S2 (tech portfolio) — Restructure tech siblings for the redesign

**Slug:** tech-sibling-portfolio
**Depends on:** S1 (stakeholder design)
**Status:** done

- **What:** Inventory `logic`, `contracts`, `ui`, and folded Technical notes; keep, slim, merge, or drop each so Tech supports stakeholder Design without restating it.
- **Why:** Promote-time Present? alone does not fix sibling *content*. Today’s `ui.md` especially mixes Design-owned layout/wires with implementable UI detail and may not earn a file after S1.
- **v1 includes:** Explicit keep/slim/merge/drop per sibling; redesigned or retired `ui.md` (and matching emit bar); updates to surviving templates, `tech-specs.md`, and Doc index role copy as needed.
- **v1 excludes:** Cross-template section-order / cite-once pass (S3 (lean structure)); Present? / Depth contract wiring (S4 (promotion contract)); diff-only habits (S6 (diff only)); agent-note markup rules (S7 (agent notes)); plan closeness (S8 (code-close plan)).

**In short:** Decide what Tech docs exist and what each is for after Design owns scope, journeys, and visual intent.

Direction:

- Tech recommendation: technical decisions, constraints, and technical UI detail only — not Design restatement.
- Existing sibling emit bar and restatement defect stay as starting constraints; this child may tighten or replace them.
- Likely `ui.md` outcome: slim tech-only template (components, routes/IA, binding states/interactions, i18n keys, implementable a11y) **or** retire / default-fold when visual intent already lives in Design.
- `logic` and `contracts` likely keep their roles with slimming / restatement cuts rather than full redesign — confirm in the child.

Likely touched paths: `skills/spec/templates/ui.md` (or removal), `skills/spec/templates/business-logic.md`, `skills/spec/templates/contracts.md`, `skills/spec/stages/tech-specs.md`, `skills/spec/templates/spec.md` (Technical notes / Doc index roles), `skills/spec/SKILL.md` / `templates/spec-docs-readme.md` as needed for the role map.

**Outcomes:**

- Each tech sibling has an explicit post-redesign fate (keep / slim / merge / drop).
- `ui.md` is either a tech-only surface or no longer a required sibling role.
- Emit bar and templates match the new portfolio; Design-owned content is not re-authored in Tech by default.

### S3 (lean structure) — Restructure templates against redundancy and bloat

**Slug:** lean-template-structure
**Depends on:** S2 (tech portfolio)
**Status:** done

- **What:** After audience and sibling portfolio are settled, restructure surviving Design / Tech / plan templates (and related writing-style + README seed guidance) so section order matches the primary reader and facts are not restated across layers.
- **Why:** S1 and S2 change who owns content and which files exist; they do not systematically apply fold / cite-once / split to overlapping sections. Corpus still shows journeys vs UI depth, expected behaviour vs logic vs plan acceptance, and epic prose repeating children.
- **v1 includes:** Section inventory and keep/merge/cite/drop per surviving template; cite-once rules in writing-style; epic suggested-spec vs child-spec non-duplication guidance; slim `spec-docs-readme` process copy (or clear “source of truth is the skill” drift note) for the copied-process-guides finding.
- **v1 excludes:** Present? / Depth wiring (S4 (promotion contract)); implement-time phase packet lean (S9 (lean handoff)); inventing new sibling roles; rewriting historical folders in corpus repos.

**In short:** Make the templates easier to read by cutting bloat and restatement, not only by labeling audiences.

Direction:

- Map each redundancy pattern to fold, cite-once, or split (workflow-template-review G4 (less reread)).
- Optimize primary-skim section order for Design (stakeholder), Tech (human + agent), and plan (agent-first) under D4 (audience by gate).
- Prior `reduce-spec-bloat` Lite skim stays; this child names what is still missing for structure and cross-layer cite-once.
- Process-guide drift may be “shorten the seed” and/or “projects must not fork long process text” — pick one in the child.

Likely touched paths: `skills/spec/templates/spec.md`, surviving tech templates from S2, `skills/spec/templates/implementation-plan.md`, `skills/spec/writing-style.md`, `skills/spec/templates/spec-docs-readme.md`, and stage copy only where section emit guidance must match.

**Outcomes:**

- Each surviving template has an explicit post-lean section map (keep / merge / cite / drop).
- Writing style forbids parallel restatement of settled facts across Design, Tech, and plan by default.
- Primary skim for each gate is shorter and ordered for its audience without losing required agent surfaces.
- README seed process text is leaner or clearly non-authoritative relative to the skill.

### S4 (promotion contract) — Choose siblings with Present? at promote

**Slug:** technical-promotion-contract
**Depends on:** S3 (lean structure)
**Status:** done

- **What:** At Design → Tech promote, choose sibling emit via Doc index `Present?` and drop Depth.
- **Why:** Corpus Depth labels did not match emitted file shape; Doc index already carries emit state.
- **v1 includes:** tech-specs stage contract for the S2 portfolio (as lean-shaped by S3), Doc index Present? guidance in the Design template, and removal of Depth from the recommended path.
- **v1 excludes:** Flow diagram generation (S5 (tech flow)); diff-only guidance (S6 (diff only)); agent-note shape (S7 (agent notes)).

**In short:** Sibling shape is decided at promote. `Present?` values (`yes` / `folded → …` / `not needed` / `pending`) replace the Depth enum for the portfolio S2 settled.

Direction from the investigation:

- D6 (emit at promote) and D10 (emit flags).
- Older folders may still show Depth until this child ships; migration rules belong here or as an explicit non-goal.

Likely touched paths: `skills/spec/stages/tech-specs.md`, `skills/spec/templates/spec.md`, Doc index Present? guidance elsewhere in the skill (SKILL.md / README templates as needed).

**Outcomes:**

- Promote asks for sibling emit via Present?, not a Depth pick.
- New folders do not rely on Depth as the sibling contract.
- Folded versus sibling emit stays explicit in the Doc index for the post-S2 sibling set.

### S5 (tech flow) — Generate a visible flow at tech create

**Slug:** generated-tech-creation-flow
**Depends on:** S4 (promotion contract)
**Status:** done

- **What:** When creating tech docs, generate a small stakeholder-readable flow diagram or checklist.
- **Why:** Non-technicals need a start-to-finish view of Design → Tech → Implementation without reading stage files.
- **v1 includes:** Generation rule in tech-specs, artifact location and update rules, and how Progress/`next` relate without duplicating a second status store.
- **v1 excludes:** Hand-maintained Design-only flow as the sole mechanism; tracker dashboards.

**In short:** Flow visibility appears with tech create (workflow-template-review D8 (flow at tech create)).

Likely touched paths: `skills/spec/stages/tech-specs.md`, and whichever template or logic section holds the generated checklist.

**Outcomes:**

- Creating tech docs produces a small flow diagram or checklist a non-technical can skim.
- The artifact can change as the process changes without becoming a second phase-status store.

### S6 (diff only) — Prefer diffs over change logs in Tech

**Slug:** diff-only-tech-updates
**Depends on:** S4 (promotion contract)
**Status:** done

- **What:** Make reading the diff the default “what changed” habit for Tech updates.
- **Why:** Change logs fight a lean workflow and encourage re-reading restated context.
- **v1 includes:** tech-specs and writing-style guidance that forbids a second changelog surface by default.
- **v1 excludes:** Inventing another lean “what changed” pointer beyond the diff.

Direction from the investigation: D11 (diff only).

Likely touched paths: `skills/spec/stages/tech-specs.md`, `skills/spec/writing-style.md`.

**Outcomes:**

- Agents and humans treat the diff as the default change awareness for Tech.
- No mandatory changelog section is added to tech siblings.

### S7 (agent notes) — Short callouts and heavy agent subsections

**Slug:** tiered-agent-notes
**Depends on:** S4 (promotion contract)
**Status:** done

- **What:** Standardize agent notes: short callouts for brief notes; dedicated subsections for nested tables or fences.
- **Why:** Logic tables and fences nest poorly inside callouts; one-size agent markup hurts skim.
- **v1 includes:** Template and writing-style rules for callout versus subsection choice on surviving tech templates (at least logic and contracts; UI template only if S2 kept one).
- **v1 excludes:** Folded HTML/`details` as the default agent surface.

Direction from the investigation: D12 (agent note shape).

Likely touched paths: `skills/spec/templates/business-logic.md`, `skills/spec/templates/contracts.md`, `skills/spec/writing-style.md` (plus a surviving UI template if S2 kept one).

**Outcomes:**

- Brief agent notes use short callouts.
- Heavy nested tables or fences live in dedicated agent subsections.
- Human skim of Tech is not forced through agent nesting.

### S8 (code-close plan) — Land-in paths and ordered steps in the plan

**Slug:** code-close-implementation-plan
**Depends on:** S4 (promotion contract)
**Status:** done

- **What:** Make the Implementation plan mainly agent-facing: land-in paths, ordered steps, short sketches allowed.
- **Why:** Plans are heavy for humans while still not close enough to code for agents.
- **v1 includes:** Updates to the implementation-plan template and plan stage for closeness bounds under the Superpowers ceiling.
- **v1 excludes:** Large code blocks in the plan; lean phase-handoff mechanics (S9 (lean handoff)).

Direction from the investigation: D7 (plan code closeness), audience reversed for Implementation (D4 (audience by gate)).

Likely touched paths: `skills/spec/templates/implementation-plan.md`, `skills/spec/stages/plan.md`.

**Outcomes:**

- New plans require land-in paths and ordered steps per phase.
- Short sketches are allowed; large code blocks are rejected by guidance or validate where practical.
- Human stops on the plan stay limited to what Design/Tech settled or Close `human` still requires.

### S9 (lean handoff) — Cut repeated phase context at implement

**Slug:** lean-phase-handoff
**Depends on:** S8 (code-close plan)
**Status:** created

- **What:** Slim implement-time phase packets so agents do not re-read settled Design context by default.
- **Why:** Phase packets still repeat context after `reduce-spec-bloat` and `fewer-human-stops`; Close-out text grows.
- **v1 includes:** implement stage and plan-template handoff changes that cite paths instead of restating Design.
- **v1 excludes:** Rewriting historical plans in other repos; changing Close/Gates semantics from prior epics unless required.

Likely touched paths: `skills/spec/stages/implement.md`, `skills/spec/templates/implementation-plan.md`.

**Outcomes:**

- Implement guidance prefers path citations over restating accepted Design prose.
- Phase handoff stays usable for agents without Superpowers-scale dumps.

## Tasks

none
