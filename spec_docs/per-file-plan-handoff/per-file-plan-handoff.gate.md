---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
phase_status:
  "1": Not started
  "2": Not started
---

# Per-file plan handoff — gate

## Source

> Chat research on splitting implementation plans per phase versus Alternative A (single plan file, per-touched-file Approach with inline rule reminders, line-range cites, and chat-only JIT brief compilation). Settled in create: design-only packet, Approach 1 (keep Deliverables binding, per-file advisory Approach, chat-only JIT context, pointer-only Linear).

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| `skills/spec/templates/implementation-plan.md` | templates | Ordered Approach steps; no per-file block shape | Add per-file Approach guidance and inline rule reminders |
| `skills/spec/stages/plan.md` | stages | Approach contract requires paths and short sketches | Require per-file grouping and one-line rule citations |
| `skills/spec/stages/implement.md` | stages | Heading-only Phase brief cites; no JIT context | Add line-range cites and bounded JIT brief context |
| `skills/spec/stages/linear-sync/tracker-phases.md` | linear | Mirrors Phase brief fields as pointer body | Keep pointer parity; exclude ephemeral JIT context |
| `skills/spec/design-quality.md` | quality | Approach good/bad table under Superpowers ceiling | Add per-file intent and rule-reminder quality examples |
| `skills/spec/SKILL.md` | skill | Implement read-set names active phase and Read first | Note line-range scoped reads during implement |
| `skills/spec/analysis-checklist.md` | audit | Audits deliverables, close-out, and doc restatement | Align audit checks with per-file Approach bounds |
| `skills/spec/writing-style.md` | style | Cite-once and agent-first plan reader notes | Clarify one-line rule reminders under cite-once |
| `skills/spec/templates/spec-docs-readme.md` | docs | Describes plan packet role | Refresh plan role wording if needed |
| `spec_docs/README.md` | docs | Tree README plan role description | Mirror README template wording if needed |
| `README.md` | docs | Project overview of plan packets and handoff | Update overview if plan handoff wording changes |

## Flow

Stakeholder glance of folder progress. Checkboxes mirror Progress; Progress stays canonical. See this tree’s `README.md` for the lifecycle sequence diagram.

- [x] **Design** — Scope accepted; Design stays the human baseline.
⬇︎ _human gate_
- [x] **Tech docs** — Technical docs and Present? settled.
⬇︎ _human gate_
- [ ] **Plan** — Implementation plan written _(current)_.
⬇︎ _ai or human gate_
- [ ] **Implementing** — Phases in progress.
⬇︎ _human gate_
- [ ] **Archive** — Folder moved when work is finished.

## Present?

| Doc | Present? | Reason |
| --- | -------- | ------ |
| logic | yes | six rules + serial-dispatch workflow; lands in plan/implement/Linear stages |
| contracts | folded → [Technical notes › Contracts](./per-file-plan-handoff.spec.md#contracts) | line-range cite + JIT block shapes; too small for a sibling |
| ui | not needed | non-UI skill/process feature |

## Phases

| Phase | Name | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ---- | ----- | ---------- | --------------- | ------------- |
| **1** | Per-file Approach contract | Medium | automated | — | — | n/a |
| **2** | Dispatch ranges and JIT | Medium | automated | 1 | — | n/a |
