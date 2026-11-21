---
work_item: n/a
tracker_spec_url: n/a
epic: workflow-template-redesign
---

# Tech sibling portfolio

**Kind:** feature
**Epic:** `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md`
**Depends on:** stakeholder-first-design-gate

## TL;DR

- **What:** Inventory `logic`, `contracts`, `ui`, and folded Technical notes; keep, slim, merge, or drop each so Tech supports stakeholder Design without restating it
- **Why:** Promote-time Present? alone does not fix sibling content; today’s `ui.md` mixes Design-owned layout and wires with implementable UI detail
- **v1 includes:** Explicit keep/slim/merge/drop per sibling; tech-only `ui.md` with fold-by-default emit; updates to surviving templates, `tech-specs.md`, and Doc index role copy as needed
- **v1 excludes:** Cross-template cite-once surgery (S3 (lean structure)); Present? / Depth wiring (S4 (promotion contract)); diff-only habits; agent-note markup; plan closeness

## Source

> `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md` › S2 (tech portfolio). Chat settled Depth full for routing (not written on Design). Approach C: slim tech-only `ui.md`, skill role-map UI entry kept, promote defaults to fold / `not needed` unless the tightened emit bar is met. Logic and contracts keep roles with slimming. Restatement defect extends to Design-owned layout, journeys, and wires.

## Problem and current behaviour

**In short:** After stakeholder Design owns scope, journeys, layout intent, and wires, Tech templates and the emit bar still treat UI like a second Design pass.

- **UI overlap.** `templates/ui.md` still asks for journey coverage, layout structure, and wireframe blocks that Design already owns.
- **Weak emit bar.** `tech-specs.md` emits `ui.md` when a surface is new or significantly changed, without requiring implementable detail beyond Design.
- **Restatement gap.** The restatement defect covers goals, journeys, and non-goals, but not layout intent or wires as Design-owned facts.
- **Logic and contracts.** Those siblings already cite Design and hold rules or types. They need slimming guidance, not a new job description.
- **Folded notes.** Technical notes remain the fold home, but role copy still implies UI is a peer sibling as often as logic or contracts.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/templates/ui.md` | Journey table, layout, wires, components, states |
| `skills/spec/templates/business-logic.md` | Rules, workflows, states; cites Design |
| `skills/spec/templates/contracts.md` | Types, commands, storage; cites Design |
| `skills/spec/stages/tech-specs.md` | Emit bar + restatement defect + fold path |
| `skills/spec/templates/spec.md` | Lean Design; Technical notes fold anchors |
| `skills/spec/SKILL.md` | Role map lists `ui.md` as a tech sibling |

## Goals and acceptance criteria

### G1 (sibling fates) — Each tech sibling has an explicit post-redesign fate

Source: workflow-template-redesign › S2 (tech portfolio)

- Every sibling in scope (`logic`, `contracts`, `ui`, folded Technical notes) has a recorded keep, slim, merge, or drop fate.
- A reviewer can name that fate without reading S3 (lean structure) or S4 (promotion contract).

### G2 (ui role) — `ui.md` is tech-only and not a required emit

Source: workflow-template-redesign › S2 (tech portfolio)

- The `ui.md` template holds implementable UI detail only (components, routes or IA, binding interactions and states, i18n keys, implementable a11y).
- It does not re-author Design layout intent, journey prose, or wireframes.
- Promote defaults to fold or `not needed` for UI unless the emit bar in D5 (ui emit examples) is met.
- The skill role-map UI entry remains so a rare sibling emit still has a named land-in.

### G3 (emit match) — Emit bar and templates match the portfolio

Source: workflow-template-redesign › S2 (tech portfolio)

- Sibling emit guidance and surviving templates match the fates in G1 (sibling fates) and G2 (ui role).
- Design-owned content is not re-authored in Tech by default.
- Doc index / Technical notes role copy (where still present on historical Design or fold anchors) describes the post-portfolio jobs.

## Non-goals

- Cross-template section-order / cite-once surgery (S3 (lean structure)) (later).
- Present? / Depth contract wiring and Depth removal (S4 (promotion contract)) (later).
- Diff-only Tech update habits (S6 (diff only)) (later).
- Agent-note callout versus subsection markup (S7 (agent notes)) (later).
- Plan land-in paths or phase-packet lean (S8 (code-close plan), S9 (lean handoff)) (later).
- Inventing a new sibling role beyond the current skill role-map set.
- Rewriting historical folders in corpus repos to the new portfolio shape.
- Merging UI tech detail into `contracts.md` as a substitute sibling.
- Making wireframes binding or moving them back into Tech as the primary home.

## Users and context

- **Primary user:** Spec author or promoter shaping Tech after accepted Design
- **When:** At Design → Tech promote (and when editing surviving tech templates)
- **Who may do this:** Authors maintaining `skills/spec` in this repo

## User journeys

### Promote Tech without restating Design

Starting point: Design is accepted. Layout intent and optional wires live in Design. The author asks to promote to tech specs.

1. The agent applies the portfolio fates and the tightened UI emit bar.
2. Logic or contracts emit only when their bar is still met; otherwise they fold or are `not needed`.
3. UI defaults to fold or `not needed` unless binding interaction or state tables plus component paths exceed Design screen depth (D5 (ui emit examples)).
4. When UI emits, the sibling is tech-only and cites Design for layout and wires.

End state: Tech docs (or folded notes) support implementation without a second Design skim.

Goes wrong when:

- UI emits because a surface changed even though Design already holds all visual intent — fails G2 (ui role), G3 (emit match).
- A sibling restates journeys or wires — fails G1 (sibling fates), G3 (emit match).

Covers: G1 (sibling fates), G2 (ui role), G3 (emit match)

### Review Tech as a human after Design

Starting point: A reviewer opens Tech (or folded Technical notes) after Design acceptance.

1. They see rules, types, or implementable UI detail — not a copy of Design scope and wires.
2. They can tell why a sibling exists from Created because / emit guidance.
3. They do not need S3 (lean structure) cite-once rules to know Design owns layout intent.

End state: Tech is additive. Design remains the stakeholder baseline.

Goes wrong when:

- `ui.md` still leads with journey tables and wireframes — fails G2 (ui role).

Covers: G2 (ui role), G3 (emit match)

## Constraints

- **Preserve:** Existing sibling emit bar for logic and contracts as a starting point; tighten or replace only where this portfolio requires it. Restatement defect stays and expands per D3 (restatement extend).
- **i18n:** n/a for skill markdown; i18n key tables remain a valid tech-only UI section when a product feature needs them.
- **Accessibility:** n/a for skill markdown; implementable a11y notes remain valid tech-only UI content.
- **Security:** n/a
- **Performance:** n/a

## Notes

- **S1 (stakeholder design) archived.** Stakeholder Design lean emit and wire placement already shipped under `stakeholder-first-design-gate`. This child assumes that baseline.
- **Depth full.** Settled for routing in create chat. Not written on lean Design. Gate carries Depth at first Progress write until S4 (promotion contract).
- **Present? values.** This child updates role meaning and emit defaults. The promote-time Present? / Depth contract remains S4 (promotion contract).

## Concerns

- **Fold-default under-emit.** D5 (ui emit examples) is strict; real component work may stay folded and hard to find. If left: G2 (ui role) escape hatch fails in practice. Mitigate by spelling the D5 examples in tech-specs.
- **S3 overlap.** Section-order lean work is deferred, but portfolio cuts will touch some overlapping headings. If left unbounded: this child drifts into S3 (lean structure). Keep cuts to Design restatement and UI job split only.

## Proposed solution

**In short:** Keep three sibling roles. Slim logic and contracts. Make `ui.md` tech-only and fold-by-default. Extend restatement so Design-owned visuals are not rewritten in Tech.

After Design owns stakeholder intent, Tech answers “how do we build it?” Logic keeps rules and workflows. Contracts keep types and persistence. UI keeps only implementable surface detail when that detail earns a file.

Promote guidance defaults UI to fold into Technical notes or `not needed`. Emit `ui.md` only when binding interaction or state tables plus component paths exceed what Design screen depth already stated (D5 (ui emit examples)). The template drops journey restatement, Design-owned layout prose, and wireframe blocks; it cites Design or the companion reference instead.

Doc index / Technical notes role copy and, when needed, the skill role-map wording say UI is optional and tech-only. They do not invent Present? enum changes reserved for S4 (promotion contract).

### Capabilities (v1)

- **Portfolio table.** Explicit fate per sibling (keep / slim / merge / drop) recorded in this Design and applied in templates and tech-specs.
- **Tech-only UI seed.** `templates/ui.md` rewritten for implementable detail only.
- **UI fold-default.** tech-specs defaults UI to fold / `not needed` unless D5 (ui emit examples) is met.
- **Extended restatement defect.** Restating Design layout intent or wires in Tech is a fold-back defect.

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/templates/ui.md` | templates | Tech-only seed; drop Design-owned sections |
| `skills/spec/templates/business-logic.md` | templates | Slim restatement author notes |
| `skills/spec/templates/contracts.md` | templates | Slim restatement author notes |
| `skills/spec/stages/tech-specs.md` | stages | Portfolio emit bar; UI fold-default; restatement extend |
| `skills/spec/templates/spec.md` | templates | Technical notes / role copy as needed |
| `skills/spec/SKILL.md` | skill | Role-map wording if fold-default needs it |
| `skills/spec/templates/spec-docs-readme.md` | templates | Role copy only if it contradicts the portfolio |

## Work split

1. **Portfolio and emit rules.** Covers G1 (sibling fates), G3 (emit match). Outcome: tech-specs states fates, UI fold-default, and extended restatement. Main surface: tech-specs stage + role copy.
2. **UI template rewrite.** Covers G2 (ui role). Outcome: tech-only `ui.md` seed with Design citations for layout and wires. Main surface: UI template.
3. **Logic and contracts slim.** Covers G1 (sibling fates), G3 (emit match). Outcome: author notes forbid Design restatement; roles unchanged. Main surface: logic and contracts templates.

## Glossary

- **Fold-by-default (UI):** At promote, UI Present? starts as fold or `not needed` unless D5 (ui emit examples) is clearly met.
- **Tech-only UI:** Components, routes or IA, binding interactions and states, i18n keys, implementable a11y — not Design layout intent or wires.
- **Sibling fate:** keep, slim, merge, or drop for a tech sibling after this redesign.

## Decisions

### D1 (ui slim fold) — Tech-only `ui.md` with fold-by-default

- **Date:** 2026-11-21 · **Area:** tech siblings / UI
- **Why:** Design already owns layout and wires. Implementable UI still needs a named land-in for rare emits. Fold-default prevents a second Design file.
- **Rejected:** A — always-emit slim `ui.md`. B — retire the UI role and fold-only with no role-map escape hatch.

### D2 (logic contracts keep) — Logic and contracts keep roles with slimming

- **Date:** 2026-11-21 · **Area:** tech siblings
- **Why:** Their jobs already match post-Design Tech. Full redesign is out of scope; restatement cuts are enough.
- **Rejected:** Merge either sibling into Technical notes only; redesign their section models in this child.

### D3 (restatement extend) — Restatement defect covers Design-owned visuals

- **Date:** 2026-11-21 · **Area:** tech-specs / writing
- **Why:** Goals and journeys were already covered. Layout intent and wires must not be re-authored in Tech after S1 (stakeholder design).
- **Rejected:** Leave restatement limited to goals / journeys / non-goals only.

### D4 (portfolio fates) — Explicit fates for v1

- **Date:** 2026-11-21 · **Area:** portfolio
- **Why:** G1 (sibling fates) requires a single recorded map.
- **Fates:**
  - **logic** — keep + slim
  - **contracts** — keep + slim
  - **ui** — keep role + slim template + fold-by-default emit (D1 (ui slim fold))
  - **Technical notes** — keep as fold home (especially default UI)
  - **merge / drop** — none in v1 beyond UI’s default fold path

### D5 (ui emit examples) — UI emit needs binding tables plus paths beyond Design screen depth

- **Date:** 2026-11-21 · **Area:** tech-specs / UI emit bar
- **Why:** A path-only bar (any new component) re-emits for layout work Design already covered. i18n or a11y alone can stay folded without forcing a sibling. Binding interaction or state tables plus component paths that exceed Design screen depth is the rare case that earns `ui.md`.
- **Rejected:** A — emit when any new or changed component path must be named. C — emit when i18n keys or implementable a11y alone would force a long Technical notes fold.
