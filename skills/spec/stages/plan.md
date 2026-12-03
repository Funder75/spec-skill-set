# Create implementation plan

Write `<slug>.plan.md` under the folder’s full path `…/spec_docs/<slug>/` from the reviewed spec and tech docs (G3 (plan extension), R1 (filename pattern), R3 (new names only), R3 (path identity), D1 (keep plan name)). The plan is **implementation packets only** (G3 (implementation packets), R7 (packets on plan)): each phase block carries Goal through Close-out, Done when, acceptance scenarios, tier, Close, Gates, and Ask-before. **Where work stands** (folder Progress and per-phase Status) lives on `<slug>.gate.md` — body `## Phases` plus frontmatter `phase_status` once the plan exists (R6 (status gate only), D2 (status gate only), D10 (frontmatter write home)). The plan progress overview is a structural packet index (no Status column for new work); it MUST NOT be the status source of truth. Done when, Close-out, tier, Close, Gates, Ask-before, and acceptance scenarios live in the plan markdown body only — do not add Cursor YAML `todos` or other Plan Mode frontmatter (R5 (plan body authority)). Do not rename existing bare siblings (R4 (no auto migrate)).

**Folder path.** Open, write, and validate under that full path — not root-only `spec_docs/<slug>/` when the folder lives elsewhere. When only one tree exists, root `spec_docs/<slug>/` is the path. When the author gives only a bare slug and more than one tree has that folder, ask which full path before continuing.

**Convention lookup (R5 (conventions by touch), D4 (conventions by touch)).** When reading **Project conventions** (Complexity hotspots, Verify tiers, Documenting changes, Other commands), resolve via [create-spec.md](create-spec.md) › Convention lookup: home tree README first → each covering package-tree README for that package’s gate `## Code scope` paths (apply each package’s facts to work under that package; no global winner) → root README only for empty `{{…}}` placeholders. Cite paths below as the home README unless a package tree covers the path under edit.

## Preconditions

- **Epic folder.** When `<slug>.epic.md` is present under the resolved folder path, stop here, before the checks below (R4 (refuse gates)). Reply with [SKILL.md](../SKILL.md) › Stage detection › Refusal, naming each suggested spec and the task names, or none. Do not write a plan, run Standard skip, set Progress, or change the folder. A child slug is its own folder and is not stopped here.
- The user asked to promote to an implementation plan, or confirmed that step after `/spec next`.
- Resolve Progress per [SKILL.md](../SKILL.md) › Stage detection (gate → historical Design Progress → inferred design).
- **Sibling contract (new work).** Route plan preconditions from `<slug>.tech.md` file presence and gate `## Flow` **Tech docs**: checked when the unified tech sibling exists, **n/a** when tech was skipped (chore / short / easy or explicit skip). MUST NOT emit or require `## Present?` on new gates (R3 (no depth write)). Do **not** branch plan shape on Depth for new work. MUST NOT fold tech or UI into Design or emit `<slug>.ui.md`.
- **Historical Present? / Depth dual-read (when already present).** When `<slug>.gate.md` still has a `## Present?` table, dual-read Present? + Progress as today — do **not** strip or rewrite on unrelated edits. When Present? is absent, read `Depth` from `<slug>.gate.md` when that file exists; else from `<slug>.spec.md` when it still has Depth; else the settled create value (missing → treat as `full`). Do not strip Depth from older folders (R6 (depth dual-read), D5 (compat only)).
- **Skip tech path.** When `<slug>.tech.md` is missing and the author is on chore / short / easy or explicitly skips tech → write the plan, set gate `## Flow` **Tech docs** to **n/a** (not a checkbox), and `Progress: plan`. MUST NOT require Present? or fold notes into Design. When Design looks emit-bar-ready but `.tech.md` is still missing, ask promote vs skip before planning — do not assume skip.
- **Lean packet / historical Depth: lite** — Create (or an older lite create) already wrote the thin plan and gate. If `<slug>.plan.md` exists, resume or edit it only; do not regenerate from scratch without asking. If it is missing (interrupted create), write the thin 1-phase plan now, ensure `## Flow` **Tech docs** is **n/a** (lean packet — no `.tech.md`; or historical Doc index / Depth: lite fold), and set `Progress: plan` on `<slug>.gate.md` (create the gate if missing — Flow Tech **n/a**, MUST NOT write Depth on a new gate and MUST NOT emit Present?; if the gate already exists, refresh Flow in the same write, preserving Tech **n/a**). In the **same write**, emit or refresh body `## Phases` (no Status column) and matching `phase_status` (`see` [Gate Phases on plan write](#gate-phases-on-plan-write)). Do not write Progress onto Design.
- **Historical Depth: standard (Present? absent)** — If still `design`, run [tech-specs.md](tech-specs.md) › **Standard skip** first in this session (emit `<slug>.tech.md` or skip with Flow Tech **n/a**; MUST NOT fold into Design), then write the plan. Dual-read historical Present? / Doc index only when those already exist — do not invent folded rows on new writes. Prefer few phases.
- **Tech sibling present (new work).** When `<slug>.tech.md` exists, `Progress` should be `tech` or later. If it is still `design`, ask whether to finish or re-read tech before planning — do not plan as if tech were skipped.
- `<slug>.spec.md` has no `{{…}}` left and no `[SUGGESTION:`. If a suggestion is still there, the user has not accepted it — stop and ask.
- Read [design-quality.md](../design-quality.md) before drafting. Do not read it on other actions.

## What to write

Follow [writing-style.md](../writing-style.md). Start from the seed [templates/implementation-plan.md](../templates/implementation-plan.md) (R6 (template seeds stay)); emit as `<slug>.plan.md` (packet-only seed — no Status column on the progress overview). Invent phases per [Phases from tech slices](#phases-from-tech-slices) when `<slug>.tech.md` is present; otherwise invent from Design **Goals and acceptance criteria**, **User journeys** (or bugfix behaviour lists), and settled Concerns or Decisions — never requiring a Design **Work split** (R3 (plan invents phases), D4 (no design work split), R9 (phases from slices)). Point at goals by ID in **Covers**. Read code paths from gate `## Code scope`. When the lean packet applies (Flow Tech **n/a**), or historical Depth is lite or standard with Present? absent, keep the plan thin (lean / lite: typically one phase).

Each phase uses the same block:

| Section | Content |
| ------- | ------- |
| **Goal** | One delivery increment — what exists when this phase is complete. MUST NOT paraphrase Design goals or tech rules (R9 (phases from slices)) |
| **Covers** | Design goal IDs plus slices and additive rules this phase satisfies, in full form (including scoped `SL…/R…` / `Shared/R…` when vertical tech is present) |
| **Tracker phase** | `<id> \| n/a` — default `n/a`; shared across a combinable unit |
| **Read first** | Links to the tech-doc sections this phase needs. The implementer reads only these. When `<slug>.tech.md` has **Vertical Slices**, link whole contiguous slices (**Shared** when needed, plus the target slice or slices) — UI subsections travel with the slice (R10 (contiguous read first)). When tech is a **flat body** (no `SL` wrappers), link the tech file once (document-level cite); the contiguous range is the first content heading through end of file (or through **Cross-cutting** when that `##` exists). MUST NOT invent fake `SL` wrappers for single-concern or UI-only flat tech. When tech was skipped (Flow Tech **n/a**), cite Design goals / journeys instead |
| **Not in this phase** | Adjacent work the implementer must leave alone |
| **Deliverables** | Binding path manifest only: `extend`, `new`, or `remove`. `new` needs a one-line reason. Prefer `extend`. No symbol intent, rule reminders, or sketches here |
| **Approach** (advisory) | Required each phase. Ordered steps grouped by touched file; each block names symbol or behaviour intent plus one-line full-ID rule reminders. Short guiding sketches only when shape is ambiguous. Deliverables alone MUST NOT replace Approach. Wiring only — MUST NOT re-paste shapes, UI interaction/state/copy tables, or other slice-owned prose from cited **Read first** slices (R9 (phases from slices)) |
| **Acceptance scenarios** | `A<phase>.<n>` list items with a title-line markdown checkbox, Given / When / Then, each with a Kind-aware Trace (below) and **Check** `automated`, `agent`, or `human`. Behaviour only. Dotted sub-phase ids use `A` + phase id + `.` + ordinal (for example phase `1.1` → `A1.1.1`) |
| **Tier** | Label plus a one-line reason naming the deciding factor. See [Phase tier](../design-quality.md#phase-tier) |
| **Close** | `automated` or `human`, on the phase packet, the progress overview cell, and the gate Phases Close cell. See [Phase close](../design-quality.md#phase-close) |
| **Done when** | The tier's default verify first, plus any stronger command this phase needs, then phase-specific regressions. No scenario-range or lone scenario-id pass lines — those ticks live on the scenario titles. Who runs each line is **Gates** |
| **Gates** | One row per check: Check, Owner (`automated`, `agent`, or `human`), Evidence. Every scenario **Check** appears here. No tick column |
| **Ask-before** | `—`, or the phase-specific person stop. Do not repeat the global stops in [implement.md](implement.md) |
| **Close-out** | Leave result lines blank. Seed `Ran while awaiting: —`; implement updates it as durable cascade-reopen state |
| **Sub-tasks** | Optional. Each sized for one implement session, with a Status cell |

### Phases from tech slices

When `<slug>.tech.md` is present with **Vertical Slices** (or a flat single-slice body), treat slices as planning inputs (R9 (phases from slices), D10 (slice phase cardinality)):

1. Map slices to phases. Combine small or coupled slices by default — MUST NOT force one phase per slice.
2. Split one slice across sessions only for verification or human-close boundaries. Use dotted sub-phase ids `N.M` (for example `1.1`, `1.2`) that still Cover that slice. Gate Phases cells and `phase_status` keys accept both integer `N` and dotted `N.M` (`PhaseId`).
3. Attach **Shared** to the first phase that exercises it. MUST NOT invent an unverifiable Shared-only or types-only phase.
4. Scan **Cross-cutting boundaries and rollout** into Pre-flight, Ask-before, Close `human`, or Gates as appropriate — including cross-cutting UI (accessibility, responsive layout, auth, iframe / host constraints) (R11 (crosscut to gates)) — see [Pre-flight collect](#pre-flight-collect).
5. Write a delivery-increment **Goal**, **Covers** that cites Design goals plus slices/rules, contiguous **Read first**, and wiring-only **Approach**. Multi-slice: whole slices (UI travels with the owning slice). Flat body: one document-level tech link spanning the flat content range (R10 (contiguous read first)).

**Historical / skipped-tech fallback.** When the folder still has only historical `.logic.md` / `.contracts.md`, legacy `<slug>.ui.md`, folded Design **Technical notes**, Present? tech `not needed`, or Flow Tech **n/a** with no `.tech.md`, keep today’s invent rules from Design goals / journeys / decisions and today’s scattered Read first guidance (R9 (phases from slices), R13 (historical dual-read)). Do not invent slice phases from absent vertical tech. MUST NOT emit `<slug>.ui.md` or fold into Design for new work.

### Pre-flight collect

Before treating the plan as ready to implement (and before phase 1 may start):

1. Scan every phase **Ask-before** and any foreseeable global stop the plan can predict (new dependency, new command, secret name, branch or cloud consent).
2. When `<slug>.tech.md` has **Cross-cutting boundaries and rollout**, map each item into Pre-flight, Ask-before, Close `human`, or Gates as appropriate (R11 (crosscut to gates)) — including accessibility, responsive, auth, and iframe / host UI constraints. Every cross-cutting migration, secret, authentication, or stored-data boundary MUST land in at least one Pre-flight row, ask-before stop, or human gate. A Pre-flight note MUST NOT replace a required human Close or Gates owner for those boundary kinds.
3. Write each item as a row in the top-level **Pre-flight** section (before the packet-index progress overview): **Item**, **Kind**, **Answer**, **Asked from** (phase id or `global`). Omit the section only when every **Close** is `automated` and no foreseeable person input exists.
4. Stop for the person's answers. Record them in **Answer**. Secret values MUST NOT be written — record the secret name only.
5. Do not treat the plan as ready to implement, and do not start phase 1, while any Pre-flight **Answer** is blank.

Unpredicted Ask-before stops in [implement.md](implement.md) still apply at run time. Point authors at [Phase close](../design-quality.md#phase-close) for when a **Depends on** cell needs the `1 (needs sign-off)` suffix, and at [Phase sizing](../design-quality.md#phase-sizing) for placing human-checked work late.

Rules:

- As few phases as safely possible. Split only when a phase would span unrelated surfaces, cannot pass verify midway, or is honestly easier to review in two passes. More than about five phases needs a one-line reason under the progress overview (and on the gate Phases glance). Detail: [design-quality.md](../design-quality.md). When vertical tech is present, combine small or coupled slices by default; do not open with a Shared-only / types-only phase (R9 (phases from slices), D10 (slice phase cardinality)).
- Phase size stays outcome-based. Do not default to 2–5 minute micro-steps.
- Set each phase's **Tier** with [Phase tier](../design-quality.md#phase-tier). Rate this phase, not the feature, and not by file count. The label in the progress overview and gate Phases row matches the phase block. Read **Complexity hotspots** via Convention lookup when that subsection has filled bullets. If it is missing, empty, or still a placeholder after lookup, use the generic rubric and do not ask.
- The tier selects the default commands in **Verify tiers** (via Convention lookup; when gate Code scope spans packages, each package’s verify row applies to work under that package — no global winner). If that subsection is still the placeholder after lookup, ask — offer to save the answer via [fill-conventions.md](fill-conventions.md) so later phases do not ask again. Do not invent a build pipeline. A phase that needs a stronger check names that command in **Done when** and keeps its tier. A **Done when** command must come from **Verify tiers** or **Other commands** resolved by Convention lookup; a command that is not already listed there is flagged in the phase (one line, "new command — confirm before running") so the implementer asks before the first run.
- Read **Documenting changes** via Convention lookup. If that subsection is still the placeholder after lookup, ask — offer to save the answer via [fill-conventions.md](fill-conventions.md) so later plans do not ask again. If **Policy** is the explicit value `none` (or the whole subsection is `none`), do not add docs todos. When filled and not none: for each phase whose Deliverables touch a surface the convention names (project docs, code docs, other markdown), add matching **Deliverables** rows for those paths or surfaces, and a **Done when** checkbox that names the convention (for example "Project docs / code docs updated per Documenting changes"). Prefer attaching docs work to the phase that changes the surface, not a standalone docs-only phase, unless that is the only change. Do not add a Documenting or As-built section to `<slug>.spec.md` or tech siblings for this. Lean-packet and historical thin plans follow the same rule.
- Set each phase's **Close** with [Phase close](../design-quality.md#phase-close). The overview cell, the gate Phases Close cell, and the phase line use the same word: `automated` or `human`. `automated` when every **Gates** owner and every scenario **Check** is `automated` or `agent` (owner `agent` counts as automated for Close). Any `human` owner forces **Close** `human`. Close MUST NOT be a third value such as `agent`. A combinable group is `human` if any member is `human`. Do not leave **Close** for the implementer to infer.
- **Gates** names who runs each check. Owner `automated` is a command, a test, or a result the review can show from the repo. Owner `agent` is an in-session observation the implementer evidences in Close-out (prefer for visual or copy the agent can observe). Owner `human` is a person — required for auth, secrets, stored-data, and migration checks; do not recommend `agent` for those. Do not add a row for the implement review subagent. Do not add a Gates tick column — pass state lives on the scenario title checkbox. **Ask-before** is `—` when this phase has no extra person stop. When scenarios do not share an owner, leave human scenario title ticks unchecked until person accept; do not put those IDs on their own **Done when** line. When the matching **Verify tiers** row is the explicit value `none` (no command for that tier), the phase's **Gates** owner for that check is `automated` or `agent` only if the row names concrete review-observable evidence from the repo (for `agent`, Close-out note plus path or artifact ref); otherwise set **Close** `human`. Do not treat `none` or an unresolved `{{command}}` placeholder as satisfied.
- Phases start at **Not started** in gate `phase_status` (new work). Do not put a Status column on the plan progress overview for new emits (`see` R7 (packets on plan), G3 (implementation packets)). Historical plan-overview-only folders dual-read Status from the overview until touched (`see` R8 (dual-read history)).
- **Depends on** and **Combinable with** are the order gate — prefer the gate body `## Phases` table when present; else the plan progress overview (dual-read). `—` means none. **Close** in that same glance is who can finish the phase. A **Depends on** target that must wait for person accept uses the suffix `1 (needs sign-off)` on that phase id — see [Phase close](../design-quality.md#phase-close). A Mermaid graph is optional, and only when there are more than four phases; the gate `## Phases` table is the structural source of truth when present (the plan overview mirrors it for packet readers).
- Collect predictable person inputs into **Pre-flight** and record answers before phase 1 may start — see [Pre-flight collect](#pre-flight-collect).
- **Read first** links the tech-doc sections this phase needs, not whole docs (except flat-body document-level cites). Do not restate them. When `<slug>.tech.md` has **Vertical Slices**, link whole contiguous slices (**Shared** when needed, plus the target slice or slices) — UI subsections travel with the owning slice. When tech is a **flat body**, link the tech file once; serial implement resolves one contiguous range from the first content heading through end of file (or through **Cross-cutting** when present) (R10 (contiguous read first)). When tech was skipped (Flow Tech **n/a**), cite Design goals / journeys instead. Historical `.logic.md` / `.contracts.md`, legacy `<slug>.ui.md`, or folded Design **Technical notes** keep today’s per-section anchors until converted. Prefer citing Design (and plan phase headings) so implement handoff can path-cite Goal / Deliverables / Done when / Approach instead of pasting accepted Design prose into the phase brief ([implement.md](implement.md) › Phase brief).
- **Handoff cites.** Emit every phase so the serial-SDD brief can keep control fields inline and treat **Goal**, **Deliverables**, **Done when**, and **Approach** as plan-path cites (phase heading or anchors). Include a required **Approach** heading as the Approach cite target. Do not write plan text that expects the brief to restate Design.
- Each acceptance scenario opens with a markdown checkbox on the title line (`- [ ] **A…**` / `- [x] **A…**`), then a Kind-aware journey or list Trace and a **Check** of `automated`, `agent`, or `human`. **Check** and the **Gates** owner for that scenario use the same word. Trace cites Design — MUST NOT paste full Design journey prose or Expected behaviour paragraphs into the plan.
  - **Kind: feature** (or missing Kind): each scenario names the `<slug>.spec.md` journey step it checks (`Journey: …`), or `Journey: —` for a rule with no journey step. A journey step no scenario checks is a gap.
  - **Kind: bugfix**: each scenario's **Trace** maps one-to-one onto one item from Current / Expected / Unchanged behaviour (name the list and item, or an equivalent clear form). Journey-step traces MUST NOT be required. At least one scenario in the plan MUST be marked **Regression: yes** (the scenario that proves the fix).
- For bugfix, the regression scenario's Reviewing / Done Close-out MUST record red-before-green evidence (failed without the fix; passed with it — command, manual repro, or equivalent). That rule applies to the regression scenario only; it does not force TDD for every phase. "Require TDD unless **Project conventions** say so" still holds.
- Replace every `{{…}}` placeholder. Strip every HTML comment.
- Omit empty **Prerequisites**, **Follow-ups**, **Risks**, and **Decisions**. A plan decision continues the `<slug>.spec.md` ID sequence and does not repeat a decision already recorded there. Open questions stay in `<slug>.spec.md`.
- Risks only when they change approach, sequencing, or testing.

### Approach contract

**Approach** stays advisory. **Done when**, acceptance scenarios, **Close**, and **Gates** stay the binding check. Agents are the primary plan readers; humans skim execution order and landing points.

**Deliverables** stay the short binding path list (`extend`, `new` with reason, or `remove`). Symbol intent, rule reminders, and sketches live in **Approach** only (R1 (deliverables stay binding), D1 (keep deliverables binding)).

**MUST:**

- Include **Approach** on every phase. Deliverables alone MUST NOT replace Approach.
- Organize ordered Approach steps by touched file (R2 (per file approach)).
- In each touched-file block, name concrete symbol or behaviour intent.
- In each touched-file block, include one-line inline reminders of binding rules or invariants with full ID citations (for example `R2 (per file approach)`). Cite the owning ID; do not re-author the full rule body (R6 (cite once reminders)).
- When shape would otherwise be ambiguous, include guiding code (short signatures, sketches, or snippets), do/do-not examples, and code-design notes so an implementer has little room to invent a different shape.
- Keep guiding code short (about 5–15 lines when a fence is used): show shape, not a drop-in file. Stay under the Superpowers ceiling.

**MUST NOT:**

- Move per-file symbol intent, rule reminders, or sketches into **Deliverables**.
- Ship pasteable full modules meant to be copied into the repo without further design, or Superpowers-scale dumps.
- Paste full rule bodies into Approach as restated doctrine.
- Re-paste UI interaction, state, or copy tables from cited slices into **Approach** (wiring and one-line rule reminders only).
- Add a validate fence-size check for plan code blocks (reject large blocks by guidance only).
- Add default person stops beyond Pre-flight, Ask-before, and Close `human`.
- Require TDD unless **Project conventions** say so (bugfix red-before-green on the regression scenario is not a global TDD policy).
- Default phases to 2–5 minute micro-steps.
- Add Cursor YAML `todos` (or other Plan Mode frontmatter) as a second status store (R5 (plan body authority)).

### Bounds

Do not create branches, worktrees, or commits unless the user explicitly asks in this conversation.

## Ready to implement

Walk the checklist in [design-quality.md](../design-quality.md). Fix gaps, or add a **Q** item in `<slug>.spec.md` and point at it with `> **Open:** Q1 (short name)`. A question may remain only if its **Blocks** line does not include phase 1. Every Pre-flight **Answer** MUST be filled before phase 1 may start (see [Pre-flight collect](#pre-flight-collect)).

## Mechanical validate

After the plan is written (and before Stop), resolve `<skill-root>/scripts/validate` (skill-root is the directory that contains `SKILL.md` and `stages/`) and run it on the folder’s full path `…/spec_docs/<slug>/`. A person may run the same path by hand.

- **Script ran** (exit 0 or findings). Fix every finding. Do not skip because of findings. Then continue with judgment readiness only (design-quality gaps above).
- **Script failed to run** (missing, not executable, or shell launch error — not a findings exit). Fall back to manual mechanical checks: placeholders, HTML comments, `[SUGGESTION:`, bare ID citations, overview **Close** vs phase **Close**, scenario **Check** vs **Gates**, bare basenames. Do not treat a findings exit as fallback.

## Gate Phases on plan write

**In short:** Plan first-write (or lean-packet plan emit) adds body `## Phases` without a Status column and matching `phase_status`. Older plan-overview-only folders stay dual-readable until touched.

When this stage writes or refreshes the plan and a gate exists (or is created in this turn):

1. Emit or refresh body `## Phases` with D6 (phase columns) columns **except Status**: Phase, Name, Tier, Close, Depends on, Combinable with, Tracker phase (`see` R5 (progressive phases), D6 (phase columns), D8 (progressive gate)). Phase cells MAY use dotted sub-phase ids `N.M` when one slice splits across sessions (`PhaseId`, D10 (slice phase cardinality)).
2. Emit or refresh frontmatter `phase_status` as a map of phase id → status (integer `N` or dotted `N.M` keys). New rows start at `Not started`. Preserve existing statuses when refreshing an already-started map.
3. **MUST NOT** put a Status column on the body Phases table (`see` D2 (status gate only), D10 (frontmatter write home)).
4. Copy Tier / Close / Depends on / Combinable with / Name from the work split / plan packets. Tracker phase cells default to `n/a` until Linear returns an id (`see` [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md)).
5. Packets MAY cite the gate Phases row. Packets MUST NOT become a second Tracker Phase id store or a second status home (`see` R6 (status gate only)).
6. **Historical dual-read:** Folders that still keep the progress overview only on the plan (no gate `## Phases`) remain readable; do not force a corpus rewrite on untouched archive (`see` R8 (dual-read history), D5 (no corpus rewrite)). When this stage **touches** such a folder for a plan write/edit, migrate that gate to body Phases + `phase_status` in the same turn.

Tech promote and design-stage create MUST NOT invent Phases (`see` R5 (progressive phases)).

## Update folder Progress

Do not rewrite Design for Progress, Depth, Present?, or Doc index (R5 (design readonly gate)). When Design already has a Doc index (historical), add `<slug>.plan.md` to that index. Do **not** invent a Doc index on lean Design.

Set `Progress: plan` only when the current value is `design` or `tech` (monotonic — [SKILL.md](../SKILL.md) › Progress); a folder already at `implementing` or `archived` keeps its Progress value even when this stage edits the plan.

**Progress home (R5 (design readonly gate)):**

- When `<slug>.gate.md` exists → update frontmatter `progress` when the gate uses the control-plane shape; else body `**Progress:**` (historical). In the **same write**, refresh `## Flow` checkmarks to mirror the new Progress (R2 (refresh on progress)), and emit or refresh `## Phases` + `phase_status` per [Gate Phases on plan write](#gate-phases-on-plan-write). Keep any existing Tech **n/a** marker unchanged when tech was skipped (R5 (na skipped tech)); when `<slug>.tech.md` exists, Flow **Tech docs** is checked (not **n/a**). After Tech promote: Design and Tech checked; Plan open _(current)_; Implementing and Archive open. Dual-read historical Present? only when the gate already has that table — MUST NOT emit Present? on new gates. Do not add Depth to a gate that lacks it. Historical Depth on an older gate may remain (dual-read only) — do not strip it.
- When the gate is missing and Design has no Progress line (lean) → create `<slug>.gate.md` from [templates/gate.md](../templates/gate.md) with frontmatter `kind` (from Design), `epic` when applicable, `progress: plan`, body Source / `## Flow` (**Tech docs** **n/a** when no `.tech.md`, else checked; Plan _(current)_), and body `## Phases` + `phase_status` for the thin plan. MUST NOT write `**Depth:**` or `## Present?` on a new gate (R3 (no depth write), R4 (gate present)). Do not write Progress onto Design.
- When the gate is missing and Design still has Progress (historical Progress-on-Design compatibility) → update the Design Progress line; do not invent a gate. Do not invent Flow or Phases on Design. Plan-overview Status remains the dual-read home until a later gate write.

When `Progress` changes to `plan` (this promote) or any later gate change lands from this stage’s path, run [linear-sync/status.md](linear-sync/status.md) › Progress → Tracker Spec when write-back is allowed (G3 (status mirror), R11 (status mirror), R12 (selective tracker writes)). Update **only** the Tracker Spec by its stored frontmatter `work_item` id. On a real Progress delta, append a progress-log comment; no-op → none (R13 (progress log)). MUST NOT run full explicit sync for a routine gate change. `work_item: n/a` (or missing) → skip (R22 (reference gate)). MCP / map missing → warn once; skip write-back (R1 (conventions gate), R21 (mcp session)). Linear MUST NOT drive Progress (G7 (repo canonical)).

## Tracker Phases after plan write or edit

After the plan file is written or a dispatch-unit change lands (phase added, removed, renumbered, renamed, combinable grouping changed, or **Depends on** changed), run [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) when write-back is allowed (G2 (tracker phases), R4 (freeze before plan)).

**Plan file.** This stage emits `<slug>.plan.md`. “Plan exists” means that file only (R4 (no auto migrate)). Do not auto-rename a bare `implementation-plan.md` and do not dual-read it as the plan; stop and tell the user to rename it first. Without `<slug>.plan.md`, Tracker Phase work is a no-op (R5 (thin noop)) — this hook only runs after a plan write, so that case does not apply here.

**Tracker phase ids** for new work live in the gate body Phases **Tracker phase** column (`see` R6 (status gate only)). Packets MAY still carry `Tracker phase: <id> | n/a` as a cite of that row (template default `n/a`); they MUST NOT become a second id store. Combinable phases in one dispatch unit share one value (R6 (repo-stored phase identity)). Historical folders without gate Phases dual-read the packet line.

### When write-back is allowed

Frontmatter `work_item` is a real id (not `n/a`), Work items conventions for create are filled, and Linear MCP is usable:

1. Build dispatch units from the gate body Phases table when present; else the plan progress overview (dual-read) — one phase, or one combinable group.
2. For each unit whose Tracker phase cell (gate column, else packet line) is still `n/a` → create one Tracker Phase (`parentId` = Tracker Spec id) and write the returned id onto the gate Phases cell for every phase in that unit (and update packet cites when present).
3. For each unit that already has a stored id → update that id in place when body source fields changed. Preserve the id through renames and renumbering; never title-search (R8 (direct and selective update)).
4. When a unit with a stored id is removed → cancel + reason comment, remember that id, then remove the repo field (R9 (cancel removed)). Leave unreferenced Linear work alone (R7 (unreferenced leave)).
5. After those creates, updates, and cancels, run [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) › Blockers once for every unit with a real id. Run it even when the only change was **Depends on** and no description was rewritten.

### When write-back is not allowed

- **`work_item: n/a` (or missing).** Skip all Tracker Phase writes on this routine hook. Do not call Linear discovery (R22 (reference gate)). Explicit `/spec linear sync` remains available for create/repair ([linear-sync.md](linear-sync.md) › Explicit sync).
- **MCP or conventions missing.** Warn once; skip write-back; keep the plan file as written (R1 (conventions gate), R21 (mcp session)).

Do not create Tracker Phases before the plan exists. Do not invent a skill Cloud Agent launcher or auto-assign Cursor (R16 (human gated launch)). Routine plan hooks stay selective — they MUST NOT run full explicit sync (R8 (direct and selective update), R12 (selective tracker writes)).

## Stop

Tell the user the folder path, the first phase, its tier and the reason, its **Close**, its Done when, remaining open questions, and that implementation is `/spec` implement on this folder — one phase per session unless the plan marks phases combinable.
