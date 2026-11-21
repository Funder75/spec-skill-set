---
work_item: n/a
tracker_spec_url: n/a
epic: workflow-template-redesign
---

# Technical promotion contract

**Kind:** feature
**Epic:** `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md`
**Depends on:** lean-template-structure

## TL;DR

- **What:** At Design → Tech promote, choose sibling emit via Doc index Present? and drop Depth
- **Why:** Corpus Depth labels did not match emitted file shape; Doc index already carries emit state
- **v1 includes:** tech-specs stage contract for the S2 (tech portfolio) set (as lean-shaped by S3 (lean structure)), Present? guidance on the folder gate, and removal of Depth from the recommended path
- **v1 excludes:** Flow diagram generation (S5 (tech flow)); diff-only guidance (S6 (diff only)); agent-note shape (S7 (agent notes))

## Source

> `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md` › S4 (promotion contract). Chat settled Depth standard for this child’s routing (not written on Design). Present? lives on `<slug>.gate.md`. Depth is dropped entirely from the recommended model. Create has no lite/standard/full ask (Approach A). Promote proposes Present? rows, then asks approval or edits. Migration is compatibility dual-read of historical Depth only. Investigation: D6 (emit at promote), D10 (emit flags).

## Problem and current behaviour

**In short:** Sibling emit still follows a Depth enum, while lean Design already lost Doc index. Present? was deferred to this child, so promote still has no explicit emit contract on the gate.

- **Depth ≠ file shape.** Create and tech-specs still branch on lite / standard / full. Corpus folders often emitted more or less than the label implied (workflow-template-review).
- **Present? deferred.** After S1 (stakeholder design), Design has no Doc index. The gate holds Progress and Depth, and omits Present? until this child (`D14 (omit present until s4)` in tech-specs).
- **S2 (tech portfolio) / S3 (lean structure) ready, wiring not.** Sibling portfolio and lean templates exist. Promote still chooses emit via Depth paths, not an explicit Present? proposal the author confirms.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/stages/tech-specs.md` | Depth-gated emit; gate omits Present? |
| `skills/spec/SKILL.md` | Depth table; gate Role notes Present? later |
| `skills/spec/stages/create-spec.md` | Depth round; lean Design; gate at Progress |
| `skills/spec/stages/plan.md` | Depth preconditions; gate may carry Depth |
| `skills/spec/templates/spec-docs-readme.md` | Describes Depth on gate; no Present? yet |
| `spec_docs/README.md` | Same Depth / gate copy as the seed |

## Goals and acceptance criteria

### G1 (propose present) — Promote proposes Present? for approval, not a Depth pick

Source: workflow-template-redesign › S4 (promotion contract)

- At Design → Tech promote, the agent analyses Design and the sibling emit bar, then proposes concrete Present? values for each sibling role from S2 (tech portfolio).
- The author only approves or edits that proposal. They do not fill Present? from a blank slate.
- Promote does not ask the author to pick lite / standard / full as the sibling-shape decision.

### G2 (no depth contract) — New folders do not use Depth as the sibling contract

Source: workflow-template-redesign › S4 (promotion contract)

- New folders never write a Depth line on Design or on the gate under the recommended model.
- Create does not run a lite / standard / full Depth round. Session path follows Approach A (promote-only Present?; lean packet when all tech folds / not needed plus thin plan).
- Skill help, README seed, and stage detection describe Present? (and Progress), not Depth, for new work.

### G3 (gate present) — Folded versus sibling emit stays explicit on the gate

Source: workflow-template-redesign › S4 (promotion contract)

- After promote (or when the gate first appears for a lean packet), the gate records Present? as `yes`, `folded → …`, `not needed`, or `pending` for the sibling set from S2 (tech portfolio).
- Folded tech notes stay pointed at Design Technical notes (or equal) via Present?, not implied by a Depth label.
- Design stays free of Progress, Depth, and Doc index (S1 (stakeholder design) preserve).

## Non-goals

- Flow diagram or checklist generation at tech create (S5 (tech flow)) (later).
- Diff-only Tech change awareness (S6 (diff only)) (later).
- Agent-note callout versus subsection shape (S7 (agent notes)) (later).
- Plan land-in closeness (S8 (code-close plan)) and lean phase handoff (S9 (lean handoff)) (later).
- Rewriting historical folders in this repo or corpus repos to strip Depth (compatibility only — D5 (compat only)).
- Restoring a Doc index on lean Design.
- Inventing new sibling roles beyond S2 (tech portfolio).
- Between-gate analysis checks; tracker / status / converge work.

## Users and context

- **Primary user:** Spec skill maintainer wiring promote-time emit after S1 (stakeholder design), S2 (tech portfolio), and S3 (lean structure)
- **When:** After lean-template-structure is done; before later children from S5 (tech flow) through S9 (lean handoff) that assume Present?
- **Who may do this:** Authors maintaining `skills/spec` in this repo

## User journeys

### Author promotes Design to Tech with a proposed Present? matrix

Starting point: Design is accepted. The author asks to promote to tech specs.

1. The agent reads Design and applies the sibling emit bar for logic, contracts, and UI.
2. The agent proposes gate Present? rows (`yes` / `folded → …` / `not needed` / `pending`) with a short reason each.
3. The author approves or edits specific rows — not a blank Present? form, and not a Depth pick.
4. The agent writes siblings or folds per the settled rows and updates the gate (Progress tech; no Depth).

End state: Emit shape matches G1 (propose present) and G3 (gate present).

Goes wrong when:

- Promote asks the author to invent Present? values with no proposal — fails G1 (propose present).
- Promote still asks lite / standard / full as the sibling decision — fails G1 (propose present), G2 (no depth contract).
- Present? is written back onto Design — fails G3 (gate present); conflicts with S1 (stakeholder design).

Covers: G1 (propose present), G2 (no depth contract), G3 (gate present)

### Author creates a lean packet without a Depth round

Starting point: The author creates a small feature where all tech concerns fold or are not needed.

1. Create does not ask lite / standard / full.
2. The session writes lean Design, folds or marks tech not needed, and writes the thin plan when that packet applies.
3. When the gate first appears, Present? rows record folded / not needed (and plan Present? as appropriate). No Depth line is written.

End state: Lean path works under Approach A without a Depth enum (G2 (no depth contract), G3 (gate present)).

Goes wrong when:

- Create still requires a Depth pick to choose the lean packet — fails G2 (no depth contract).
- Gate is created with Depth and no Present? — fails G2 (no depth contract), G3 (gate present).

Covers: G2 (no depth contract), G3 (gate present)

### Maintainer leaves an older Depth folder alone

Starting point: An older folder still has Depth on Design or on the gate.

1. Stages dual-read historical Depth when Present? is absent.
2. No bulk rewrite strips Depth from the corpus in this child.
3. New folders created afterward never write Depth.

End state: Compatibility path holds (D5 (compat only)) without blocking G2 (no depth contract) for new work.

Goes wrong when:

- Stages ignore historical Depth and break old folders — fails migration intent.
- This child rewrites every in-repo folder — violates D5 (compat only) / non-goals.

Covers: G2 (no depth contract)

## Constraints

- **Preserve:** S1 (stakeholder design) lean Design (no Progress / Depth / Doc index on Design). S2 (tech portfolio) sibling fates and UI fold-default. S3 (lean structure) section maps and cite-once. Monotonic Progress semantics. Historical Progress-on-Design and Depth dual-read until a later migration.
- **i18n:** n/a
- **Accessibility:** Gate and stage copy SHOULD stay readable for maintainers; no product a11y surface.
- **Security:** n/a
- **Performance:** n/a

## Notes

- **Epic seed said Design template.** After S1 (stakeholder design), Present? guidance belongs on the gate (D1 (gate present)), not a restored Design Doc index.
- **Depth standard (this folder only).** Settled for create routing of this child. Not written on lean Design. This child’s own Depth is transitional until it ships G2 (no depth contract).
- **Investigation sources.** D6 (emit at promote) and D10 (emit flags) live under `spec_docs/archive/workflow-template-review/`. Epic G4 (emit contract) is the parent acceptance frame.

## Concerns

- **Create rewrite risk.** Dropping the Depth round (Approach A) touches create, plan, stage detection, and help copy. If left vague: implementers keep a shadow Depth ask. Mitigate with explicit “no Depth round” rules and lean-packet criteria in tech-specs / create.
- **Proposal quality.** A weak Present? proposal forces the author to rebuild the matrix. If left: G1 (propose present) fails in practice. Mitigate by requiring emit-bar reasons on each proposed row.

## Proposed solution

**In short:** Put Present? on the gate. Drop Depth from the recommended model. At promote, propose rows from the emit bar, then approve or edit. Keep historical Depth readable; do not rewrite the corpus.

Sibling shape is decided when promoting Design to Tech, not by a create-time Depth enum. The agent builds a Present? proposal for logic, contracts, and UI (and related fold homes) from S2 (tech portfolio) and the emit bar. The author confirms or adjusts. Settled values live on `<slug>.gate.md`. Design stays stakeholder-only.

Create no longer asks lite / standard / full. A lean packet (all tech folded or not needed, thin plan in-session) is a Present?-shaped path when that packet applies, recorded when the gate first appears. Stage detection and help stop teaching Depth for new folders.

Older folders may still show Depth. Stages dual-read Depth when Present? is missing. This child does not migrate those files.

### Capabilities (v1)

- **Propose-then-approve Present?** Promote analysis + confirmation (G1 (propose present)).
- **No Depth on new folders.** Recommended model and create path without Depth (G2 (no depth contract)).
- **Gate Present? table.** Explicit emit / fold / skip / pending for the S2 (tech portfolio) set (G3 (gate present)).
- **Historical Depth dual-read.** Compatibility without corpus rewrite (D5 (compat only)).

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/stages/tech-specs.md` | stages | Propose Present?; drop Depth emit paths |
| `skills/spec/SKILL.md` | skill | Progress / Depth → Present? model |
| `skills/spec/stages/create-spec.md` | stages | Remove Depth round; Approach A path |
| `skills/spec/stages/plan.md` | stages | Preconditions without Depth |
| `skills/spec/stages/implement.md` | stages | Gate / Progress copy if Depth-named |
| `skills/spec/templates/spec-docs-readme.md` | templates | Gate Present?; no Depth for new work |
| `spec_docs/README.md` | docs | Align with seed Present? / Depth copy |
| `skills/spec/scripts/validate` | scripts | Allow gate Present?; Depth compat |

## Work split

1. **Gate Present? contract.** Covers G2 (no depth contract), G3 (gate present). Outcome: gate shape and SKILL / README describe Present?; new folders never write Depth. Main surface: SKILL + gate docs / README seeds.
2. **Promote propose-and-approve.** Covers G1 (propose present), G3 (gate present). Outcome: tech-specs proposes Present? from the emit bar, then writes after approval. Main surface: tech-specs stage.
3. **Create and routing without Depth.** Covers G2 (no depth contract). Outcome: create / plan / stage detection follow Approach A; lean packet recorded as Present?. Main surface: create-spec, plan, SKILL stage detection.
4. **Validate and dual-read.** Covers G2 (no depth contract). Outcome: validate accepts gate Present?; historical Depth still readable. Main surface: validate + stage compat paths.

## Glossary

- **Present?:** Gate (or historical Design Doc index) emit flag: `yes`, `folded → …`, `not needed`, or `pending`.
- **Sibling emit bar:** Default rules in tech-specs for when logic / contracts / UI earn a file versus fold.
- **Lean packet:** Create path where all tech concerns are folded or not needed and a thin plan is written without a separate tech promote.
- **Depth (historical):** Former `lite` / `standard` / `full` label. Dual-read only on older folders after this child ships.

## Decisions

### D1 (gate present) — Present? lives on the folder gate, not Design

- **Date:** 2026-11-21 · **Area:** emit contract
- **Why:** Lean Design must stay free of Doc index (S1 (stakeholder design)). The gate already holds Progress; Present? belongs with that sidecar.
- **Rejected:** Restoring a Doc index on Design; inventing a third status file.

### D2 (drop depth) — Remove Depth from the recommended model

- **Date:** 2026-11-21 · **Area:** emit contract
- **Why:** Depth label ≠ file shape (D10 (emit flags)). Present? is the real sibling contract. Keeping Depth for routing would leave a second, weaker signal.
- **Rejected:** Keeping Depth on the gate for routing only; keeping create-time Depth without persistence.

### D3 (promote only) — No create-time Depth / size ask (Approach A)

- **Date:** 2026-11-21 · **Area:** create path
- **Why:** Sibling shape is decided at promote (D6 (emit at promote)). A create size ask recreates Depth under another name.
- **Rejected:** Thin create ask without Depth persistence (Approach B); seeding Present? on an early gate at create (Approach C).

### D4 (propose approve) — Promote proposes Present? rows; author approves or edits

- **Date:** 2026-11-21 · **Area:** promote UX
- **Why:** Authors should not invent the emit matrix from scratch. Analysis belongs to the agent; judgment belongs to the approve/edit step.
- **Rejected:** Blank Present? questionnaire; silent emit with no human confirm.

### D5 (compat only) — Dual-read historical Depth; do not rewrite the corpus

- **Date:** 2026-11-21 · **Area:** migration
- **Why:** Epic non-goals forbid corpus rewrites. Old folders keep working via dual-read until a later migration.
- **Rejected:** Active in-repo Depth strip in this child; ignoring older Depth lines entirely.

## Open questions

None.
