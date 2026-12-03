---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: design
---

# Logic and contracts overhaul — gate

## Source

> Chat analysis on 2026-12-03 reviewing `skills/spec/templates/business-logic.md`, `skills/spec/templates/contracts.md`, and `spec_docs/todos.md` line 9 (Goals in plan and Rules mirroring), following the pattern of `spec_docs/archive/design-proposal-lead/` and `spec_docs/archive/per-file-plan-handoff/`. Design-only packet approved in chat on 2026-12-03.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| `skills/spec/templates/business-logic.md` | templates | TL;DR, Created because, Actors, Mermaid+steps, catch-all Conditions, legacy comments | Slim header, additive-only Rules slices, opt-in Mermaid, cross-rule matrix, clean comments |
| `skills/spec/templates/contracts.md` | templates | 9 sections, triple summaries, rigid TS table, split Commands/External contracts | Slim header, optional index, adaptive Data shapes, unified Interfaces, merged Storage/Migration |
| `skills/spec/templates/spec.md` | templates | Folded Technical notes › Rules and Contracts brief hints | Align folded Rules and Contracts hints with standalone templates |
| `skills/spec/stages/tech-specs.md` | stages | Requires TL;DR and Created because; 3-rule logic emit bar; stale non-goals wording | Tighten logic emit bar; drop TL;DR/Created because for logic & contracts; validation split; read-slice rule |
| `skills/spec/stages/plan.md` | stages | Brief phase Goal and Covers guidance | Clarify phase Goal as delivery increment and Covers for additive rules only |
| `skills/spec/writing-style.md` | style | Cite-once and Tech reader notes | Add Goal-to-Rule anti-mirror rule and updated Tech skim order |
| `skills/spec/analysis-checklist.md` | audit | Doc restatement without Goal-mirror check; stale Progress/Depth/doc-index rows | Flag Goal-to-Rule mirroring; update stale gate/Present? rows |
| `skills/spec/templates/spec-docs-readme.md` | docs | Tech sibling role descriptions | Align logic and contracts role wording if needed |
| `spec_docs/README.md` | docs | Mirror of tree README role descriptions | Align logic and contracts role wording if needed |
| `README.md` | docs | Project overview | Align tech-doc overview wording if needed |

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
