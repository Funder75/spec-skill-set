# Analysis checklist

Judgment bar for an audit. Read only when running [stages/audit.md](stages/audit.md).

Do not copy this file into `spec_docs/<slug>/`.

---

## Missing — docs

| Check | Flag when |
| ----- | --------- |
| **Implementer test** | Phase 1 cannot be executed from the plan and its links alone |
| **Progress line** | Prefer gate Progress when present. Flag when gate (or historical Design) Progress disagrees with the files (plan exists while Progress is `design`; folder is archived while Progress is not). Do not require Linear FKs in the body — those live in YAML frontmatter |
| **Present? / Depth** | Prefer gate Present? when present. New work under active `spec_docs/<slug>/` (not archive) with no Present? and no Depth line → Warning only; missing Depth → treat as `full`. New gates use Present? Doc roles `tech` + `ui`; historical three-row `logic` / `contracts` / `ui` tables stay valid (R13 (historical dual-read)) |
| **Required docs** | No `<slug>.spec.md`. No `<slug>.plan.md` once `Progress` is `plan` or later (R9 (helper doc cites)) |
| **Skipped gate** | An implementation plan exists while tech was never recorded as promoted, folded, or `not needed`. Prefer Present? evidence when present. When Present? absent: flag only if Depth is missing or `full`. Do **not** flag when `Depth: lite` (create writes the thin plan with folded / `not needed` tech) or when `Depth: standard` and the doc index shows folded / `not needed` with `Progress: tech` or later |
| **Tech sibling home** | Multi-step rules or types beyond Design are scattered, and neither `<slug>.tech.md` nor historical `<slug>.logic.md` exists, with no `folded →` line pointing at **Technical notes › Technical** (or historical **Rules**). Flag a mix of `<slug>.tech.md` with `<slug>.logic.md` or `<slug>.contracts.md` as Critical (R13 (historical dual-read)) |
| **Optional doc gap** | `<slug>.tech.md` (new) or historical `<slug>.contracts.md` / legacy `<slug>.data.md` (per [SKILL.md](SKILL.md) › Spec docs), or `<slug>.ui.md`, is omitted, Present? / the doc index does not say `folded` or `not needed`, and the only detail is a plan snippet. Do **not** flag when Present? or Depth already says `folded` / `not needed` (lite / standard historical path) |
| **Bad slice smells** | Sliced `<slug>.tech.md` shows a Bad slice smell (Shared dominates, chatty cross-slice cites, god slice, empty goal-wrapper, more than about six slices). Flag as **Warning** only — MUST NOT hard-block the plan stage (R6 (bad slice smells)) |
| **Additive-rule anti-mirror** | A tech rule only rewords a Design goal with no technical delta (R7 (additive rules only)). Prefer drop + cite the goal from plan/Covers |
| **Slice coverage** | Sliced vertical tech is present and a slice appears in no phase or dotted sub-phase **Covers**, or the plan invents a Shared-only / types-only phase (R9 (phases from slices), D10 (slice phase cardinality)). Skip when tech is historical, folded, flat-without-footer, or Present? `not needed` |
| **Cross-cutting map** | Tech has **Cross-cutting boundaries and rollout** and a migration / secret / authentication / stored-data boundary maps to neither Pre-flight, Ask-before, nor human Close / Gates — or a Pre-flight note alone stands in for required human Close (R11 (crosscut to gates)). Skip when no Cross-cutting section exists |
| **Failure modes** | User-facing flows lack empty, error, or permission handling, and there is no explicit n/a |
| **Journeys** | **Feature / missing Kind:** `<slug>.spec.md` has no **User journeys** section and no n/a line, or a user-facing goal appears in no journey. UI-primary features: flag when **Experience and states** is missing before numbered journey steps. **Kind: bugfix (explicit):** do not flag missing journeys or Work split; instead flag when any of Current / Expected / Unchanged behaviour is missing or empty |
| **Proposal lead** | New Design missing `## Proposal` or `## Out of scope`, or still carrying `## TL;DR`, `## Proposed solution`, `## Non-goals`, or default Capabilities |
| **Thin spec** | `<slug>.spec.md` leaves behaviour to be discovered at promote: missing edge cases, journeys (feature / missing Kind) or behaviour lists (bugfix), or decisions a reviewer must accept |
| **Landing sites** | A tech-doc rule, type, or screen state names no file it is expected to change |
| **Journey trace** | **Feature / missing Kind:** an acceptance scenario names no journey step and no `Journey: —`, or `<slug>.ui.md` skips a screen-touching journey step. **Kind: bugfix:** an acceptance scenario has no 1:1 Trace to a behaviour-list item, or the plan has no scenario marked Regression |
| **Acceptance scenarios** | A phase has no `A<phase>.<n>` Given / When / Then |
| **Done when gaps** | A phase has deliverables and no testable Done when |
| **Phase close** | No **Close**, the overview cell differs from the phase line, a scenario has no **Check**, **Check** and the **Gates** owner disagree, or **Close** is `automated` while any owner is `human`. A person-only result ("manual", "eyes", a host the agent cannot run) with **Close** `automated` |
| **Traceability** | A goal ID is in no phase **Covers** line, or **Covers** names an ID the spec does not define |
| **Open vs blocker** | A **Q** item **Blocks** the active phase, or `> **Open:**` points at a question that does |
| **Placeholders** | `{{…}}` or an unaccepted `[SUGGESTION:` left in docs the folder treats as ready |

---

## Missing — implementation

| Check | Flag when |
| ----- | --------- |
| **Deliverable ghost** | The plan cites a file that does not exist and the phase is `Done` |
| **Undocumented surface** | A shipped route, command, table, or screen has no mention in the spec |
| **Phase partial** | A `Done` phase has unchecked Done-when items, or the behaviour is not observable |
| **Dependency** | The spec depends on another slug's outcome that is not in the code |
| **Close-out** | A `Done` or `Reviewing` phase has no **Close-out** record of what was verified. A `Done` phase with a human **Gates** row has no note that a person accepted it. **Kind: bugfix:** a `Done` or `Reviewing` phase with a Regression scenario has no red-before-green evidence (failed without the fix; passed with it) for that scenario |

---

## Conflicts — internal

| Check | Flag when |
| ----- | --------- |
| **Scope** | Goals contradict Out of scope, or a phase delivers an out-of-scope item |
| **Rules** | Within `<slug>.tech.md`, Shared and slice rules disagree; or historical `<slug>.logic.md` disagrees with `<slug>.contracts.md` |
| **Persistence** | Schema disagrees with types in the same tech sibling (`<slug>.tech.md` or historical `<slug>.contracts.md`) |
| **Tech doc decides** | A tech doc settles a behaviour `<slug>.spec.md` does not decide, instead of pointing at a **Q** item |
| **UI vs rules** | `<slug>.ui.md` shows a flow the rules forbid |
| **Plan vs siblings** | Deliverables contradict `<slug>.spec.md` or a resolved decision |
| **Spec drift** | `<slug>.spec.md` scope, Out of scope, or glossary no longer match a sibling |
| **Covers vs goals** | A phase **Covers** a goal the spec does not list and does not say why. Keep goal-ID **Covers** traceability; do not expect a Design **Work split** |
| **Glossary** | The same term means different things across files |
| **Resolved vs Open** | A **D** item and a **Q** item contradict, or two **D** items contradict |
| **Phase order** | A later phase assumes something an earlier phase deferred, and **Depends on** does not say so |
| **Shared-only phase** | Plan invents an unverifiable Shared-only or types-only phase when vertical tech is present (R9 (phases from slices)) |

---

## Conflicts — external

| Check | Flag when |
| ----- | --------- |
| **Sibling spec** | Two active specs claim the same shipping surface |
| **Depends-on** | This spec assumes an outcome the other spec's Out of scope excludes |
| **Project conventions** | The plan's verify steps contradict **Project conventions** in `spec_docs/README.md` |
| **Archive** | An active folder repeats an archived spec and does not say it replaces it |
| **Code scope** | The spec changes a service or package that gate `## Code scope` does not list |

---

## Docs versus code

| Check | Flag when |
| ----- | --------- |
| **Paths** | A deliverable path is wrong or renamed and the plan was not updated |
| **Commands** | Names, payloads, or validation differ from `<slug>.tech.md` (or historical `<slug>.contracts.md` / business rules) |
| **Schema** | Migrations differ from `<slug>.tech.md` or historical `<slug>.contracts.md` |
| **UI** | Components, routes, or copy differ from `<slug>.ui.md` with no note in the plan |
| **Behaviour** | Edge handling differs from `<slug>.tech.md` rules (or historical `<slug>.logic.md` tables) |
| **Status lag** | The code finishes phase N and gate `phase_status` (or historical plan overview) still says `Not started` or `Started` |

**Critical** when behaviour breaks a rule. **Warning** when the docs are stale. **Optimization** when the docs should catch up to a deliberate improvement.

---

## Bloat

| Check | Flag when |
| ----- | --------- |
| **Unjustified new file** | A file exists in code with no `new` deliverable and no one-line reason |
| **Duplicate logic** | A command, helper, or component re-implements something already nearby |
| **Undocumented growth** | Files in the change that the plan never mentions |
| **Over-styled markup** | Markup the project's own styling rules would flag, when the phase touched UI |
| **Thin doc** | `<slug>.tech.md`, `<slug>.ui.md`, or historical `<slug>.contracts.md` / `<slug>.logic.md` only repeats `<slug>.spec.md` or is a couple of filled rows — fold it back |
| **Doc restatement** | A sibling re-explains something another doc owns; a plan Approach pastes a full rule body or re-pastes shapes owned by a cited slice (one-line full-ID reminders are ok) |

---

## Readability

Follow [writing-style.md](writing-style.md). Length alone is not a finding.

| Check | Flag when |
| ----- | --------- |
| **Long table cell** | A table cell holds more than one sentence |
| **Bare ID** | A goal, rule, decision, slice, or question is cited without its short name, for example `G3` instead of `G3 (room order)`, or bare `SL1/R1` / `Shared/R1` without `(short name)` |
| **Hard to skim** | Proposal **What** / **Why** are missing, hold code names, or are not plain-language one-liners; Design does not open on title and Proposal; a section over ~15 lines has no **In short:** line |
| **Empty constraints** | **Constraints** pads with `n/a` rows, or the section is kept when no constraint applies |
| **Shorthand** | An abbreviation is never spelled out, or the text uses invented shorthand or arrow chains |
| **Notes vs concerns** | A note needs action, or a concern does not say what goes wrong if left |

---

## Optimizations

| Check | Consider |
| ----- | -------- |
| **Phase sizing** | More than about five phases with no reason, or a phase that spans unrelated surfaces. See [design-quality.md](design-quality.md) |
| **Phase tier** | A tier with no reason, a reason the deliverables do not support, an overview label that differs from the phase block, or a clear mis-rating. See [Phase tier](design-quality.md#phase-tier) |
| **Phase close** | **Close** `human` with no person check named, or **Close** `automated` on work the tier reason says only a person can verify. See [Phase close](design-quality.md#phase-close) |
| **Phase merge** | Adjacent phases that always ship together and have no separate verify; or one-phase-per-slice when small/coupled slices could combine (D10 (slice phase cardinality)) |
| **Duplication** | The same deliverable in more than one phase or doc |
| **Scope creep** | A phase builds something **Out of scope** excludes |
| **Vague deliverables** | "Add a service" with no path |
| **Stale risk** | A risk already handled by an earlier phase |
| **Deferred work** | A `Deferred` phase with no note of what was dropped |

Optimizations are not blockers unless they hide a Critical or Warning issue.

---

## Evidence

| Vague | Specific |
| ----- | -------- |
| Docs are inconsistent | `<slug>.tech.md` Shared says RESTRICT when children exist; a slice storage table shows `ON DELETE CASCADE` (or historical logic vs contracts disagree the same way) |
| Code doesn't match | The list command filters inactive rows; the visibility table says admins still see them, and the code has no admin branch |
| File bloat | Phase 2 lists one file; the change also adds a single-use helper that is not in the plan |
| Slice / plan gap | Slice `SL2 (checkout)` exists in tech and no phase **Covers** it; or Cross-cutting names a migration with no human Close |

---

## Reviewer habits

1. Read gate Progress / Present? when present; else historical Design Progress / Depth; then `Kind` (missing Depth → `full`; missing Kind → `feature`). That decides how deep to go, which skipped-gate rules apply, and whether Journeys / Journey trace use the feature or bugfix branch. Confirm Design opens on Proposal and Out of scope. When `<slug>.tech.md` is sliced, also check slice coverage, Cross-cutting map, and Bad slice smells (Warnings, non-blocking). Do not open `spec_docs/archive/` unless asked.
2. Write the report in chat. Do not create a canvas or a report file.
3. Build a traceability table when a plan exists.
4. Cite a file and a section. Distinguish draft (`[SUGGESTION: …]`), decided (a **D** item), and blocked (a **Q** item, or `> **Open:** Q1 (short name)` pointing at one).
5. Describe each finding in plain words. A check name from this file is not the explanation.
6. End with one next step.
