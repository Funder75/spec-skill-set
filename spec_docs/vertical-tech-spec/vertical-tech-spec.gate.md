---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: design
---

# Vertical technical spec — gate

## Source

> Chat design analysis on 2026-12-03 comparing horizontal two-file logic/contracts cleanup against real feature specs in `/Users/dan/Documents/smart-home` (`tv-tizen-shell`, `tv-glance-home`, `tv-return-home`, `tv-ev-glance`, `tv-home-structure`). Supersedes and removes the unpromoted `spec_docs/logic-contracts-overhaul/` draft (D7 (supersede logic overhaul)). Design-only packet approved in chat on 2026-12-03.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| `skills/spec/templates/tech.md` | templates | Does not exist | New unified three-zone vertical technical template (Shared, Slices, Cross-cutting) with adaptive single-slice collapse |
| `skills/spec/templates/business-logic.md` | templates | Separate logic seed with TL;DR, Created because, Actors, catch-all Conditions | Remove retired seed template (historical `.logic.md` remains dual-readable) |
| `skills/spec/templates/contracts.md` | templates | Separate 9-section horizontal contracts seed | Remove retired seed template (historical `.contracts.md` remains dual-readable) |
| `skills/spec/templates/gate.md` | templates | `Present?` table has 3 rows (`logic`, `contracts`, `ui`) | Update new gate `Present?` seed to 2 tech rows (`tech`, `ui`) while preserving historical 3-row gates |
| `skills/spec/templates/spec.md` | templates | Folded `Technical notes` has `Rules`, `Contracts`, `UI` | Align folded `Technical notes` to `Technical` (matching standalone layout) and `UI` |
| `skills/spec/templates/implementation-plan.md` | templates | `Read first` example cites `.contracts.md`; phase guidance assumes horizontal tech docs | Align `Read first`, `Covers`, `Goal`, `Approach`, and `Pre-flight` comments to vertical slices and Cross-cutting footer |
| `skills/spec/SKILL.md` | skill | Role map lists `.logic.md` and `.contracts.md`; `Present?` names 3 tech roles | Update role map (`<slug>.tech.md` + historical dual-read for `.logic.md`/`.contracts.md`/`.data.md`), IDs (`SL1`, `SL1/R1`, `Shared/R1`), and `Present?` |
| `skills/spec/stages/create-spec.md` | stages | Lean packet references 3-row `Present?` and folded logic/contracts/UI | Update lean-packet `Present?` and folded Technical notes references to `tech` and `ui` |
| `skills/spec/stages/tech-specs.md` | stages | Emit bar for logic/contracts/UI; requires TL;DR and Created because | Unified `tech` emit bar, slicing methodology (4 cohesion tests, anti-patterns, 2+ Shared rule, Bad slice smells), scoped IDs, additive rules, drop TL;DR/Created because for tech |
| `skills/spec/stages/plan.md` | stages | Invents phases from Design only; cherry-picks tech anchors; brief Goal/Covers guidance | Derive phases from slices (Shared lands with first slice), contiguous slice `Read first`, delivery-increment `Goal`, `Approach` contract deduplication, Cross-cutting → `Pre-flight`/`Close: human` |
| `skills/spec/stages/implement.md` | stages | Line-range cites across scattered tech sections | Align `Read first` line-range and JIT reminder guidance to contiguous slices and scoped rule IDs |
| `skills/spec/design-quality.md` | quality | Plan readiness checks horizontal tech docs | Add slice-coverage, Shared-placement, and Cross-cutting → `Pre-flight`/human-gate readiness checks |
| `skills/spec/writing-style.md` | style | Cite-once and flat ID guidance; Tech skim notes | Document `SL1`, `SL1/R1`, `Shared/R1` full forms, Goal-to-Rule anti-mirror rule, and vertical tech skim order |
| `skills/spec/analysis-checklist.md` | audit | Expects `.logic.md`/`.contracts.md`; stale Progress/Depth/doc-index rows | Add Bad slice smells, Goal-to-Rule mirroring, slice coverage, Cross-cutting gate checks; update stale gate/Present? rows; keep historical `.logic.md`/`.contracts.md` compatibility |
| `skills/spec/scripts/validate` | scripts | Extracts flat `[GRDQS][0-9]+` IDs; flags `R1` reuse across slices | Support `SL<n>`, `SL<n>/R<m>`, and `Shared/R<m>` compound IDs (full-form + uniqueness per compound ID) while keeping flat IDs valid |
| `skills/spec/scripts/fixtures/` | tests | Existing gate/plan/design fixtures | Add fixture coverage for vertical `<slug>.tech.md`, compound slice/shared rule IDs, and historical `.logic.md`/`.contracts.md` compatibility |
| `skills/spec/templates/spec-docs-readme.md` | docs | Role table lists `.logic.md` and `.contracts.md`; flat IDs | Update role table (`<slug>.tech.md` + historical roles), `Present?`, and scoped ID examples |
| `spec_docs/README.md` | docs | Mirror of tree README role table and ID notes | Sync with updated `spec-docs-readme.md` |
| `README.md` | docs | Project overview mentioning tech sibling docs | Align tech-doc overview wording to unified vertical `<slug>.tech.md` |

## Flow

Stakeholder glance of folder progress. Checkboxes mirror Progress; Progress stays canonical. See this tree’s `README.md` for the lifecycle sequence diagram.

- [x] **Design** — Scope accepted; Design stays the human baseline _(current)_.
⬇︎ _human gate_
- [ ] **Tech docs** — Technical docs and Present? settled.
⬇︎ _human gate_
- [ ] **Plan** — Implementation plan written.
⬇︎ _ai or human gate_
- [ ] **Implementing** — Phases in progress.
⬇︎ _human gate_
- [ ] **Archive** — Folder moved when work is finished.

## Present?

| Doc | Present? | Reason |
| --- | -------- | ------ |
| logic | pending | Settle at promote to tech specs |
| contracts | pending | Settle at promote to tech specs |
| ui | pending | Settle at promote to tech specs |
