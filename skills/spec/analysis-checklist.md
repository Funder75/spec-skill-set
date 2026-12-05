# Analysis checklist

Judgment bar for an audit. Read only when running [stages/audit.md](stages/audit.md).

Do not copy this file into `spec_docs/<slug>/`.

---

## Missing — docs

| Check | Flag when |
| ----- | --------- |
| **Implementer test** | Phase 1 cannot be executed from the root packets and their links alone |
| **Progress line** | Prefer root frontmatter `progress` when present. Flag when Progress disagrees with the files (Phases exist while Progress is `design`; folder is archived while Progress is not). Do not require Linear FKs in the body — those live in YAML frontmatter on the root |
| **tech / siblings** | Sibling contract is root `tech` + file presence: `pending` / `skipped` ⇒ no `.tech.md`; `emitted` ⇒ `.tech.md` present. Flag Flow / Present? / Depth / `phase_status` on active folders as retired control-plane shapes |
| **Required docs** | No `<slug>.md` or `<slug>.design.md`. No root `## Phases` once `progress` is `plan` or later |
| **Retired filenames** | Active folder still carries `<slug>.gate.md`, `<slug>.spec.md`, or `<slug>.plan.md` (validator finding; no dual-read) |
| **Skipped gate** | An active folder has `tech: skipped`, or Progress is `plan` or later while `<slug>.tech.md` is missing. Say write the technical spec before implement. Also flag when `<slug>.tech.md` exists while `tech` is `pending` or `skipped`. Do not flag `spec_docs/archive/` for a missing technical spec |
| **Tech sibling home** | Multi-step rules or types beyond Design are scattered, and neither `<slug>.tech.md` nor historical `<slug>.logic.md` exists, and `tech` is not `skipped`. Flag a mix of `<slug>.tech.md` with `<slug>.logic.md` or `<slug>.contracts.md` as Critical |
| **Optional doc gap** | Progress is `plan` or later, complex rules/types/UI appear only in packets, and neither `<slug>.tech.md` nor historical `<slug>.contracts.md` / legacy `<slug>.data.md` exists — while `tech` is not `skipped`. Do **not** flag missing legacy `<slug>.ui.md` on new work (UI belongs in `.tech.md` subsections) |
| **Locked design** | Progress is past `design` and `<slug>.design.md` was silently edited without a root `## Design deviations` entry or explicit unlock |
| **Bad slice smells** | Sliced `<slug>.tech.md` shows a Bad slice smell (Shared dominates, chatty cross-slice cites, god slice, empty goal-wrapper, more than about six slices). Flag as **Warning** only — MUST NOT hard-block the plan stage (R6 (bad slice smells)) |
| **Additive-rule anti-mirror** | A tech rule only rewords a Design goal with no technical delta (R7 (additive rules only)). Prefer drop + cite the goal from packets/Covers |
| **Slice coverage** | Sliced vertical tech is present and a slice appears in no phase or dotted sub-phase **Covers**, or the root invents a Shared-only / types-only phase (R9 (phases from slices), D10 (slice phase cardinality)). Skip when `tech: skipped`, historical horizontal docs only, or flat-without-footer |
| **Cross-cutting map** | Tech has **Cross-cutting boundaries and rollout** and a migration / secret / authentication / stored-data / accessibility / responsive / iframe or host UI boundary maps to neither Pre-flight, Ask-before, nor human Close / Gates — or a Pre-flight note alone stands in for required human Close (R11 (crosscut to gates)). Skip when no Cross-cutting section exists |
| **Failure modes** | User-facing flows lack empty, error, or permission handling, and there is no explicit n/a |
| **Journeys** | **Feature / missing Kind:** `<slug>.design.md` has no **User journeys** section and no n/a line, or a user-facing goal appears in no journey. UI-primary features: flag when **Experience and states** is missing before numbered journey steps. **Kind: bugfix (explicit):** do not flag missing journeys or Work split; instead flag when any of Current / Expected / Unchanged behaviour is missing or empty |
| **Proposal lead** | New Design missing `## Proposal` or `## Out of scope`, or still carrying `## TL;DR`, `## Proposed solution`, `## Non-goals`, or default Capabilities |
| **Thin spec** | `<slug>.design.md` leaves behaviour to be discovered at promote: missing edge cases, journeys (feature / missing Kind) or behaviour lists (bugfix), or decisions a reviewer must accept |
| **Landing sites** | A **Lands in** line is missing, or the path it names is wrong |
| **Journey trace** | **Feature / missing Kind:** an acceptance scenario names no journey step and no `Journey: —`, or `<slug>.tech.md` UI subsections (historical: `<slug>.ui.md`) skip a screen-touching journey step. For UI-bearing features with `<slug>.tech.md`, screen-touching scenarios that touch binding states MUST cite the owning tech **UI** subsection (or Shared UI) without restating Design layout. **Kind: bugfix:** an acceptance scenario has no 1:1 Trace to a behaviour-list item, or the root has no scenario marked Regression |
| **Acceptance scenarios** | A phase has no `A<phase>.<n>` Given / When / Then |
| **Done when gaps** | A phase that changes a **Lands in** path has no testable Done when. A doc update named by Documenting changes has no Done when line |
| **Phase close** | No **Close** on the Phases row, a scenario has no **Check**, **Check** and the **Gates** owner disagree, or **Close** is `automated` while any owner is `human`. A person-only result ("manual", "eyes", a host the agent cannot run) with **Close** `automated` |
| **Traceability** | A goal ID is in no phase **Covers** line, or **Covers** names an ID the Design does not define |
| **Open vs blocker** | A Tech `QTn` or root `Qn` item **Blocks** the active phase (Design product `QDn` items are not phase Blocks by default), or `> **Open:**` points at a question that does |
| **Placeholders** | `{{…}}` or an unaccepted `[SUGGESTION:` left in docs the folder treats as ready |
| **Loose wire contract** | A wire line is a paraphrase instead of an exact token or `n/a` |
| **Missing branch evidence** | A multi-condition rule has neither a table nor two examples |
| **Empty pin** | An empty Interfaces block, branch table, or caller callout is present |
| **Missing mirror or callers** | A found pattern or caller has no Mirror or Update callers callout |
| **Approach as file list** | Approach lists source files as the file contract, or pastes modules |
| **Empty Test plan** | An executable phase has a blank Test plan, or Done when is used as the only new-test list |
| **Approach omit noise** | Approach is only a table of contents of Covers or Read first |

---

## Missing — implementation

| Check | Flag when |
| ----- | --------- |
| **Deliverable ghost** | A packet cites a file that does not exist and the phase is `Done` |
| **Undocumented surface** | A shipped route, command, table, or screen has no mention in the Design |
| **Phase partial** | A `Done` phase has unchecked Done-when items, or the behaviour is not observable |
| **Dependency** | The Design depends on another slug's outcome that is not in the code |
| **Close-out** | A `Done` or `Reviewing` phase has no **Close-out** record of what was verified. A `Done` phase with a human **Gates** row has no note that a person accepted it. **Kind: bugfix:** a `Done` or `Reviewing` phase with a Regression scenario has no red-before-green evidence (failed without the fix; passed with it) for that scenario |
| **Assertion quality** | Required automated tests assert only `true`, have empty bodies, or cannot fail for the behaviour under test. Such tests MUST NOT satisfy Review gate test assertion quality |

---

## Conflicts — internal

| Check | Flag when |
| ----- | --------- |
| **Scope** | Goals contradict Out of scope, or a phase delivers an out-of-scope item |
| **Rules** | Within `<slug>.tech.md`, Shared and slice rules disagree; or historical `<slug>.logic.md` disagrees with `<slug>.contracts.md` |
| **Persistence** | Schema disagrees with types in the same tech sibling (`<slug>.tech.md` or historical `<slug>.contracts.md`) |
| **Tech doc decides** | A tech doc settles a behaviour `<slug>.design.md` does not decide, instead of pointing at a `QDn` / `QTn` / `Qn` item by home |
| **UI vs rules** | `<slug>.tech.md` UI subsections (historical: `<slug>.ui.md`) show a flow the rules forbid |
| **Packets vs siblings** | A phase packet contradicts `<slug>.design.md` or a resolved decision, or it lists files beside **Lands in** lines |
| **Spec drift** | `<slug>.design.md` scope, Out of scope, or glossary no longer match a sibling |
| **Empty as-built** | Any phase Close-out records a deviation and `## As built` is missing or has no gap bullets for those deviations |
| **Covers vs goals** | A phase **Covers** a goal the Design does not list and does not say why. Keep goal-ID **Covers** traceability; do not expect a Design **Work split** |
| **Glossary** | The same term means different things across files |
| **Resolved vs Open** | A **D** item and a `QDn` / `QTn` / `Qn` item contradict, or two **D** items contradict |
| **Phase order** | A later phase assumes something an earlier phase deferred, and **Depends on** does not say so |
| **Shared-only phase** | Root invents an unverifiable Shared-only or types-only phase when vertical tech is present (R9 (phases from slices)) |

---

## Conflicts — external

| Check | Flag when |
| ----- | --------- |
| **Sibling spec** | Two active specs claim the same shipping surface |
| **Depends-on** | This Design assumes an outcome the other Design's Out of scope excludes |
| **Project conventions** | The root's verify steps contradict **Project conventions** in `spec_docs/README.md` |
| **Archive** | An active folder repeats an archived spec and does not say it replaces it |
| **Code scope** | Once `<slug>.tech.md` exists, the work changes a path no **Lands in** line names. An older `## Code scope` section is not that contract |

---

## Docs versus code

| Check | Flag when |
| ----- | --------- |
| **Paths** | A **Lands in** path is wrong or renamed, and the technical spec was not updated |
| **Commands** | Names, payloads, or validation differ from `<slug>.tech.md` (or historical `<slug>.contracts.md` / business rules) |
| **Schema** | Migrations differ from `<slug>.tech.md` or historical `<slug>.contracts.md` |
| **UI** | Components, routes, or copy differ from `<slug>.tech.md` UI subsections (historical: `<slug>.ui.md`) with no note in the root |
| **Behaviour** | Edge handling differs from `<slug>.tech.md` rules (or historical `<slug>.logic.md` tables) |
| **Status lag** | The code finishes phase N and root Phases Status still says `Not started` or `Started` |

**Critical** when behaviour breaks a rule. **Warning** when the docs are stale. **Optimization** when the docs should catch up to a deliberate improvement.

---

## Bloat

| Check | Flag when |
| ----- | --------- |
| **Unjustified new file** | A new file exists in code with no **Lands in** line and no one-line reason |
| **Duplicate logic** | A command, helper, or component re-implements something already nearby |
| **Undocumented growth** | Files in the change that the packets never mention |
| **Over-styled markup** | Markup the project's own styling rules would flag, when the phase touched UI |
| **Thin doc** | `<slug>.tech.md` (including empty UI subsections) or historical `<slug>.contracts.md` / `<slug>.logic.md` / legacy `<slug>.ui.md` only repeats `<slug>.design.md` or is a couple of filled rows. Rewrite it. Do not offer skip via `tech: skipped` |
| **Doc restatement** | A sibling re-explains something another doc owns; a packet Approach pastes a full rule body, re-pastes shapes owned by a cited slice, or re-pastes UI interaction / state / copy tables from a cited slice (one-line full-ID reminders and concrete wiring are ok) |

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
| **Phase tier** | A tier with no reason, a reason the deliverables do not support, a Phases label that differs from the packet, or a clear mis-rating. See [Phase tier](design-quality.md#phase-tier) |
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
| File bloat | Phase 2 lists one file; the change also adds a single-use helper that is not in the root |
| Slice / plan gap | Slice `SL2 (checkout)` exists in tech and no phase **Covers** it; or Cross-cutting names a migration with no human Close |

---

## Reviewer habits

1. Read root Progress and `tech`; then `<slug>.design.md`. Confirm Design opens on Proposal and Out of scope and stays locked once Progress is past design. Confirm no retired basenames on active folders. When `<slug>.tech.md` is sliced, also check slice coverage, Cross-cutting map, and Bad slice smells (Warnings, non-blocking). Do not open `spec_docs/archive/` unless asked — archive is not claimed migrated.
2. Write the report in chat. Do not create a canvas or a report file.
3. Build a traceability table when `## Phases` exists.
4. Cite a file and a section. Distinguish draft (`[SUGGESTION: …]`), decided (a **D** item), and blocked (a `QDn` / `QTn` / `Qn` item by home, or `> **Open:** QD1 (short name)` pointing at one).
5. Describe each finding in plain words. A check name from this file is not the explanation.
6. End with one next step.
