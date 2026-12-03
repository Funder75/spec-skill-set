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
  "3": Not started
---

# Gate and plan redesign — gate

## Source

> Loose idea from `spec_docs/todos.md` (line 9): evaluate `.gate.md` after merging tech and UI docs into one file, rethink how spec progress and metadata are stored, and evaluate how the implementation plan fits in.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| `skills/spec/SKILL.md` | Core skill router | Defines role map, gate progress, dual-read | Retire gate, adopt root/design names, drop dual-read |
| `skills/spec/stages/create-spec.md` | Create stage | Writes `.spec.md` and `.gate.md` | Write `.design.md` and starter `.md` |
| `skills/spec/stages/tech-specs.md` | Tech promote stage | Updates `.gate.md` Flow and Progress | Update `.md` `tech`/`progress`, enforce locked design |
| `skills/spec/stages/plan.md` | Plan stage | Writes `.plan.md`, duplicates gate Phases | Extend `.md` with implementation phases, single table |
| `skills/spec/stages/implement.md` | Implement and archive | Edits both `.gate.md` and `.plan.md` | Edit `.md` only, add design deviation flow |
| `skills/spec/stages/audit.md` | Audit stage | Checks gate, plan overview, dual-read | Audit root `.md`, locked design, single Phases |
| `skills/spec/stages/linear-sync.md` | Linear sync doctrine | Stores FKs on `.gate.md`, checks `.plan.md` | Store FKs on `.md`, trigger on `## Phases` |
| `skills/spec/stages/linear-sync/` | Linear sync hooks | Mirrors `.spec.md` and gate phase status | Mirror `.design.md` and `.md` `## Phases` |
| `skills/spec/templates/` | Spec doc seeds | Separate `gate.md`, `spec.md`, `implementation-plan.md` | Retire `gate.md`, update design and root templates |
| `skills/spec/scripts/validate` | Mechanical validator | Validates gate, overview, legacy dual-read | Validate `.md`, `.design.md`, single `## Phases` |
| `skills/spec/scripts/fixtures/` | Validator fixtures | Gate, overview, and legacy dual-read fixtures | Update fixtures to new root and design model |
| `skills/spec/writing-style.md` | Writing guidance | Describes Design, Gate, Tech, Plan roles | Update roles to Root, Design, Tech |
| `skills/spec/analysis-checklist.md` | Audit checklist | Checks gate and plan consistency | Update checks for root file and locked design |
| `README.md` | Project docs | Documents `.spec.md`, `.gate.md`, `.plan.md` | Document `.md`, `.design.md`, implementation phases |
| `spec_docs/README.md` | Repo spec-docs guide | Lists gate and plan roles and lifecycle | Update role map, lifecycle, and locked-design notes |

## Flow

Stakeholder glance of folder progress. Checkboxes mirror Progress; Progress stays canonical. See this tree’s `README.md` for the lifecycle sequence diagram.

- [x] **Design** — Scope accepted; Design stays the human baseline.
⬇︎ _human gate_
- [x] **Tech docs** — `gate-and-plan-redesign.tech.md` written.
⬇︎ _human gate_
- [x] **Plan** — Implementation plan written _(current)_.
⬇︎ _ai or human gate_
- [ ] **Implementing** — Phases in progress.
⬇︎ _human gate_
- [ ] **Archive** — Folder moved when work is finished.

## Phases

| Phase | Name | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Templates and create emit | High | automated | — | — | n/a |
| 2 | Phases, implement, lock | High | automated | 1 | — | n/a |
| 3 | Routing, validate, docs | High | human | 2 | — | n/a |
