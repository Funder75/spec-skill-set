# Promote to implementation phases

Extend existing `<slug>.md` under the folder’s full path `…/spec_docs/<slug>/` with `## Phases` and phase packets (G2 (progressive root file), G3 (single phase home), SL2/R2 (extend in place), D5 (implementation phases stage), R3 (path identity)). User-facing and Infer wording is **promote to implementation phases**; this stage file path MAY stay `plan.md`.

**New work write home:** packets and per-phase Status live only on `<slug>.md`. MUST NOT write `<slug>.plan.md`, `<slug>.gate.md`, or frontmatter `phase_status` (SL3/R1 (single phases table), SL3/R3 (implement write home)). Packets keep Goal through Close-out; MUST NOT repeat binding Tier / Close / Tracker phase headers — those live on the Phases row (SL3/R2 (packet headers)). Done when, Close-out, Gates, Ask-before, and acceptance scenarios live in the root markdown body only — do not add host todo lists or plan-mode frontmatter such as YAML `todos` (R5 (plan body authority)).

**Folder path.** Open, write, and validate under that full path — not root-only `spec_docs/<slug>/` when the folder lives elsewhere. When only one tree exists, root `spec_docs/<slug>/` is the path. When the author gives only a bare slug and more than one tree has that folder, ask which full path before continuing.

**Convention lookup (R5 (conventions by touch), D4 (conventions by touch), Shared/R3 (read and lookup)).** When reading **Project conventions** (Complexity hotspots, Verify tiers, Documenting changes, Other commands), resolve via [create-spec.md](create-spec.md) › Convention lookup. Before `<slug>.tech.md` exists, the agent may read the repo. Convention lookup reads the home tree README, then the root README for empty `{{…}}` placeholders. After `<slug>.tech.md` exists, a package-tree README applies to **Lands in** paths under that package. There is no walk of a code-scope table. Home stays author-chosen. A path list must not decide home. Cite paths below as the home README unless a package tree covers a **Lands in** path under edit.

## Preconditions

- **Epic folder.** When `<slug>.epic.md` is present under the resolved folder path, stop here, before the checks below (R4 (refuse gates)). Reply with [stage-detection.md](../stage-detection.md) › Stage detection › Refusal, naming each suggested spec and the task names, or none. Do not extend the root, set Progress, or change the folder. A child slug is its own folder and is not stopped here.
- The user asked to promote to implementation phases, or confirmed that step after `/spec next`.
- Resolve Progress per [stage-detection.md](../stage-detection.md) › Stage detection (root frontmatter `progress` / `tech`).
- **Sibling contract (new work).** Route from root frontmatter `tech` and `<slug>.tech.md` file presence: `emitted` when the unified tech sibling exists; `skipped` on an older folder whose technical spec was not written yet; `pending` when design-only. MUST NOT emit `## Flow` or require Present? / Depth (SL2/R3 (no flow checklist)). MUST NOT fold tech or UI into Design or emit `<slug>.ui.md`.
- **Skip tech path.** When `<slug>.tech.md` is missing, stop and offer writing the technical spec. Do not extend the root, do not start phases, and do not ask promote versus skip. Do not keep or set `tech: skipped` (Shared/R1 (tech values)). If `progress` is already `plan` or later, leave `progress` unchanged.
- **Phases already present.** If `<slug>.md` already has `## Phases` at `progress: plan`, resume or edit that root only; do not regenerate from scratch without asking. If Phases are missing and `<slug>.tech.md` is missing, leave that interrupted create at a design-stage root (`progress: design`, `tech: pending`) and offer writing the technical spec first. Do not write phases or a technical spec from this branch. Do not write Progress onto Design. Do not create `<slug>.plan.md`.
- **Tech sibling present (new work).** When `<slug>.tech.md` exists, `Progress` should be `tech` or later and `tech: emitted`. If Progress is still `design` with `tech: pending`, ask whether to finish or re-read tech before promoting — do not plan as if tech were skipped.
- `<slug>.design.md` has no `{{…}}` left and no `[SUGGESTION:`. If a suggestion is still there, the user has not accepted it — stop and ask.
- **Soft promote.** Promote MAY run while Tech or root still have open questions. When any Tech **Open questions** item or root `## Open questions` item remains, list each remaining `QTn (short name)` / `Qn (short name)` with its one-line ask before extending the root or changing `progress`. Ask the author to confirm they still want to promote (Fixed-choice asks when available; lettered chat otherwise). Without that explicit confirm, stop — no Phases write and Progress unchanged. A silent continue is a defect. Prefer answering those questions first when practical. Design product Open questions (`QDn`) are not re-listed here when Design is already locked (they were gated at tech promote).
- **Locked design (SL4/R1 (lock after design)).** Once this promote will leave `progress` at `plan` (or Progress is already past `design`), `<slug>.design.md` is locked for routine edits. This stage MUST NOT silently amend locked design. If extending phases conflicts with locked design, stop and offer only record deviation or unlock-and-update (see [Locked design conflict](#locked-design-conflict)).
- Read [design-quality.md](../design-quality.md) before drafting. Do not read it on other actions.

## What to write

Follow [writing-style.md](../writing-style.md). Extend [templates/root.md](../templates/root.md) in place — use the plan-or-later fragment (Phases + packets). Invent phases per [Phases from tech slices](#phases-from-tech-slices) when `<slug>.tech.md` is present — never requiring a Design **Work split** (R3 (plan invents phases), D4 (no design work split), R9 (phases from slices)). Point at goals by ID in **Covers**. Once `<slug>.tech.md` exists, each **Lands in** line is the file contract (Shared/R2 (one file contract)). Do not read paths from root `## Code scope`, and do not put a file list on the packet. An older root may still contain `## Code scope`; keep it and do not bulk-delete it. Do not cite Design as **Read first** because `tech` was `skipped`.

**In short:** Analyse → propose the Phases glance with a short reason → wait → extend the root. Do not write Phases, packets, or change `progress` before the author settles the proposal. Soft-promote confirm (when open questions remain) shares that same wait. Resume of an already-present Phases table (fix gaps only) does not re-run the full propose wait unless the author asked to regenerate from scratch.

### Propose the implementation phases

1. Analyse Design goals and `<slug>.tech.md` (slices or flat body) against [Phases from tech slices](#phases-from-tech-slices) and the phase rules below.
2. Propose the Phases glance in chat: for each phase — id, Name, Tier, Close, Depends on, Combinable with — plus a short reason for the split or combine. Include which Pre-flight / human Close items the draft expects when known.
3. Chat shape — glance + reason. A proposal without a reason MUST NOT count as meeting the propose step.
4. MUST NOT write the root, invent Progress, or append packets before settlement.
5. MUST NOT ask lite / standard / full as a phase-shape pick.

### Wait for approve or edit

- MUST wait for the author to approve or edit the proposed Phases glance before extending `<slug>.md` or updating `progress` for this promote.
- When Tech or root still have open questions, the soft-promote confirm from Preconditions MUST be settled in the same wait — list each remaining `QTn (short name)` / `Qn (short name)` with its one-line ask, then Fixed-choice confirm to proceed. Without that confirm, stop with no Phases write and Progress unchanged.
- An edited choice stays a phases write, with an updated glance and reason.
- Reject lite / standard / full if offered as the phase-shape pick — return to the proposal.
- **Session auto-continue:** When the author has opted into session auto-continue for this run, and no open questions remain (scan Design for concrete `QDn (short name)`, then Tech when present for `QTn (short name)`, then root `## Open questions` when present for `Qn (short name)` — same order as [stage-detection.md](../stage-detection.md) › Stage detection › Session auto-continue; Design is always scanned even when locked), treat the opt-in as settlement of the proposal — do not pause for a separate approve/edit (MAY still show the glance as progress). When any remain, stop and list each item; do **not** offer soft-promote-confirm to proceed past them under auto-continue. After the cold-reader pass, finish three-bucket triage; ask-person leftovers halt the chain the same way. Hard human needs (missing conventions that block writing, unlock-vs-deviate conflict, blank Pre-flight **Answer** rows that need a person, surprise SCM ask, or similar) still stop — they are not soft waits. When phases land and Progress is `plan` with `## Phases` present, report that next step is implement and MUST NOT start implement or archive — but if any Pre-flight **Answer** is still blank, say Pre-flight must be filled before phase 1 may start (see [Pre-flight collect](#pre-flight-collect)); do not call the folder ready to implement while those Answers are blank. Opt-in off keeps the wait above. Auto-continue never starts implement or archive.

### Extend after settlement

**Soft promote confirm.** After the author settles the proposal — and after soft-promote confirm when any Tech or root Open question remains (or when none remain) — extend the root. Confirm MUST NOT invent answers to the listed questions. Without soft-promote confirm when those Qs remain, do not write Phases or change Progress.

**Extend in place (SL2/R2 (extend in place)):**

1. Keep existing frontmatter keys, sibling links, and Source (and any legacy `## Code scope` on an older root). Do not wipe them.
2. MAY add `## Pre-flight` when needed (see [Pre-flight collect](#pre-flight-collect)).
3. MUST add exactly one `## Phases` table with columns Phase, Name, Status, Tier, Close, Depends on, Combinable with, Tracker phase (SL3/R1 (single phases table)). New Status cells start at `Not started` (Shared/R4 (phase status values)).
4. MUST append phase packets after Phases (and optional Prerequisites).
5. MUST NOT emit a separate Progress overview table, `phase_status` frontmatter, `<slug>.plan.md`, `<slug>.gate.md`, or `## Flow`.
6. Set `progress: plan` when the current value is `design` or `tech` (monotonic).

Each phase uses the same block:

| Section | Content |
| ------- | ------- |
| **Goal** | One delivery increment — what exists when this phase is complete. MUST NOT paraphrase Design goals or tech rules (R9 (phases from slices)) |
| **Covers** | Bullet list of Design goal IDs plus slices and additive rules this phase satisfies, each in full form (including scoped `SL…/R…` / `Shared/R…` when vertical tech is present). Each bullet is one full id or a tight group of related ids. A comma-separated paragraph is not the form |
| **Read first** | Links to the tech-doc sections this phase needs. The implementer reads only these. When `<slug>.tech.md` has **Vertical Slices**, link whole contiguous slices (**Shared** when needed, plus the target slice or slices) — UI subsections travel with the slice (R10 (contiguous read first)). When tech is a **flat body** (no `SL` wrappers), link the tech file once (document-level cite); the contiguous range is the first content heading through end of file (or through **Cross-cutting** when that `##` exists). MUST NOT invent fake `SL` wrappers for single-concern or UI-only flat tech. Do not cite Design because `tech` was `skipped`. Historical `.logic.md`, `.contracts.md`, and `.ui.md` keep per-section anchors until a person converts them (SL3/R3 (read first cites tech)) |
| **Tier reason** | Optional one-line deciding factor. Binding Tier / Close / Tracker phase live on the Phases row only (SL3/R2 (packet headers)) |
| **Not in this phase** | Adjacent work the implementer must leave alone |
| **Approach** (advisory) | Omit when slice flows already order the work. When present, it states build order, vertical compile or test checkpoints, and non-obvious seams; cites rule ids. Symbol-level wiring notes are allowed. Full file lists and pasted modules are not — Lands in stays the file contract. It must not be a sentence that only says the flows already decide the order. It stays advisory. Component and state detail stays in the tech **UI** subsection (SL3/R2 (approach optional)) |
| **Test plan** | Binding when the phase changes executable behaviour under a Lands in line. Names new tests, key negatives, and where they land (path or suite symbol). Omit, or mark n/a with a one-line reason, for doc-only or prose-only phases. Done when stays verify-only and MUST NOT replace Test plan |
| **Acceptance scenarios** | `A<phase>.<n>` list items with a title-line markdown checkbox, Given / When / Then, each with a Kind-aware Trace (below) and **Check** `automated`, `agent`, or `human`. Behaviour only. Dotted sub-phase ids use `A` + phase id + `.` + ordinal (for example phase `1.1` → `A1.1.1`) |
| **Done when** | The tier's default verify first, plus any stronger command this phase needs, then phase-specific regressions. No scenario-range or lone scenario-id pass lines — those ticks live on the scenario titles. Who runs each line is **Gates** |
| **Gates** | One row per check: Check, Owner (`automated`, `agent`, or `human`), Evidence. Every scenario **Check** appears here. No tick column |
| **Ask-before** | `—`, or the phase-specific person stop. Do not repeat the global stops in [implement.md](implement.md) |
| **Close-out** | Leave result lines blank. Seed `Ran while awaiting: —`; implement updates it as durable cascade-reopen state |
| **Sub-tasks** | Optional. Each sized for one implement session, with a Status cell on the packet. Name the sub-task by slice or rule id. No file-path column (SL3/R1 (drop deliverables)) |

### Phases from tech slices

When `<slug>.tech.md` is present with **Vertical Slices** (or a flat single-slice body), treat slices as planning inputs (R9 (phases from slices), D10 (slice phase cardinality)):

1. Map slices to phases. Combine small or coupled slices by default — MUST NOT force one phase per slice.
2. Split one slice across sessions only for verification or human-close boundaries. Use dotted sub-phase ids `N.M` (for example `1.1`, `1.2`) that still Cover that slice. Phases cells accept both integer `N` and dotted `N.M` (`PhaseId`).
3. Attach **Shared** to the first phase that exercises it. MUST NOT invent an unverifiable Shared-only or types-only phase.
4. Scan **Cross-cutting boundaries and rollout** into Pre-flight, Ask-before, Close `human`, or Gates as appropriate — including cross-cutting UI (accessibility, responsive layout, auth, iframe / host constraints) (R11 (crosscut to gates)) — see [Pre-flight collect](#pre-flight-collect).
5. Write a delivery-increment **Goal**, **Covers** as a bullet list of Design goals plus slices/rules (each bullet one full id or a tight related group — not a comma-separated paragraph), and contiguous **Read first**. Omit **Approach** when slice flows already order the work. When the flows do not, **Approach** states build order, useful vertical checkpoints, and non-obvious seams; cite rule ids; symbol-level wiring notes are allowed — no full file lists or pasted modules. For executable phases, add **Test plan** naming new tests, negatives, and where they land; doc-only phases omit or mark n/a with a one-line reason. Multi-slice: whole slices (UI travels with the owning slice). Flat body: one document-level tech link spanning the flat content range (R10 (contiguous read first)).

**Historical dual-read.** When the folder still has only historical `.logic.md` / `.contracts.md`, legacy `<slug>.ui.md`, or folded Design **Technical notes**, keep today’s per-section **Read first** anchors until a person converts them (R13 (historical dual-read)). Do not invent slice phases from absent vertical tech. MUST NOT emit `<slug>.ui.md` or fold into Design for new work. Do not cite Design goals or journeys as **Read first** because `tech` was `skipped`.

### Pre-flight collect

Before treating the root as ready to implement (and before phase 1 may start):

1. Scan every phase **Ask-before** and any foreseeable global stop the packets can predict (new dependency, new command, secret name, branch or cloud consent).
2. When `<slug>.tech.md` has **Cross-cutting boundaries and rollout**, map each item into Pre-flight, Ask-before, Close `human`, or Gates as appropriate (R11 (crosscut to gates)) — including accessibility, responsive, auth, and iframe / host UI constraints. Every cross-cutting migration, secret, authentication, or stored-data boundary MUST land in at least one Pre-flight row, ask-before stop, or human gate. A Pre-flight note MUST NOT replace a required human Close or Gates owner for those boundary kinds.
3. Write each item as a row in the top-level **Pre-flight** section (before `## Phases`): **Item**, **Kind**, **Answer**, **Asked from** (phase id or `global`). Omit the section only when every **Close** is `automated` and no foreseeable person input exists.
4. Stop for the person's answers. Record them in **Answer**. Secret values MUST NOT be written — record the secret name only.
5. Do not treat the root as ready to implement, and do not start phase 1, while any Pre-flight **Answer** is blank.

Unpredicted Ask-before stops in [implement.md](implement.md) still apply at run time. Point authors at [Phase close](../design-quality.md#phase-close) for when a **Depends on** cell needs the `1 (needs sign-off)` suffix, and at [Phase sizing](../design-quality.md#phase-sizing) for placing human-checked work late.

Rules:

- As few phases as safely possible. Split only when a phase would span unrelated surfaces, cannot pass verify midway, or is honestly easier to review in two passes. More than about five phases needs a one-line reason under `## Phases`. Detail: [design-quality.md](../design-quality.md). When vertical tech is present, combine small or coupled slices by default; do not open with a Shared-only / types-only phase (R9 (phases from slices), D10 (slice phase cardinality)).
- Phase size stays outcome-based. Do not default to 2–5 minute micro-steps.
- Set each phase's **Tier** with [Phase tier](../design-quality.md#phase-tier). Rate this phase, not the feature, and not by file count. The label in the Phases row matches any optional packet **Tier reason**. Read **Complexity hotspots** via Convention lookup when that subsection has filled bullets. If it is missing, empty, or still a placeholder after lookup, use the generic rubric and do not ask.
- The tier selects the default commands in **Verify tiers** (via Convention lookup; when **Lands in** paths span packages, each package’s verify row applies to work under that package — no global winner). If that subsection is still the placeholder after lookup, ask — offer to save the answer via [fill-conventions.md](fill-conventions.md) so later phases do not ask again. Do not invent a build pipeline. A phase that needs a stronger check names that command in **Done when** and keeps its tier. A **Done when** command must come from **Verify tiers** or **Other commands** resolved by Convention lookup; a command that is not already listed there is flagged in the phase (one line, "new command — confirm before running") so the implementer asks before the first run.
- Read **Documenting changes** via Convention lookup. If that subsection is still the placeholder after lookup, ask — offer to save the answer via [fill-conventions.md](fill-conventions.md) so later promotes do not ask again. If **Policy** is the explicit value `none` (or the whole subsection is `none`), do not add docs todos. When filled and not none: for each phase that changes a surface the convention names (project docs, code docs, other markdown), add a **Done when** line that names the update (for example "Project docs / code docs updated per Documenting changes"). Do not add a landing row or a deliverables row for that doc update (SL3/R4 (docs on done when)). Prefer attaching that line to the phase that changes the surface, not a standalone docs-only phase, unless that is the only change. Do not add a Documenting or As-built section to `<slug>.design.md` or tech siblings for this.
- Set each phase's **Close** with [Phase close](../design-quality.md#phase-close). The Phases Close cell is binding. Packets MUST NOT repeat a Close header. `automated` when every **Gates** owner and every scenario **Check** is `automated` or `agent` (owner `agent` counts as automated for Close). Any `human` owner forces **Close** `human`. Close MUST NOT be a third value such as `agent`. A combinable group is `human` if any member is `human`. Do not leave **Close** for the implementer to infer.
- **Gates** names who runs each check. Owner `automated` is a command, a test, or a result the review can show from the repo. Owner `agent` is an in-session observation the implementer evidences in Close-out (prefer for visual or copy the agent can observe). Owner `human` is a person — required for auth, secrets, stored-data, and migration checks; do not recommend `agent` for those. When a scenario or Gates row checks executable behaviour under a **Lands in** line (rules, scripts, or other runnable logic), the owner MUST be `automated` and the phase **Test plan** MUST name the committed tests; owner `agent` MUST NOT satisfy that gate. Throwaway manual runs (ad-hoc REPL, one-off shell, uncommitted scratch) MUST NOT count as `automated` evidence for executable logic. Prose, skill wording, or observable layout/copy the agent can quote or capture MAY use `agent` when Close-out names the check and an evidence ref (path, screenshot, or artifact); a missing evidence ref fails that row at review. Do not add a row for the implement review pass. Do not add a Gates tick column — pass state lives on the scenario title checkbox. **Ask-before** is `—` when this phase has no extra person stop. When scenarios do not share an owner, leave human scenario title ticks unchecked until person accept; do not put those IDs on their own **Done when** line. When the matching **Verify tiers** row is the explicit value `none` (no command for that tier), that row MUST NOT authorize owner `agent` for executable behaviour under a **Lands in** line — those stay `automated` with named committed tests, or the plan is defective. For non-executable review-observable evidence, `none` may still use `automated` or `agent` only if the row names concrete evidence from the repo (for `agent`, Close-out note plus path or artifact ref); otherwise set **Close** `human`. Do not treat `none` or an unresolved `{{command}}` placeholder as satisfied.
- Phases start at **Not started** in the Status column (Shared/R4 (phase status values)). MUST NOT write `phase_status` frontmatter. MUST NOT emit a separate Progress overview.
- **Depends on** and **Combinable with** are the order gate — the root `## Phases` table. `—` means none. **Close** in that same glance is who can finish the phase. A **Depends on** target that must wait for person accept uses the suffix `1 (needs sign-off)` on that phase id — see [Phase close](../design-quality.md#phase-close). A Mermaid graph is optional, and only when there are more than four phases; the root `## Phases` table is the structural source of truth.
- Collect predictable person inputs into **Pre-flight** and record answers before phase 1 may start — see [Pre-flight collect](#pre-flight-collect).
- **Read first** links the tech-doc sections this phase needs, not whole docs (except flat-body document-level cites). Do not restate them. When `<slug>.tech.md` has **Vertical Slices**, link whole contiguous slices (**Shared** when needed, plus the target slice or slices) — UI subsections travel with the owning slice. When tech is a **flat body**, link the tech file once; serial implement resolves one contiguous range from the first content heading through end of file (or through **Cross-cutting** when present) (R10 (contiguous read first), SL3/R3 (read first cites tech)). Do not cite Design goals or journeys because `tech` was `skipped`. Historical `.logic.md` / `.contracts.md`, legacy `<slug>.ui.md`, or folded Design **Technical notes** keep today’s per-section anchors until converted. Prefer phase headings so implement handoff can path-cite **Goal** and **Done when**, and **Approach** only when that heading exists, instead of pasting accepted Design prose into the phase brief ([implement.md](implement.md) › Phase brief).
- **Handoff cites.** Emit every phase so the serial-SDD brief can keep control fields inline and treat **Goal** and **Done when** as root-path cites (phase heading or anchors). Cite **Approach** only when that heading exists. Do not emit **Deliverables**. Do not write packet text that expects the brief to restate Design. **Gates** and **Close-out** stay separate sections. Do not merge them.
- Each acceptance scenario opens with a markdown checkbox on the title line (`- [ ] **A…**` / `- [x] **A…**`), then a Kind-aware journey or list Trace and a **Check** of `automated`, `agent`, or `human`. **Check** and the **Gates** owner for that scenario use the same word. Trace cites Design — MUST NOT paste full Design journey prose or Expected behaviour paragraphs into the packet.
  - **Kind: feature** (or missing Kind): each scenario names the `<slug>.design.md` journey step it checks (`Journey: …`), or `Journey: —` for a rule with no journey step. A journey step no scenario checks is a gap.
  - **Kind: bugfix**: each scenario's **Trace** maps one-to-one onto one item from Current / Expected / Unchanged behaviour (name the list and item, or an equivalent clear form). Journey-step traces MUST NOT be required. At least one scenario in the packets MUST be marked **Regression: yes** (the scenario that proves the fix).
- For bugfix, the regression scenario's Reviewing / Done Close-out MUST record red-before-green evidence (failed without the fix; passed with it — command, manual repro, or equivalent). That rule applies to the regression scenario only; it does not force TDD for every phase. "Require TDD unless **Project conventions** say so" still holds.
- Replace every `{{…}}` placeholder. Strip every HTML comment.
- Omit empty **Prerequisites**, **Follow-ups**, **Risks**, and **Decisions**. A root decision continues the `<slug>.design.md` ID sequence and does not repeat a decision already recorded there. After design is locked, product or behaviour gaps go under root `## Open questions` as `Qn`; technical or phase-blocking gaps go under Tech `## Open questions` as `QTn` (Shared/R3 (post-lock product root), SL2/R2 (discover to tech)) — not into locked `<slug>.design.md`. Do not guess into Tech Rules.
- Risks only when they change approach, sequencing, or testing.

### Approach contract

**Approach** stays advisory. Omit it when slice flows already order the work (SL3/R2 (approach optional)). **Done when**, acceptance scenarios, **Close**, and **Gates** stay the binding check. Agents are the primary packet readers; humans skim execution order. The file contract is each **Lands in** line. The packet does not add a second file list (Shared/R2 (one file contract)).

**MUST:**

- Omit **Approach** when slice flows already order the work.
- When **Approach** is present, state build order, useful vertical checkpoints, and non-obvious seams; cite rule ids in full form. Cite the owning ID; do not re-author the full rule body (R6 (cite once reminders)). Symbol-level wiring notes are allowed.
- Keep **Gates** and **Close-out** as separate sections.

**MUST NOT:**

- Include **Deliverables**, or any other file list, on a new packet (SL3/R1 (drop deliverables)).
- Use **Approach** as a file-path build list that replaces Lands in, or paste modules into **Approach**.
- Write **Approach** as a sentence that only says the flows already decide the order.
- Paste full rule bodies into **Approach** as restated doctrine.
- Put component or state detail in **Approach**. That detail stays in the tech **UI** subsection.
- Add a validate fence-size check for packet code blocks (reject large blocks by guidance only).
- Add default person stops beyond Pre-flight, Ask-before, and Close `human`.
- Require TDD unless **Project conventions** say so (bugfix red-before-green on the regression scenario is not a global TDD policy).
- Default phases to 2–5 minute micro-steps.
- Add host todo lists or plan-mode frontmatter (for example YAML `todos`) as a second status store (R5 (plan body authority)).
- Write a separate `<slug>.plan.md` for new work, or put Status in frontmatter `phase_status`.

### Test plan contract

**Test plan** is binding for which new automated tests must exist for that phase. **Done when** keeps verify commands and regressions only. It MUST NOT replace **Test plan**.

**MUST:**

- Include **Test plan** when the phase changes executable behaviour under a Lands in line. Name new unit or integration tests, key negatives, and where those tests land (path or suite symbol).
- For doc-only or prose-only phases, omit **Test plan**, or mark n/a with a one-line reason.

**MUST NOT:**

- Use **Done when** as the only new-test list.
- Treat Test plan paths as a second file contract that replaces Lands in.
- Require red-before-green globally unless **Project conventions** already say so.

### Bounds

Do not create branches, worktrees, or commits unless the user explicitly asks in this conversation. MUST NOT run [update.md](update.md) as a silent side effect of promote to implementation phases (SL3/R1 (route update)).

## Locked design conflict

When this stage would need to change locked `<slug>.design.md` (Progress already past `design`, or this promote will lock it), stop (SL4/R2 (conflict stop)). Offer exactly two Fixed-choice options:

1. **Record a design deviation** — leave design unchanged; append under root `## Design deviations` with date, what departed, why, and affected goal / journey / behaviour IDs (SL4/R3 (design deviation record)).
2. **Unlock and update design** — explicit person approval; amend design; update dependent siblings in the same session; remind Linear refresh when linked; leave `progress` unchanged (D7 (unlock keeps progress)).

MUST NOT invent a third silent path. After lock: product or behaviour questions go under root `## Open questions` as `Qn`; technical or phase-blocking questions go under Tech `## Open questions` as `QTn` (Shared/R3 (post-lock product root), SL2/R2 (discover to tech)) — MUST NOT add `QDn` items to locked design on the routine path.

## Ready to implement

Walk the checklist in [design-quality.md](../design-quality.md). Fix gaps, or add an open-question item: before lock, a `QDn` in `<slug>.design.md`; after lock, product or behaviour under root `## Open questions` as `Qn`, technical or phase-blocking under Tech Open questions as `QTn`. Point at it with `> **Open:** QD1 (short name)`, `QT1 (short name)`, or `Q1 (short name)` by home. A Tech (or root) item MAY remain only when its **Blocks** line does not include phase 1 (SL2/R4 (phase one blocks)). Ready checks look at Tech Open questions (and root when present) for Blocks — not Design product Open questions. Every Pre-flight **Answer** MUST be filled before phase 1 may start (see [Pre-flight collect](#pre-flight-collect)).

## Mechanical validate

After the root is extended (and before Stop), resolve `<skill-root>/scripts/validate` (skill-root is the directory that contains `SKILL.md` and `stages/`) and run it on the folder’s full path `…/spec_docs/<slug>/`. A person may run the same path by hand.

- **Script ran** (exit 0 or findings). Fix every finding. Do not skip because of findings. Then continue with judgment readiness only (design-quality gaps above).
- **Script failed to run** (missing, not executable, or shell launch error — not a findings exit). Fall back to manual mechanical checks: placeholders, HTML comments, `[SUGGESTION:`, bare ID citations, Phases **Close** vs Gates, scenario **Check** vs **Gates**, bare basenames. Do not treat a findings exit as fallback.

## Root Phases on promote write

**In short:** Promote adds exactly one body `## Phases` with a Status column. No `phase_status`. No separate Progress overview.

When this stage extends or refreshes phases on the root:

1. Emit or refresh body `## Phases` with columns Phase, Name, Status, Tier, Close, Depends on, Combinable with, Tracker phase (SL3/R1 (single phases table), Shared/R4 (phase status values)). Phase cells MAY use dotted sub-phase ids `N.M` (`PhaseId`).
2. New rows start at Status `Not started`. Preserve existing Status values when refreshing an already-started table.
3. MUST NOT write frontmatter `phase_status`. MUST NOT emit a separate Progress overview.
4. Copy Tier / Close / Depends on / Combinable with / Name from the phase packets. Tracker phase cells default to `n/a` until Linear returns an id (`see` [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md)).
5. Packets MUST NOT repeat binding Tier / Close / Tracker phase headers (SL3/R2 (packet headers)). Packets MAY keep a one-line Tier reason. Packets MUST NOT become a second Tracker Phase id store or a second status home.
6. Tech promote and create MUST NOT invent Phases.

## Update folder Progress

Do not rewrite Design for Progress or tech (R5 (design readonly gate), SL4/R1 (lock after design)). Quiet Design has no Doc index on new work.

Set `progress: plan` only when the current value is `design` or `tech` (monotonic — [progress-and-kinds.md](../progress-and-kinds.md) › Progress); a folder already at `implementing` or `archived` keeps its Progress value even when this stage edits packets.

**Progress home:** `<slug>.md` frontmatter `progress` / `tech` (Shared/R1 (root frontmatter keys)). Never write Progress onto Design. MUST NOT emit `## Flow`.

When the root is missing and Design exists (interrupted create), do not settle `tech` as `skipped`. A new write of `tech` is `pending` or `emitted` only (Shared/R1 (tech values)). If `<slug>.tech.md` exists, create `<slug>.md` from [templates/root.md](../templates/root.md) with `tech: emitted`, frontmatter `kind`, `epic` when applicable, `progress: plan`, sibling links, and Source, then extend with Phases + packets. Do not add `## Code scope`. If `<slug>.tech.md` does not exist, stop and offer writing the technical spec. Do not create a plan root. MUST NOT create `<slug>.gate.md` or `<slug>.plan.md`.

When `Progress` changes to `plan` (this promote) or any later root change lands from this stage’s path, run [linear-sync/status.md](linear-sync/status.md) › Progress → Tracker Spec when write-back is allowed (G3 (status mirror), R11 (status mirror), R12 (selective tracker writes)). Update **only** the Tracker Spec by its stored frontmatter `work_item` id. On a real Progress delta, append a progress-log comment; no-op → none (R13 (progress log)). MUST NOT run full explicit sync for a routine root change. `work_item: n/a` (or missing) → skip (R22 (reference gate)). MCP / map missing → warn once; skip write-back (R1 (conventions gate), R21 (mcp session)). Linear MUST NOT drive Progress (G7 (repo canonical)).

## Tracker Phases after promote write or edit

After the root is extended with Phases, or a dispatch-unit change lands (phase added, removed, renumbered, renamed, combinable grouping changed, or **Depends on** changed), run [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) when write-back is allowed (G2 (tracker phases), R4 (freeze before plan)).

**Phases exist.** “Plan exists” for Tracker hooks means root `## Phases` is present. MUST NOT require `<slug>.plan.md` for new work. Without `## Phases`, Tracker Phase work is a no-op (R5 (thin noop)).

**Tracker phase ids** for new work live in the root Phases **Tracker phase** column. Packets MUST NOT carry a binding Tracker phase header. Combinable phases in one dispatch unit share one value (R6 (repo-stored phase identity)).

### When write-back is allowed

Frontmatter `work_item` is a real id (not `n/a`), Work items conventions for create are filled, and Linear MCP is usable:

1. Build dispatch units from the root `## Phases` table — one phase, or one combinable group.
2. For each unit whose Tracker phase cell is still `n/a` → create one Tracker Phase (`parentId` = Tracker Spec id) and write the returned id onto the Phases cell for every phase in that unit.
3. For each unit that already has a stored id → update that id in place when body source fields changed. Preserve the id through renames and renumbering; never title-search (R8 (direct and selective update)).
4. When a unit with a stored id is removed → cancel + reason comment, remember that id, then remove the repo field (R9 (cancel removed)). Leave unreferenced Linear work alone (R7 (unreferenced leave)).
5. After those creates, updates, and cancels, run [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) › Blockers once for every unit with a real id. Run it even when the only change was **Depends on** and no description was rewritten.

### When write-back is not allowed

- **`work_item: n/a` (or missing).** Skip all Tracker Phase writes on this routine hook. Do not call Linear discovery (R22 (reference gate)). Explicit `/spec linear sync` remains available for create/repair ([linear-sync.md](linear-sync.md) › Explicit sync).
- **MCP or conventions missing.** Warn once; skip write-back; keep the root as written (R1 (conventions gate), R21 (mcp session)).

Do not create Tracker Phases before `## Phases` exists. Do not invent a skill remote-agent launcher or auto-assign a coding agent (R16 (human gated launch)). Routine promote hooks stay selective — they MUST NOT run full explicit sync (R8 (direct and selective update), R12 (selective tracker writes)).

## Cold-reader pass

After Phases and packets are written (and Mechanical validate / Ready walks for this promote are done), and immediately before Stop, run the cold-reader pass in [design-quality.md](../design-quality.md) › Cold-reader pass.

**Artifact under review:** the written root `## Phases` plus packets, linked against `<slug>.tech.md` contracts.

**Host:**

- When the session has a subagent tool, MAY spawn exactly one read-only cold-reader for that pass. The cold-reader MAY propose doc edits; the parent applies triage. MUST NOT edit application code. MUST NOT replace the per-phase implement review pass under [implement.md](implement.md) › Review gate.
- When it does not, the parent MUST run the same checklist in-session as a bound cold re-read. Same-session mode MUST still produce an explicit triage list. It MUST NOT invent Ask-person answers during the fallback.

Triage every finding into tighten-docs, ask-person, or safe-local per that section. Apply or record all findings before the Stop reply. Finish triage before phase 1 may start. This pass MUST NOT replace soft-promote, proposal waits, or archive approvals. Soft-promote and proposal waits stay before the write; existing Stop chat duties stay after the pass.

## Stop

Tell the user the folder path, the first phase, its tier and the reason, its **Close**, its Done when, remaining open questions, and that implementation is `/spec` implement on this folder — one phase per session unless the packets mark phases combinable. Under session auto-continue: after phases land, report that next step (and any blank Pre-flight Answers that must be filled before phase 1) and MUST NOT start implement or archive — the runway ends here.
