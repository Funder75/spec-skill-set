---
work_item: n/a
tracker_spec_url: n/a
epic: workflow-template-redesign
---

# Lean template structure

**Kind:** feature
**Epic:** `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md`
**Depends on:** tech-sibling-portfolio

## TL;DR

- **What:** After audience and sibling portfolio are settled, restructure surviving Design / Tech / plan templates (and related writing-style + README seed guidance) so section order matches the primary reader and facts are not restated across layers
- **Why:** S1 (stakeholder design) and S2 (tech portfolio) change who owns content and which files exist; they do not systematically apply fold / cite-once / split to overlapping sections
- **v1 includes:** Section inventory and keep/merge/cite/drop per surviving template under D4 (merge first); cite-once rules in writing-style for cross-doc ownership; epic suggested-spec vs child-spec non-duplication guidance; slim `spec-docs-readme` process copy
- **v1 excludes:** Present? / Depth wiring (S4 (promotion contract)); implement-time phase packet lean (S9 (lean handoff)); inventing new sibling roles; rewriting historical folders in corpus repos

## Source

> `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md` › S3 (lean structure). Chat settled Depth full for routing (not written on Design). Approach B: explicit section maps plus shorten the README seed (not banner-only). D4 (merge first): fold structural overlaps; cite across owning docs. Epic seed stays seed-sized vs full child Design.

## Problem and current behaviour

**In short:** Portfolio and audience are clearer, but templates still invite the same facts in more than one place, and the README seed still copies long process text that drifts.

- **Cross-layer restatement.** Journeys and screen depth can overlap. Bugfix expected behaviour, logic rules, and plan acceptance can restate the same outcomes. Epic suggested-spec prose can repeat what the child Design will own.
- **Skim order still mixed.** Design is stakeholder-first after S1 (stakeholder design), but surviving Tech and plan seeds are not yet reordered as a deliberate audience skim under the investigation’s audience-by-gate decision.
- **Prior bloat work left a gap.** `reduce-spec-bloat` tightened lite omit rules and the tech emit bar. It did not ship fold / cite-once / split maps across surviving templates.
- **Copied process guides drift.** The `spec-docs-readme` seed still carries long How to use / Reading prose. Projects copy it, then age apart from the skill (workflow-template-review finding).

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/templates/spec.md` | Lean Design; journeys + screen depth + wires |
| `skills/spec/templates/business-logic.md` | Rules / workflows; forbids Design restatement |
| `skills/spec/templates/contracts.md` | Types / storage; forbids Design restatement |
| `skills/spec/templates/ui.md` | Tech-only UI; cites Design for layout / wires |
| `skills/spec/templates/implementation-plan.md` | Phases, Done when, Gates; agent-heavy |
| `skills/spec/templates/epic.md` | Suggested-spec seed sections |
| `skills/spec/writing-style.md` | Readers by gate; no cite-once doctrine yet |
| `skills/spec/templates/spec-docs-readme.md` | Role table + long process copy |

## Goals and acceptance criteria

### G1 (section maps) — Each surviving template has an explicit post-lean section map

Source: workflow-template-redesign › S3 (lean structure)

- Every surviving template in scope has a recorded keep / merge / cite / drop map for its sections.
- A reviewer can name that map without reading S4 (promotion contract) or S9 (lean handoff).

### G2 (cite once) — Writing style forbids parallel restatement by default

Source: workflow-template-redesign › S3 (lean structure)

- Writing style states that settled facts must not be re-authored across Design, Tech, and plan by default.
- Authors cite the owning doc (full ID form or path) instead of copying the prose.
- Epic suggested-spec seed versus child Design has explicit non-duplication guidance.

### G3 (audience skim) — Primary skim per gate is shorter and audience-ordered

Source: workflow-template-redesign › S3 (lean structure)

- Design primary skim stays stakeholder-first (already from S1 (stakeholder design)); lean maps do not push agent scaffolding back into that path.
- Tech and plan template section order matches their primary readers (Tech: human + agent; plan: agent-first) without dropping required agent surfaces.
- A reader can finish the primary skim without wading through duplicated context blocks.

### G4 (readme seed) — README seed process text is leaner

Source: workflow-template-redesign › S3 (lean structure)

- The `spec-docs-readme` seed’s process copy is shortened under D1 (approach b).
- The seed remains clearly non-authoritative relative to the skill for process rules (skill wins on conflict).
- Live `spec_docs/README.md` is aligned when it still carries the fat process copy.

## Non-goals

- Present? / Depth contract wiring and Depth removal (S4 (promotion contract)) (later).
- Implement-time phase packet lean (S9 (lean handoff)) (later).
- Diff-only Tech habits (S6 (diff only)), agent-note markup (S7 (agent notes)), plan land-in closeness (S8 (code-close plan)) beyond what section maps require (later).
- Inventing new sibling roles beyond the S2 (tech portfolio) fates.
- Rewriting historical folders in corpus repos to the new lean shape.
- Between-gate analysis checks; tracker / status / converge work.
- Retiring or merging sibling *roles* already settled in S2 (tech portfolio).

## Users and context

- **Primary user:** Spec skill maintainer reshaping templates and writing-style after S1 (stakeholder design) and S2 (tech portfolio)
- **When:** After tech-sibling-portfolio is done; before promotion-contract wiring
- **Who may do this:** Authors maintaining `skills/spec` in this repo

## User journeys

### Stakeholder skims Design without restated Tech

Starting point: A PM or designer opens a new Design doc emitted from the lean Design template.

1. They read TL;DR, problem, goals, journeys, and UI intent in order.
2. They do not hit parallel Tech-owned tables or long agent scaffolding in the primary skim.
3. They accept or reject scope from Design alone.

End state: Design skim matches G3 (audience skim) without losing binding goals and journeys.

Goes wrong when:

- Lean maps reintroduce Doc index / Progress / Depth into Design — fails G3 (audience skim); conflicts with S1 (stakeholder design).
- Journeys and screen depth fully duplicate without cite or merge — fails G1 (section maps), G2 (cite once).

Covers: G1 (section maps), G3 (audience skim)

### Implementer opens Tech and plan without re-reading Design prose

Starting point: Design is accepted. An implementer opens Tech siblings or the plan.

1. They see additive rules, types, or phase steps.
2. Settled Design facts appear as citations, not copied journeys or layout prose.
3. Plan acceptance scenarios cite Design behaviour / journeys instead of restating them in full when cite-once applies.

End state: Tech and plan are usable without a second Design authoring pass.

Goes wrong when:

- Templates still require re-authoring expected behaviour as both logic rules and plan scenarios with no cite path — fails G2 (cite once).

Covers: G2 (cite once), G3 (audience skim)

### New project bootstraps from a short README seed

Starting point: Someone copies or regenerates `spec_docs/README.md` from the seed.

1. They get a short role/path overview and Project conventions placeholders.
2. They are not handed a second full process guide that will drift from the skill.
3. When process questions arise, the skill is the source of truth.

End state: README seed is leaner per G4 (readme seed).

Goes wrong when:

- Seed stays a long How to use / status vocabulary dump — fails G4 (readme seed).

Covers: G4 (readme seed)

## Constraints

- **Preserve:** S1 (stakeholder design) lean Design emit (no Progress / Depth / Doc index on Design). S2 (tech portfolio) sibling fates and UI fold-default. Binding goals, journeys / behaviour lists, Done when, Close, and Gates stay somewhere authoritative.
- **i18n:** n/a
- **Accessibility:** Structure of Design and Tech docs SHOULD stay readable for their primary audiences; no product a11y surface.
- **Security:** n/a
- **Performance:** n/a

## Notes

- **S1 (stakeholder design) and S2 (tech portfolio) shipped.** Stakeholder Design and tech portfolio are archived baselines. This child assumes those fates and does not reopen UI role retirement.
- **Depth full.** Settled for routing in create chat. Not written on lean Design. Gate carries Depth at first Progress write until S4 (promotion contract).
- **Investigation sources.** Redundancy and copied-process findings live under `spec_docs/archive/workflow-template-review/`. Epic G5 (lean structure) is the parent acceptance frame.

## Concerns

- **Vague maps.** If keep/merge/cite/drop stays hand-wavy, implementers will invent section surgery. If left: G1 (section maps) fails and S4 (promotion contract) inherits messy templates. Mitigate with D4 (merge first): fold structural overlaps; cite only across owners.
- **Stage churn.** Section renames can break stage emit guidance. If left unbounded: this child edits stages beyond “match emit guidance” and drifts into S4 (promotion contract) / S9 (lean handoff). Keep stage edits to name/order parity only.

## Proposed solution

**In short:** Inventory surviving templates. Prefer structural merges for overlapping sections (D4 (merge first)); cite across owning docs. Put remaining cite-once rules in writing-style. Shorten the README seed so projects copy less process.

After S1 (stakeholder design) and S2 (tech portfolio), ownership is clear enough to cut parallel prose. Each surviving Design, Tech, plan, and epic seed section gets keep, merge, cite, or drop — with merge preferred where two sections are the same concern (e.g. fold screen depth into journeys; plan acceptance Trace to Design IDs only). Primary skim order follows the gate audience: Design for stakeholders; Tech for human-plus-agent detail; plan for agents first.

Writing style forbids re-authoring settled facts across Design, Tech, and plan by default. Authors cite the owning surface when a second doc still needs the fact. Epic suggested-spec sections stay long enough to seed a child, not long enough to replace the child’s Design.

The README seed drops or compresses long process and status vocabulary. Project conventions stay. The skill remains authoritative when seed text and skill text disagree. Align this repo’s live README when it still mirrors the fat seed.

### Capabilities (v1)

- **Section maps.** Explicit keep / merge / cite / drop per surviving template (G1 (section maps)).
- **Cite-once doctrine.** Writing-style rules plus epic↔child guidance (G2 (cite once)).
- **Audience-ordered skim.** Template section order matches gate readers without dropping agent surfaces (G3 (audience skim)).
- **Lean README seed.** Shortened process copy; skill wins on conflict (G4 (readme seed)).

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/templates/spec.md` | templates | Section map; skim order; cite notes |
| `skills/spec/templates/business-logic.md` | templates | Section map; cite-once alignment |
| `skills/spec/templates/contracts.md` | templates | Section map; cite-once alignment |
| `skills/spec/templates/ui.md` | templates | Section map only; no role reopen |
| `skills/spec/templates/implementation-plan.md` | templates | Section map; agent-first skim |
| `skills/spec/templates/epic.md` | templates | Seed vs child non-duplication |
| `skills/spec/writing-style.md` | writing | Cite-once across Design / Tech / plan |
| `skills/spec/templates/spec-docs-readme.md` | templates | Shorten process copy |
| `spec_docs/README.md` | docs | Align if still fat process copy |
| `skills/spec/stages/*` | stages | Only when section emit names must match |

## Work split

1. **Inventory and section maps.** Covers G1 (section maps), G3 (audience skim). Outcome: keep/merge/cite/drop recorded and applied to surviving templates. Main surface: skill templates.
2. **Cite-once and epic/child guidance.** Covers G2 (cite once). Outcome: writing-style forbids parallel restatement; epic seed vs child rules are explicit. Main surface: writing-style + epic template.
3. **README seed lean.** Covers G4 (readme seed). Outcome: shortened seed process copy; live README aligned if needed. Main surface: README seed (+ live README).
4. **Stage emit parity.** Covers G1 (section maps), G3 (audience skim). Outcome: stages that name sections match the new maps; no Present?/Depth/phase-packet work. Main surface: stage files only as required.

## Glossary

- **Cite-once:** A settled fact lives in one owning doc; other docs point at it instead of copying the prose.
- **Section map:** Per-template list of sections with keep, merge, cite, or drop.
- **Surviving template:** A seed still kept under S2 (tech portfolio) (Design, logic, contracts, optional UI, plan, epic, README seed) — not a new sibling role.

## Decisions

### D1 (approach b) — Section maps plus shorten the README seed

- **Date:** 2026-11-21 · **Area:** lean structure
- **Why:** Audience and portfolio alone do not cut restatement. Banner-only README still leaves drift-prone process copy. Full section maps match epic G5 (lean structure).
- **Rejected:** A — cite-once guidance with light cuts only. C — aggressive merges plus forbidding projects from copying any process text.

### D2 (skill wins readme) — Skill remains process source of truth over the README seed

- **Date:** 2026-11-21 · **Area:** README seed
- **Why:** Copied process guides drift. Shortening helps; an explicit skill-wins rule prevents the seed from becoming a second doctrine.
- **Rejected:** Making the project README the process authority; banner-only with no shortening (Approach A).

### D3 (no role reopen) — Do not reopen S2 (tech portfolio) sibling fates while lean-mapping sections

- **Date:** 2026-11-21 · **Area:** portfolio boundary
- **Why:** S2 (tech portfolio) already set keep/slim/fold-default. This child changes section structure and cite rules, not which roles exist.
- **Rejected:** Using lean maps to retire or merge sibling roles in this folder.

### D4 (merge first) — Prefer structural merges over cite-only for overlapping sections

- **Date:** 2026-11-21 · **Area:** lean structure · **From:** Q1 (merge candidates)
- **Why:** Cite-only leaves two empty headings authors still fill. Merging structural overlaps (fold screen depth into journeys; plan acceptance Trace to Design IDs only; epic seed stays seed-sized vs child Design) removes the dump site. Cite remains the rule across owning docs (Design ↔ Tech ↔ plan), not a substitute for collapsing same-concern sections inside one template.
- **Rejected:** A — cite-once with minimal merges. C — merge only habitual duplicates; cite elsewhere.

## Open questions

None.
