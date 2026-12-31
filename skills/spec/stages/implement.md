# Implement one phase, or archive

Execute one phase (or one sub-task, or one combinable group) from `<slug>.md` packets (G3 (single phase home), SL3/R3 (implement write home), R3 (path identity)). Prefer one active spec at a time unless the user is explicitly working on another. Resolve only D1 (role map) names from [spec-docs.md](../spec-docs.md) › Spec docs; do not dual-read bare basenames or rename them (R4 (no auto migrate)). MUST NOT run [update.md](update.md) as a silent side effect of implement or archive (SL3/R1 (route update)).

**Write home (new work):** every phase execution edit MUST modify only `<slug>.md` — Status cells, scenario and Done-when checkboxes, Close-out, `Ran while awaiting`, Follow-ups, and Tracker phase links (SL3/R3 (implement write home)). MUST NOT open or patch a separate `<slug>.plan.md` for new work. MUST NOT write frontmatter `phase_status`.

## Preconditions

**Epic folder.** When `<slug>.epic.md` is present under the resolved folder path, stop here, before step 1 and before Phase selection (R4 (refuse gates)). Reply with [stage-detection.md](../stage-detection.md) › Stage detection › Refusal, naming each suggested spec (with Status from the epic) and the task names, or none. Do not start phase work, set a phase status, or change the folder. A child slug is its own folder and is not stopped here. This stop covers implement and continue only. Archive of a child may update the parent epic's S Status.

**Stored skip (SL1/R3 (skipped is resume)).** When root `tech` is `skipped` and `<slug>.tech.md` is missing, stop here, before step 1 and before Phase selection. Offer writing the technical spec. Do not start a phase. On yes, run [tech-specs.md](tech-specs.md). After that write, set `tech: emitted` and leave `progress` unchanged when it is already `plan` or later.

1. Open the folder by its full repo-relative path `…/spec_docs/<slug>/` (R3 (path identity)). When only one tree exists, root `spec_docs/<slug>/` is that path. When the author gives only a bare slug and more than one tree has that folder, ask which full path before opening. If it is under that tree’s `archive/`, stop unless they asked for a doc correction. Archive › Epic parent Status resolves the parent only under this child’s home tree (R6 (same tree epic)).
2. Resolve Progress per [stage-detection.md](../stage-detection.md) › Stage detection (root frontmatter `progress` / `tech`). Progress is `plan` or `implementing`, and `<slug>.md` has `## Phases` with no `{{…}}` and no `[SUGGESTION:` in Design or packets. If Progress is `plan` but `## Phases` is missing, stop and tell the author to promote to implementation phases. Do not invent Phases during implement.
3. Default read set: root body **Phases** (Status column — G3 (single phase home), Shared/R4 (phase status values)); the **active phase** packet on the same root; the tech-doc sections that phase lists under **Read first** (not whole tech docs — whole contiguous slices when vertical tech is present; UI subsections travel with the slice); and the Open-questions **Blocks** scan (Phase selection step 4 — Tech Open questions when present, plus root `## Open questions` when present; SL2/R3 (blocks scan homes)). Do **not** require the whole Design every phase. Do **not** treat Design product Open questions as phase Blocks by default. Open `<slug>.design.md` only when Read first, Covers, scenario Trace, or an explicit cite requires it — not for the Blocks scan alone. **Sibling contract (new work):** root frontmatter `tech` and `<slug>.tech.md` file presence — MUST NOT prefer or emit Flow / Present? / Depth.
4. When this unit needs verify, stack, or other project facts, resolve **Project conventions** via [create-spec.md](create-spec.md) › Convention lookup (R5 (conventions by touch), D4 (conventions by touch), Shared/R3 (read and lookup)). Before `<slug>.tech.md` exists, the agent may read the repo. Convention lookup reads the home tree README, then the root README for empty `{{…}}` placeholders. After `<slug>.tech.md` exists, a package-tree README applies to **Lands in** paths under that package. There is no walk of a code-scope table. Home stays author-chosen. A path list must not decide home.

On the first phase that leaves **Not started**, set `progress: implementing` on root frontmatter when the current value is earlier (Shared/R2 (progress monotonic)). MUST NOT emit `## Flow`. Do not rewrite Design for Progress (R5 (design readonly gate), SL4/R1 (lock after design)). When that Progress change lands, run [linear-sync/status.md](linear-sync/status.md) › Progress → Tracker Spec when write-back is allowed — Tracker Spec only; not a full sync (R11 (status mirror), R12 (selective tracker writes)).

## Phase selection

**Status home:** Read and write per-phase Status from the root `## Phases` Status column only (Shared/R4 (phase status values), SL3/R1 (single phases table)). **Depends on** / **Close** / **Combinable with** / **Tier** / name / Tracker phase come from that same Phases table. Packets MUST NOT repeat binding Tier / Close / Tracker phase headers (SL3/R2 (packet headers)).

1. If a phase is `Started` or `Reviewing` → continue that phase. If it is `Started` from a prior session (not one just set in this turn), first inspect the working tree on the **Lands in** paths inside that phase's **Read first** range, read-only (for example `git status` / `git diff` on those paths), and record what you find (matches packets, partial, or unexpected) before continuing — do not assume the tree matches the packet Close-out, which may be empty. Once `<slug>.tech.md` exists, those **Lands in** lines are the contract. An older packet file list is not (SL4/R1 (brief paths), Shared/R2 (one file contract)). `Blocked` and `Awaiting sign-off` are parked states, not automatic continue-targets, and do not occupy the active slot (R4 (active slot)).
2. Else the first ready phase whose status is `Not started` and whose **Depends on** is satisfied (below). A blocked unit resumes only when the person explicitly names that phase or asks to resume the blocked unit; set it to `Started` before continuing it.
3. **Depends on.** Read the Phases **Depends on** cell. `—` means no dependency. Parse each token as a bare phase id or `<id> (needs sign-off)` (D4 (marker syntax)); any other shape is a defect — stop and name it. A token is satisfied when its target is `Done` or `Deferred`, or when the target is `Awaiting sign-off` and the token is unmarked (R5 (depends default)). A token is **not** satisfied when the target is `Blocked`, still open (`Not started` / `Started` / `Reviewing`), or `Awaiting sign-off` with the needs-sign-off mark — the dependent MUST NOT start until that clears (R5 (depends default), R7 (blocked dependents)). Name the blocking entry when stopping.
4. Before starting the unit, scan Tech Open questions (when present) and root `## Open questions` (when present) for an unresolved **Blocks** line naming this phase (by number) or naming a gate this unit would cross (SL2/R3 (blocks scan homes)). Do **not** treat Design product Open questions as phase Blocks by default. If a matching Tech or root Blocks line exists and is unresolved, stop and name the question instead of starting.
5. If **Combinable with** names the next siblings and the user wants one session, implement them together when the combined work still has one verifiable outcome.
6. A `Blocked` phase is parked outside the active slot and stalls only phases that list it in **Depends on**. Independents whose Depends on is satisfied MAY start (subject to the one-active-unit rule) (R7 (blocked dependents)). Unmarked `Awaiting sign-off` does not block unmarked dependents. If no ready phase remains and any phase is still `Awaiting sign-off`, go to Stop and resume › Batched sign-off — do not invent work. If only blocked work remains, name it and stop; do not resume it without an explicit request.

When starting an allowed phase, first inspect every phase currently `Awaiting sign-off`. In each such phase's **Close-out**, append the starting dispatch unit's phase id(s) to `Ran while awaiting`, comma-separated and without duplicates; if an older packet lacks that line, add it. This root-packet record is required even when the new unit is independent and even when Linear write-back is unavailable. Then set the selected unit to `Started` on the Phases Status cell.

Before writing code, tell the user the phase, its tier, the reason, its **Close**, and the exact verify / Done-when command(s) that will run, so they can switch model or effort, see whether a person must continue, and see what will execute before it runs. A combinable group uses the highest tier among its members. Its **Close** is `human` if any member is `human`; otherwise `automated`. A sub-task uses its phase's tier and **Close**. When `tech: skipped` (no `.tech.md`) and the phase has no explicit tier reason that raises it, prefer **Low**.

Read **Close** from the Phases table. Packets MUST NOT carry a competing Close header. If **Close** is missing, stop and ask. Do not treat a missing **Close** as `automated`.

Match the session to the tier:

- **Low.** Make the change and run verify. Keep today's lighter pre-code bar (no Lands in hard stop).
- **Medium.** Before writing code on a Medium phase (or combinable group whose highest tier is Medium or High), confirm each Lands in path inside the unit's Read first range that is not marked `new` exists in the working tree, and each named non-`new` symbol still resolves where the tech doc says (exact heading segment or identifier string after ›; no AST). Skip path existence and symbol resolve when the Lands in symbol or mode is `new`. On a miss with no intentional departure: stop; do not edit code; set Status `Blocked`; fill Close-out **Blocked** with reason, date, and check id; command line `n/a — pre-code Lands in`; free the active slot. Soft warn-and-continue without a recorded Close-out departure MUST NOT be used. Fix the packet or tech Lands in line, or record an explicit Close-out departure naming the new path or symbol, then resume. After that pre-code check passes (or the line is `new`), read the linked tech section, and check the failure-mode scenarios before closing.
- **High.** Same pre-code Lands in hard stop as Medium (including combinable groups whose highest tier is Medium or High). Before writing code, also state the approach and how it handles the deciding factor. Read the callers of any contract that changes. Ask before any fork. Record in **Close-out** how each failure mode was checked.

Match the session to **Close**. Run the **Gates** rows owned `automated` or `agent`. Leave rows owned `human` unchecked. Do not treat a human check as passed because the review pass was satisfied. For each `agent` row: observe in-session, record Close-out evidence (short note plus path or artifact ref), then mark passed. If required observation tools are unavailable, MUST NOT pass the row — stop and ask, or retag it `human` and record that under Close-out.

If the rating turns out wrong, update the Tier label on the Phases row (and optional packet Tier reason), and record the change under **Close-out** deviations. If the work needs a person and **Close** says `automated`, set **Close** to `human` on the Phases row and record it under **Close-out**. Do not change `human` to `automated` unless the user asks.

## Locked design

Once root `progress` is `tech`, `plan`, `implementing`, or `archived`, `<slug>.design.md` is locked (SL4/R1 (lock after design)). Routine implement and archive MUST NOT silently edit locked design.

When implementation conflicts with locked design, stop (SL4/R2 (conflict stop)). Offer exactly two Fixed-choice options:

1. **Record a design deviation** — leave design unchanged; create root `## Design deviations` on first use; append an entry with date, what departed, why, and affected goal / journey / behaviour IDs (SL4/R3 (design deviation record)).
2. **Unlock and update design** — explicit person approval; amend design; update dependent siblings in the same session; remind Linear refresh when linked; leave `progress` unchanged (D7 (unlock keeps progress)).

MUST NOT invent a third silent path. After Design locks, new product or behaviour questions go under root `## Open questions` as `Qn (short name)` (root sequence; Shared/R3 (post-lock product root), SL4/R4 (post promotion questions)). New technical or phase-blocking questions go under Tech `## Open questions` as `QTn (short name)` (SL2/R2 (discover to tech)). MUST NOT add `QDn` items to locked `<slug>.design.md` on the routine path. Point at them with `> **Open:** Qn (short name)` or `> **Open:** QTn (short name)` from packets as needed.

If implementation shows scope, non-goals, or glossary are wrong, use the conflict stop above — do not silently patch Design and continue.

## Serial SDD

**In short:** Multi-unit plans dispatch one fresh implementer at a time. One-phase (or one combinable unit) stays in the parent. Parallel implementers are forbidden.

Steps below assume the host has subagents. When it does not, apply [No subagents](#no-subagents) to the dispatch and review steps.

1. Count remaining dispatch units (each open phase, or one combinable group as one unit). Prefer one active spec at a time unless the user is explicitly working on another.
2. **More than one unit left** → serial subagent-driven development (SDD): the parent MUST dispatch a fresh implementer for the next legal unit and MUST NOT keep implementing the next unit in the same bloated parent session. Soft escapes stay rare (already-started unit; short clarification; research-only) and MUST NOT become a second default.
3. **One phase, or already one combinable unit** → the parent implements in the current session (or one cloud paste). Serial multi-agent ceremony MUST NOT be required.
4. Parallel implementers MUST NOT run. Only one unit may be `Started` or `Reviewing` (R4 (active slot)). `Blocked` and `Awaiting sign-off` MUST NOT count against that set. A unit starts only when Phase selection › **Depends on** is satisfied (unmarked `Awaiting sign-off` may satisfy; needs-sign-off and `Blocked` targets do not).
5. Default checkout is the shared working tree. Cloud, implementation branch, and worktree are separate Ask-before items (see below). Branch consent does not imply worktree, and the reverse does not hold.

### No subagents

**In short:** The unit order, the brief, the statuses, and the review bar stay the same. A new session replaces the implementer subagent, and the current session does the review.

Use this only when the session has no working subagent tool ([SKILL.md](../SKILL.md) › Host capabilities). Do not use it because dispatch feels heavy.

**Fresh implementer.** When **More than one unit left** applies, ask once per run (Fixed-choice asks):

- **Open a new session with this phase brief (Recommended).** Set the unit to `Started`, print the full phase brief as one paste block, and stop. The first line of the block invokes this skill's implement action on the folder in the host's own form. The new session works in the same checkout, so it needs no integration step.
- **Continue in this session.** Re-read the active packet and its **Read first** ranges from disk before each unit. Do not rely on chat memory of an earlier unit. This choice holds for the rest of the run, and Stop and resume still applies between units.

**Worker session.** A session started from a pasted phase brief is the worker for that one unit. It stops at `Reviewing` with **Close-out** filled, and tells the user to return to the first session (or open another) and say continue. It MUST NOT mark `Done`, review its own unit, or start the next one.

**Review pass.** The session that finds the unit at `Reviewing` runs the [Review gate](#review-gate) itself. Prefer a session that did not write the code. First re-read the packet, the cited rules, and the diff from disk. Then write out a result for each of the five points before the verdict. Record `review: same-session` in **Close-out** when the same session wrote the code.

**Autofix.** On `fail`, the reviewing session makes the one bounded fix itself, re-runs the automated **Gates** rows, updates **Close-out**, and re-checks only its findings. The fix budget does not change.

### Phase brief

**In short:** Before each dispatch, the parent builds a chat-only phase brief: control fields in the body, content fields as root-path cites (**Goal** and **Done when**, plus **Approach** and **Test plan** only when those headings exist) with line ranges when known, plus a bounded JIT context block. Cloud adds an env checklist. The worker follows those cites and **Read first** — not every phase packet. **Scoped paths** are the **Lands in** lines inside the **Read first** range. Tracker Phase bodies in Linear reuse the durable pointer fields only ([linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) › Tracker Phase body).

Before dispatching an implementer (local subagent, new-session paste, or cloud paste), the parent MUST assemble a phase brief that covers at least:

| Field | Required | In brief |
| ----- | -------- | -------- |
| Spec slug | yes | control (inline) |
| Phase id(s) | yes | control (inline) |
| Unit name | yes | control (inline) |
| Goals covered (full `G…` forms) | yes | control (inline from **Covers**) |
| Read first | yes | control (links + line ranges when known) |
| Goal | yes | root-path cite (phase **Goal** heading or anchor; line range when known) |
| Done when | yes | root-path cite (line range when known) |
| Approach | only when that heading exists | root-path cite (phase **Approach** heading; line range when known). Omit the row when the packet has no **Approach** |
| Test plan | only when that heading exists | root-path cite (phase **Test plan** heading; line range when known). Omit the row when the packet has no **Test plan**. Include when the heading is present with an n/a reason. MUST NOT treat Test plan paths as Scoped paths |
| JIT context | yes when Read first is non-empty or prior deviations apply | control (inline bullets; chat-only) |
| Tier (Low / Medium / High) | yes | control (inline from Phases row) |
| Close (`automated` or `human`) | yes | control (inline from Phases row) |
| Gates | yes | control (inline) |
| Ask-before | yes (may be `—`) | control (inline) |
| Scoped paths | yes | control (inline). The **Lands in** lines inside the **Read first** range. Not a second file list. Once the technical spec exists, an older packet file list is not the contract |
| Stop after this unit | yes | control (inline) |
| Non-goals for this unit | no | optional cite or omit |

**Control fields** stay in the brief body so the worker can dispatch without opening the whole root first. **Goal** and **Done when** MUST be root-path cites on `<slug>.md` (phase heading or anchors). Cite **Approach** and **Test plan** only when those headings exist (including a Test plan n/a reason). MUST NOT cite **Deliverables**. MUST NOT paste Design prose or restate those packet sections in the brief. Build cites from the active phase packet; also use **Covers**, **Read first**, **Tier**, **Close**, **Gates**, **Not in this phase**, **Ask-before** (packet plus this stage's Ask before), and **Scoped paths** from the **Lands in** lines inside **Read first** (SL4/R1 (brief paths)). Test plan paths are not Scoped paths. For a combinable unit, **Close** in the brief is `human` if any member is `human`. Include an explicit **stop after this unit** instruction so the worker does not start the next phase.

**Line-range cites (R3 (line range cites), R10 (contiguous read first)).** Before dispatch, the parent MUST resolve inclusive start/end lines for the active phase packet and each linked **Read first** section when boundaries are known. Put path, heading, and those lines in the brief. When **Read first** names vertical-tech **Shared** and/or whole slices, prefer a few inclusive contiguous ranges (Shared when linked, plus each target slice — **UI** subsections travel with the owning slice) over scattered per-subsection anchors. When **Read first** is a flat-body document-level tech cite (no `SL` wrappers), resolve one contiguous range from the first content heading through end of file (or through **Cross-cutting** when that `##` exists). When ranges cannot be resolved, keep path + heading only. Dispatched workers MUST read only the cited ranges rather than whole roots or unrelated tech docs; when a range has shifted, fall back to heading lookup. Historical `.logic.md` / `.contracts.md`, legacy `<slug>.ui.md`, or folded Design **Technical notes** keep today’s per-section range guidance until converted.

**JIT context (R4 (chat only jit), R10 (contiguous read first)).** Right before dispatch, the parent MUST compile a bounded JIT block into the chat-only brief: short Read-first reminder bullets with full scoped identifiers (flat `R…`, or `SL…/R…` / `Shared/R…` when vertical tech is present — R8 (scoped rule ids)), plus concise UI state / interaction reminders drawn only from cited slice **UI** subsections when present, and relevant prior-phase **Close-out** deviations only. About five to eight bullets total. MUST NOT restate full Design, full technical prose, or paste UI interaction/state/copy tables from tech. MUST NOT write a durable brief file under the spec folder. Ephemeral JIT and prior deviations stay out of Linear Tracker Phase bodies (R5 (linear pointer only)).

The brief is chat-only (or paste text for a new session or cloud). The parent MUST NOT write a durable brief file under the spec folder. The implementer MUST NOT be required to read every phase packet — only the brief, its path cites (prefer cited line ranges; heading fallback on drift), and the linked **Read first** sections.

#### Env checklist (cloud companion)

When the user opted into a cloud agent for the unit, or the run already is a remote (cloud) agent, the parent MUST also supply this companion with the same phase brief. For a local subagent or a new local session, omit unless useful.

| Field | Required |
| ----- | -------- |
| Verify runnable (yes / no + notes) | yes |
| Secret names (never values) | yes (may be "none") |
| Spec skill reachable on that machine (yes / no + path) | yes |
| Repo rules and hooks only (cloud cannot assume user-level skill, rule, or hook folders) | yes |
| Status write-back (worker patches root `## Phases` Status on its checkout) | yes |
| Stop after this unit | yes |
| Integrate before next | yes |

When the skill is not reachable there, the brief MUST stand alone: say that the worker follows the brief and the root packet, patches Status to `Reviewing`, and fills **Close-out**. Installing the skill on that machine or in the repo is the person's choice.

**Integrate before next** is required whenever the worker runs on its own checkout or branch (cloud agent, or a local worktree/branch): the worker's branch (code + plan edits) MUST land in the shared checkout before a dependent unit may start. The runner MUST NOT grant branch or merge permission on its own (`SKILL.md` › Bounds forbids that); instead stop and ask the person to integrate the branch, then continue. A unit with no separate checkout (parent implements in the current session) has no integration step and may auto-continue per Stop and resume.

Secret names only: never put a token, password, key, or `.env` value in the brief, the Tracker Phase body, or Close-out.

Do not invent a project-level cloud opt-in in `spec_docs/README.md`. Chat consent (or already-in-cloud) is enough.

Keep this table and the Phase brief field list the source of truth for Tracker Phase body sections in [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) (R15 (cloud ready body)). When either side changes, update the other.

### Tracker Phase fallback create

Prefer create/refresh when Phases are written ([plan.md](plan.md) › Tracker Phases). If the active unit still has Tracker phase `n/a` on the Phases row at or just before first implement on that unit, run [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) › Create when write-back is allowed (R4 (freeze before plan) fallback).

- **Allowed.** Root `## Phases` exists, frontmatter `work_item` is a real id, conventions + Linear MCP ok → create missing Tracker Phase(s) for this unit only; write returned id(s) onto the Phases cell; body from Phase brief / Env checklist fields. Then run [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) › Blockers for every unit that already has a real id, not only the unit just created.
- **`work_item: n/a` (or missing).** Skip; no Linear discovery on this routine hook (R22 (reference gate)).
- **No Phases table.** Impossible here (preconditions require `## Phases`); elsewhere Tracker Phases stay a no-op (R5 (thin noop)).
- **MCP / conventions missing.** Warn once; skip write-back; continue implement (R1 (conventions gate), R21 (mcp session)).

Do not auto-assign a coding agent. MUST NOT require or create `<slug>.plan.md` for new work.

## Session checklist

- Scoped to one phase, one sub-task, or one combinable group.
- Before writing code: name the existing file to extend. A new file, module, or abstraction needs a one-line reason (reused by two or more callers, the existing file would become unwieldy, or a real lifecycle boundary). No new packages without asking.
- Smallest correct change. Do not start later phases.
- Do not add a second implementation of something that already exists nearby.
- Run the **Gates** rows owned `automated` or `agent`: the default commands in **Verify tiers** for this phase's tier (via Convention lookup; when **Lands in** paths span packages, each package’s verify row applies to work under that package — no global winner), plus any stronger command named in **Done when**, plus in-session observation for `agent` rows. If **Verify tiers** is still the placeholder after lookup, ask. If the tier row is the explicit value `none` (no command by design), that is not a placeholder: for executable behaviour under a **Lands in** line, `none` does not open owner `agent` — those gates stay `automated` with named committed tests (or the plan is defective). For non-executable review-observable evidence, `none` may still use `agent` with Close-out evidence, or set **Close** `human` when a person must judge. A `none` row with **Close** `automated` and no named evidence is a defect; stop and ask. Ask before running any command that is not already listed in **Verify tiers** or **Other commands** resolved by Convention lookup, or that pipes to a shell, fetches over the network, or touches paths outside the repo — name the command first and get a go-ahead. For automated and agent **Gates** evidence under **Close-out**, prefer a path or artifact ref plus a one-line result (pass or fail). Keep a redacted excerpt when the command fails, when filling **Blocked**, or when no artifact path exists. For each passed `agent` row, Close-out MUST name the check and point at evidence (path or artifact ref plus a short note); MUST NOT inline screenshot binaries or large blobs in the root. Leave **Gates** rows owned `human` unchecked. When an automated or agent Gates row for a scenario passes, set that scenario's title checkbox to checked. Leave human scenario title ticks unchecked until the person accepts that check (batched or named). Do not treat a human scenario as passed because the review pass was satisfied. Record any deviation from advisory text under **Close-out** too.
- **Verify failure budget.** On a failing verify command, fix and re-run up to 2 more times (3 attempts total) in the same session. If it still fails, stop work on that unit: set status `Blocked`, and fill the Close-out **Blocked** line with the reason, the date, and the last failing command, plus a short output summary (the error, not the full log) and which files were touched so far. Record that result as pass or fail plus a redacted excerpt. The parent returns to Phase selection so an independent ready unit may run; if none is ready, stop and name the parked unit. Do not mark `Reviewing` over a failing required command, and do not leave `Started` with no record of the failure.
- **No secret values.** Close-out records path-first evidence (or pass/fail plus a redacted excerpt when required above). Never paste tokens, passwords, keys, or secret-file contents.
- An out-of-scope finding goes under **Follow-ups** (added, phase, task, destination). Do not fix it in this phase.
- After verify, the worker MUST update Done-when checkboxes and **Close-out** on the root packet, and set Status to `Reviewing` on the root `## Phases` Status cell only (SL3/R3 (implement write home)). MUST NOT write `phase_status` frontmatter or a separate plan file. The worker MUST NOT mark `Done`. Report-only to the parent (no status/Close-out writeback) does not count as finished (R6 (worker writeback), D9 (done timing)).
- **Regression Close-out (bugfix).** When the phase has a scenario marked **Regression: yes** (typical for `Kind: bugfix`), Reviewing / Done **Close-out** MUST record red-before-green for that scenario: the check failed without the fix and passed with it (command, manual repro, or equivalent). Green-only evidence for that scenario is a defect — do not mark `Reviewing` until it is recorded. This applies to the regression scenario only; it does not force TDD for every phase.
- Tell the user how to verify, and name any **Gates** row still owned `human`. When the phase also has evidenced `agent` rows and **Close** is `human`, say those agent evidence refs will appear in the batched sign-off set.

## Phase status

**Write home:** Patch the root `## Phases` Status column only (Shared/R4 (phase status values), SL3/R1 (single phases table)). MUST NOT write frontmatter `phase_status`. Sub-task Status cells (when present) stay on the root packet.

Use these values:

| Status | When |
| ------ | ---- |
| **Not started** | No currently valid run: either no work yet, or cascade reopen invalidated an earlier run and its checkboxes/evidence are marked stale |
| **Started** | In progress, including a session that ends mid-phase or a fix re-dispatch |
| **Reviewing** | Worker finished automated verify and Close-out; agent review pending only (not the human sign-off halt) |
| **Awaiting sign-off** | Agent review passed; **Close** is `human`; person has not yet accepted (see D2 (status name)). Does not occupy the active slot |
| **Done** | Parent marks after the review passes when **Close** is `automated`, or after the person accepts from `Awaiting sign-off` when **Close** is `human`; every automated Done-when item verified and **Close-out** filled |
| **Deferred** | Remaining Done-when items for this phase deliberately dropped, and the drop is noted in **Close-out** or **Follow-ups** |
| **Blocked** | Parked after exhausted fix budget, pre-code Lands in miss, or person Ask-before. Does not occupy the active slot; resume only when the person explicitly names it. Reason, date, and last failing command (or `n/a — pre-code Lands in` plus check id when the park is a pre-code miss) go on the Close-out **Blocked** line |

Only one phase (or combinable group) may be `Started` or `Reviewing` at a time. `Blocked` and `Awaiting sign-off` MUST NOT count against that set (R4 (active slot)). Under serial SDD, after the parent marks a unit `Done`, parks it as `Blocked`, or moves it to `Awaiting sign-off`, the runner may start the next ready unit (Phase selection) whose **Close** is `automated` without asking (see Stop and resume). After review pass, **Close** `human` MUST move to `Awaiting sign-off` — MUST NOT leave `Reviewing` as the sole active halt (R3 (awaiting after review)). Otherwise leave later units `Not started` until continue or batch sign-off.

Ask before: a new dependency, a fork that changes the approach, a security or data-migration choice, cloud agent, implementation branch, worktree, commit / push / PR, archiving, or setting a phase to `Deferred`. Cloud, branch, and worktree are distinct asks — one does not imply another. Chat consent is enough; there is no project-level SCM opt-in. When the run already is a remote (cloud) agent, cloud consent is implied; extra branch / worktree / commit still need an ask unless that runner's normal branch story applies.

**Skip recorded pre-flight.** When an Ask-before item already has an Answer in the root's top-level Pre-flight section, MUST NOT re-ask it (R2 (no re-ask)). Stop only for an unpredicted person input. When recording any Ask-before or Pre-flight answer that names a secret, record the secret **name** only — never the value — in the root, Close-out, or Linear (R11 (secret names only)).

**MUST NOT:** Create a branch, worktree, or commit unless the user explicitly asked in this conversation. Default serial SDD uses the shared checkout.

### Tracker Phase status mirror

When a phase (or combinable unit) status changes on the root Phases Status cell, run [linear-sync/status.md](linear-sync/status.md) › Phase status → Tracker Phase when write-back is allowed (G3 (status mirror), R11 (status mirror), R12 (selective tracker writes)).

- Update **only** that unit’s Tracker Phase by its stored id (root Phases **Tracker phase** column). Combined phases that share one id → one update, using the least-advanced member rule in [linear-sync/status.md](linear-sync/status.md) › Phase status → Tracker Phase.
- On a real status delta, append a Tracker Spec progress-log comment; no-op → none (R13 (progress log)).
- MUST NOT prompt to confirm Linear on every phase Done. MUST NOT run full `/spec linear sync` for a routine status change.
- Tracker phase `n/a` or frontmatter `work_item: n/a` (or missing) → skip that write (R22 (reference gate)). MCP / map missing → warn once; skip; continue implement (R1 (conventions gate), R21 (mcp session)).
- Linear MUST NOT drive phase status or Progress (G7 (repo canonical)).

## Review gate

**In short:** After the worker marks `Reviewing`, the parent runs exactly one review pass (a subagent when the host has one) and scores five fixed points before pass or fail. **Close** `automated` may then become `Done`. **Close** `human` moves to `Awaiting sign-off` and frees the active slot. Fail gets one autofix, then the same reviewer re-checks only its findings. Still failing → `Blocked`. Dual reviewers are forbidden.

After the worker marks `Reviewing`, the parent MUST run exactly one review pass before marking `Done`, moving to `Awaiting sign-off`, or escalating (R7 (required review), D9 (done timing)). Use one review subagent when the host has subagents. Otherwise run it in-session under [No subagents](#no-subagents) with the same five points. The review checks spec compliance and code quality for that unit only. It does not pass a **Gates** row owned `human`. It treats evidenced `agent` rows like automated rows for pass or fail, and MUST NOT pass an `agent` row whose Close-out lacks the check name and evidence ref.

Pass the reviewer a Review packet with at least:

| Field | Required |
| ----- | -------- |
| Spec slug + phase id(s) | yes |
| Goals and rules in scope (full IDs) | yes |
| Goal and Done when | yes |
| Approach | only when the packet has that heading |
| Diff or changed paths | yes |
| Close (`automated` or `human`, from the Phases row) | yes |
| Close-out (commands, results, deviations) | yes |

Before `pass` or `fail`, that single reviewer MUST score the unit against all five points below. A phase MUST NOT move to `Done` or `Awaiting sign-off` until that review passes (or fails into the existing autofix / Blocked path). The five points are the scoring bar, not a second reviewer. Do not add a second scored table or new Review packet columns for them. On `fail`, findings MUST name which of the five points failed.

- **Diff vs Lands in.** Changed paths match Lands in lines inside Read first, or Close-out records an explicit departure.
- **Rule-by-rule.** Each in-scope rule (full ID) is satisfied or an explicit deviation is recorded.
- **Out of scope.** Diff does not deliver Design Out of scope items. The reviewer reads `<slug>.design.md` › Out of scope directly; do not add an Out of scope field to the Review packet.
- **Test assertion quality.** Required automated tests assert behaviour, not empty or tautological checks. Tests that assert only `true`, have empty bodies, or cannot fail for the behaviour under test MUST NOT satisfy this point (see analysis-checklist › Missing — implementation).
- **Close-out integrity.** Close-out names verify results, agent evidence refs where needed, and deviations; scenario title ticks match passed Gates rows.

The reviewer returns a verdict of `pass` or `fail`. For each automated or agent **Gates** row, cite the **Close-out** result, re-run the cheapest automated row and record that result, or say why it could not be run. For an `agent` row, confirm Close-out names the check and an evidence ref. A packet with no Close-out is not a pass. When Close-out shows an automated or agent scenario Gates row passed, confirm that scenario's title checkbox is checked (or note the miss as a finding).

**On pass.** If **Close** is `automated`, the parent marks `Done` — MUST NOT enter `Awaiting sign-off`. If **Close** is `human`, reset that phase's Close-out `Ran while awaiting` to `—` (add the line on an older packet), move to `Awaiting sign-off` (R3 (awaiting after review), D2 (status name)), and free the active slot so another ready unit may start; MUST NOT leave `Reviewing` as the sole active halt after that pass. Resetting the line starts a new durable awaiting interval; later starts append to it as Phase selection requires. Do not infer **Close** from Done when. A missing **Close** stops the run (see Phase selection).

**On fail.** Re-dispatch the implementer once for a bounded fix (D8 (review fail), D10 (fix budget)). The worker re-runs the automated **Gates** rows after the fix and updates **Close-out**. The same reviewer then re-checks only its findings (a continuation of that review, not a second reviewer). If findings remain after that attempt, mark `Blocked`, fill the Close-out **Blocked** line (reason, date, last failing command) and Follow-ups, then return to Phase selection. Run an independent ready unit when one exists; otherwise stop and name the parked blocked unit.

A dual-reviewer loop (two review agents) MUST NOT be required.

## Stop and resume

**In short:** Auto-continue units whose **Close** is `automated`. After review pass, **Close** `human` → `Awaiting sign-off` (slot frees). `Blocked` parks that unit and independent work may continue. Halt for an unpredicted Ask-before, an explicitly resumed blocked unit that still cannot proceed, or batched sign-off when the ready queue is empty. Resume finishes an open `Started` / `Reviewing` unit first.

The runner MUST continue automatically across units whose **Close** is `automated` without asking "should I continue?" (R8 (stop resume)). It MUST NOT halt solely because the worker set `Reviewing` for the agent review gate when **Close** is `automated`. After that review passes, mark `Done` and start the next ready unit — unless that unit had its own checkout (cloud or branch/worktree), in which case integration gates the start (next bullet). After review pass on **Close** `human`, move to `Awaiting sign-off` (not stay `Reviewing`) and, when Phase selection allows, start the next ready unit (R3 (awaiting after review), R4 (active slot)).

It MUST stop when:

- The host has no subagents and the person chose a new session for the next unit: print the brief and stop (see [No subagents](#no-subagents))
- No ready phase remains and one or more phases are `Awaiting sign-off` — batched sign-off (below)
- The explicitly resumed unit is still `Blocked` after its retry, or only blocked units remain (independents continue first; see Phase selection)
- An Ask-before item only a person can answer **and** that item has no recorded Pre-flight Answer on the root (R2 (no re-ask)). Skip re-asking recorded pre-flight items; secret answers record the name only (R11 (secret names only))
- The just-finished unit ran on its own checkout or branch (cloud agent, worktree, or branch) and a dependent unit is next: stop and ask the person to integrate that branch (code + root packet edits) into the shared checkout before dispatching the dependent unit (see Env checklist › Integrate before next). A unit with no dependents, or a unit that was implemented directly in the shared checkout, is not gated by this.

### Batched sign-off

When Phase selection finds no ready unit and any phase is still `Awaiting sign-off`, the runner MUST list every pending human gate across those awaiting phases in **one** prompt (R8 (batched sign-off)). Include evidenced `agent` rows for those same phases so the person can reject that evidence with the human gates. One reply MAY accept all of them, or name the ones it accepts or rejects. Accepted phases: record acceptance under **Close-out** (naming the human **Gates** rows in the set), set the matching human scenario title checkboxes to checked, and mark `Done`. Reject of a human gate or of agent evidence for a phase follows cascade reopen below. A bare `implement` or `continue`, with no accept/reject wording, is not acceptance — show the batch set and stop. Do not ask the person to name each row, each scenario, or to repeat a set phrase unless they accept only some phases by name. A pure `agent`+`automated` phase has no batch reject path (Close was `automated` and it already became `Done`).

### Cascade reopen

On reject of a phase in `Awaiting sign-off` (including reject of agent evidence for that phase):

1. Read that phase's durable Close-out `Ran while awaiting` list before changing statuses. `—` means no downstream unit ran in this awaiting interval. A missing line on an older packet is a defect: stop rather than guessing from current statuses.
2. Set the rejected phase to `Started` (not `Reviewing` or `Blocked`). Uncheck each scenario title whose human Gate or agent evidence the person rejected. Keep unrelated passed scenario ticks and prior Close-out evidence, but append a dated deviation saying the rejected evidence is stale and must be rerun. `Blocked` is allowed only after a new retry exhausts the normal failure budget.
3. For every dispatch unit recorded in `Ran while awaiting`, set every non-`Deferred` member to `Not started`, including members currently `Done`, `Awaiting sign-off`, `Reviewing`, or `Blocked`. This parks the invalidated units without violating the one-`Started` active slot while the rejected phase is retried. Leave an explicitly `Deferred` member deferred. Uncheck all scenario-title and Done-when checkboxes in each reopened member; preserve prior Close-out text but append a dated deviation naming the rejected upstream phase and saying prior evidence is stale.
4. Run the selective Tracker Phase status mirror for every changed unit; each status transition also reconciles status-aware Linear blockers. Name all reopened phases to the person.
5. Resume with the rejected phase first. After it passes review/sign-off again, re-run each reopened downstream unit's verify, Gates, and review before it may return to `Done` or `Awaiting sign-off`.

Do not infer affected phases from phase numbers, current Linear relations, or current statuses. The `Ran while awaiting` list is the source of truth for the interval, including independent units that would not appear in a dependency walk.

Resume uses the same `/spec implement` / continue entry: finish the open `Started` / `Reviewing` unit first, then pick the next ready `Not started` unit or run batched sign-off. A `Blocked` unit remains parked unless the person explicitly names it or asks to resume the blocked unit; when explicitly resumed, set it to `Started` before work. The controller MUST NOT invent rulings that replace Ask-before for security or irreversible ops. The controller MUST NOT mark a human **Gates** row passed, or check a human scenario title tick, unless the person has accepted that phase's pending human gates (batch or named), or has named that row.

## Archive

When every phase is `Done` or `Deferred`, run the Archive sequence below. Do not move the folder until Fixed-choice confirm (step 4) returns an explicit yes. Do not re-archive. Do not read other archive folders except when step 9 must update a parent epic already under `archive/`.

1. **Status gate.** If any phase is `Not started`, `Started`, `Reviewing`, `Awaiting sign-off`, or `Blocked`, stop and refuse archive. Name every open phase and tell the person to finish it or explicitly set it to `Deferred`; do not move the folder. Deliberately dropping a `Not started` phase is not an archive shortcut: setting it to `Deferred` requires the existing person confirmation and a recorded reason in **Close-out** or **Follow-ups**.
2. Confirm every `Deferred` phase has its reason recorded on `<slug>.md`, and note anything left under **Follow-ups**.
3. **Converge** (read-only vs Lands in; see SL2/R1 (converge step) / D1 (soft converge)). MUST NOT modify application code. MAY edit only the progressive root (`## As built` and **Follow-ups**).
   1. Read Design goals, Tech rules (Shared and slices when present), phase Close-out **Deviations**, and root **Follow-ups**.
   2. Compare those binding claims to the shipped tree on the **Lands in** paths (read-only).
   3. Classify each hit under the gap bar, or confirm clean:
      - **Rule vs tree** — a Tech rule’s Lands in path or named symbol is missing, or shipped behaviour contradicts the rule, and Close-out / Follow-ups do not already explain it.
      - **Close-out deviation** — a phase Close-out **Deviations** entry has no matching Follow-ups row and no as-built gap bullet yet.
      - **Goal vs tree** — a Design goal still claimed by Done/Deferred Covers has no observable evidence on its linked Lands in paths and no Follow-ups / Close-out explanation.
   4. Write `## As built` on `<slug>.md` (exact heading; never on Design; never revive `.spec.md`). Place it after phase packets (or after a root-level Follow-ups section if that already exists) and before `## Design deviations` when that section exists.
      - **Clean pass:** compact bullets for where behaviour landed and any Deferred notes.
      - **Gaps found:** list each gap as a bullet; each gap MUST also appear under Close-out or root **Follow-ups** (added, phase, task, destination). When gaps exist, as-built MAY omit clean landing bullets and list only gap bullets. Default new converge gaps to root **Follow-ups**; use phase Close-out Follow-ups only when the gap is that phase’s existing Deviations entry.
4. **Fixed-choice confirm** (after Converge). Offer archive via Fixed-choice asks and wait. When gaps exist, the confirm MUST list each gap by short title (same set as as-built / Follow-ups); a confirm that omits a recorded gap is defective. On explicit yes, continue steps 5–10. On no, stop without moving; do not revert `## As built` or Follow-ups already written — the folder stays active.
5. **Validate the destination (R4 (per tree slugs)).** Destination MUST be under the same home tree: `…/spec_docs/archive/<slug>/` beside the active folder (same `SPEC_DOCS` dirname). That path must not already exist — slug uniqueness is home tree + that tree’s `archive/` only ([create-spec.md](create-spec.md) › Slug). If it does, stop and refuse; do not nest or overwrite. Do not move into another tree’s `archive/`.
6. **Archive gate (Linear).** Before marking the Tracker Spec Done, run [linear-sync/status.md](linear-sync/status.md) › Archive gate (R18 (archive gate)). Tracker Spec Done only when every referenced Tracker Phase is Done or Deferred; otherwise ask. Do not silently complete the Tracker Spec.
7. Move the whole folder from its home-tree path `…/spec_docs/<slug>/` to that same tree’s `…/spec_docs/archive/<slug>/` (do not rename siblings as a side effect — R4 (no auto migrate)).
8. Set `progress: archived` on root frontmatter at the archived path (Shared/R2 (progress monotonic)). MUST NOT emit or refresh `## Flow`. Do not rewrite Design for Progress (R5 (design readonly gate), SL4/R1 (lock after design)). Set Progress last, only once the move succeeded, so an interruption before this point leaves the folder active (router re-offers archive) instead of falsely reporting `archived`.
9. **Epic parent Status (R3 (done on archive), R6 (same tree epic)).** When frontmatter `epic` is a real slug (not `n/a` or missing), set or replace `**Status:** done` on the suggested-spec section whose **Slug** equals this child slug. Resolve the epic only inside the child’s home tree (`SPEC_DOCS` = that folder’s `spec_docs` dirname): prefer that tree’s active `…/spec_docs/<epic>/<epic>.epic.md`, else that same tree’s `…/spec_docs/archive/<epic>/<epic>.epic.md`. Do not search every tree. When the epic file or matching section is missing in that tree, warn in chat and continue; do not fail the archive move. Do not edit other S sections or Tasks. Do not invent Status values other than `done` here.
10. When the Linear gate allowed (or the user confirmed past it), update only the Tracker Spec via selective Progress → Tracker Spec — not a full explicit sync.
