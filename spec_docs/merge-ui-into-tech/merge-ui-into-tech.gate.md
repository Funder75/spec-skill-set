---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: implementing
phase_status:
  "1": Done
---

# Merge UI into vertical technical spec — gate

## Source

> Chat design session on 2026-12-03 aligning the UI template with `spec_docs/vertical-tech-spec` and `spec_docs/archive/per-file-plan-handoff`. Approach round chose merging implementable UI into `<slug>.tech.md` and retiring `templates/ui.md`. Design updated 2026-12-03: retire Present?, no Design fold, skip-tech via Flow Tech n/a, defer historical UI dual-read. Tech emitted 2026-12-03. Plan written 2026-12-03 (residual SL1 (plan quality) + SL2 (fixture prove)).

## Code scope

| Path | Area | Today | Change |
| ---- | ----- | ----- | ------ |
| `skills/spec/templates/tech.md` | templates | Backend-focused vertical seed | Add optional UI subsection, Design ref, IA/a11y/responsive zones |
| `skills/spec/templates/ui.md` | templates | Separate UI seed with chrome | Remove retired seed |
| `skills/spec/templates/gate.md` | templates | Present? `tech` and `ui` rows | Omit Present? on new gates; Flow Tech n/a for skip |
| `skills/spec/templates/spec.md` | templates | Folded Technical + UI notes | Remove Technical notes (folded) write target |
| `skills/spec/templates/implementation-plan.md` | templates | Slice Read first omits UI notes | Cover UI-in-slice Read first, Approach wiring, and UI gates |
| `skills/spec/SKILL.md` | skill | Role map lists active `.ui.md` + Present? | Mark `.ui.md` historical; drop Present? for new work |
| `skills/spec/stages/create-spec.md` | stages | Lean Present? + Design fold | Lean Design→Plan with Flow Tech n/a; no Present? |
| `skills/spec/stages/tech-specs.md` | stages | Split `tech`/`ui` emit + Present? | Unified emit bar; no Present? write; UI slicing |
| `skills/spec/stages/plan.md` | stages | Present?-first sibling contract | Skip-tech via Flow; UI Read first / Approach |
| `skills/spec/stages/implement.md` | stages | JIT omits UI reminders | UI state/interaction reminders in bounded JIT |
| `skills/spec/stages/audit.md` | stages | Present? sibling checks | Flow Tech n/a + file presence; historical Present? dual-read |
| `skills/spec/stages/fill-conventions.md` | stages | Stack notes cite active `.ui.md` | Cite `<slug>.tech.md`; historical `.ui.md` aside |
| `skills/spec/design-quality.md` | quality | Readiness omits UI-in-tech | Align Read first, UI gates, agent visual checks |
| `skills/spec/analysis-checklist.md` | audit | UI checks target `.ui.md` / Present? | Target `.tech.md` UI; Skipped gate via Flow n/a |
| `skills/spec/writing-style.md` | style | Tech list treats `.ui.md` as active | Single `.tech.md`; historical `.ui.md` |
| `skills/spec/assets/chalk/VOCAB.md` | assets | Cites `<slug>.ui.md` | Cite `<slug>.spec.md` / `<slug>.tech.md` |
| `skills/spec/scripts/fixtures/` | tests | Present? `tech`/`ui`; no UI-in-tech | Strip Present? from new fixtures; UI-in-tech pass |
| `skills/spec/scripts/validate` | tests | Requires/allows Present? tokens | Present? checks only when section exists |
| `skills/spec/templates/spec-docs-readme.md` | docs | Role table + Present? | Single tech sibling; no Present?; skip via Flow |
| `spec_docs/README.md` | docs | Mirrors template README | Sync with updated template README |
| `README.md` | docs | Mentions optional `<slug>.ui.md` | Unified `<slug>.tech.md`; historical `.ui.md` |

## Flow

Stakeholder glance of folder progress. Checkboxes mirror Progress; Progress stays canonical. See this tree’s `README.md` for the lifecycle sequence diagram.

- [x] **Design** — Scope accepted; Design stays the human baseline.
⬇︎ _human gate_
- [x] **Tech docs** — `merge-ui-into-tech.tech.md` written.
⬇︎ _human gate_
- [x] **Plan** — Implementation plan written.
⬇︎ _ai or human gate_
- [ ] **Implementing** — Phases in progress _(current)_.
⬇︎ _human gate_
- [ ] **Archive** — Folder moved when work is finished.

## Phases

| Phase | Name | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ---- | ----- | ---------- | --------------- | ------------- |
| **1** | Quality and fixtures | Low | automated | — | — | n/a |
