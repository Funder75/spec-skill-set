# Implement one phase, or archive

Execute one phase (or one sub-task, or one combinable group) of `<slug>.plan.md` (R3 (new names only)). Prefer one active spec at a time unless the user is explicitly working on another. Resolve only D1 (role map) names from [SKILL.md](../SKILL.md) › Spec docs; do not dual-read bare basenames or rename them (R4 (no auto migrate)).

## Preconditions

**Epic folder.** When `<slug>.epic.md` is present under the resolved folder path, stop here, before step 1 and before Phase selection (R4 (refuse gates)). Reply with [SKILL.md](../SKILL.md) › Stage detection › Refusal, naming each suggested spec (with Status from the epic) and the task names, or none. Do not start phase work, set a phase status, or change the folder. A child slug is its own folder and is not stopped here. This stop covers implement and continue only. Archive of a child may update the parent epic's S Status.

1. Open the folder by its full repo-relative path `…/spec_docs/<slug>/` (R3 (path identity)). When only one tree exists, root `spec_docs/<slug>/` is that path. When the author gives only a bare slug and more than one tree has that folder, ask which full path before opening. If it is under that tree’s `archive/`, stop unless they asked for a doc correction. Archive › Epic parent Status resolves the parent only under this child’s home tree (R6 (same tree epic)).
2. Resolve Progress per [SKILL.md](../SKILL.md) › Stage detection (gate → historical Design Progress → inferred design). Progress is `plan` or `implementing`, and `<slug>.plan.md` exists with no `{{…}}` and no `[SUGGESTION:`. If not, stop and name the missing gate.
3. Default read set: gate body **Phases** + frontmatter `phase_status` when present (single status home — G4 (single status home)); else the plan **progress overview** (historical dual-read — R8 (dual-read history)); the **active phase** packet; the tech-doc sections that phase lists under **Read first** (not whole tech docs — whole contiguous slices when vertical tech is present; UI subsections travel with the slice); and the Open-questions **Blocks** scan (Phase selection step 4). Do **not** require the whole Design every phase. Open `<slug>.spec.md` beyond that Blocks scan only when Read first, Covers, scenario Trace, or Blocks cite it. **Sibling contract (new work):** `<slug>.tech.md` file presence and Flow **Tech docs** checked vs **n/a** — MUST NOT prefer or emit Present? on new gates. Dual-read historical `## Present?` on the gate only when that table already exists. Dual-read historical Depth from the gate (or Design) only when Present? is absent (R6 (depth dual-read)).
4. When this unit needs verify, stack, or other project facts, resolve **Project conventions** via [create-spec.md](create-spec.md) › Convention lookup (R5 (conventions by touch), D4 (conventions by touch)): home tree README first → each covering package-tree README for gate `## Code scope` paths (apply each package’s facts to that package’s paths; no global winner) → root for empty `{{…}}` only.

On the first phase that leaves **Not started**, set `Progress: implementing` on the Progress home: `<slug>.gate.md` when present (frontmatter `progress` preferred; body `**Progress:**` dual-read); else Design when it still has Progress (historical Progress-on-Design compatibility). When the home is the gate, refresh `## Flow` in the **same write** so checkmarks mirror `implementing` (R2 (refresh on progress)): Design and Plan checked; Implementing open _(current)_; Archive open. **Tech docs:** checked when `<slug>.tech.md` exists; keep Tech **n/a** when skip-tech was recorded (no `.tech.md` and Flow already **n/a** / lean packet — R5 (na skipped tech)); when `.tech.md` is absent but Tech is already checked for a historical Present?/folded/logic+contracts settlement, preserve that checked Tech row — do not force **n/a**. Do not invent Flow on historical Design-only Progress. Do not rewrite Design for Progress, Depth, Present?, or Doc index when the gate exists (R5 (design readonly gate)); dual-read historical Present? only when already on the gate. When that Progress change lands, run [linear-sync/status.md](linear-sync/status.md) › Progress → Tracker Spec when write-back is allowed — Tracker Spec only; not a full sync (R11 (status mirror), R12 (selective tracker writes)).

## Phase selection

**Status home:** Read and write per-phase Status from gate frontmatter `phase_status` when body `## Phases` exists (`see` R6 (status gate only), D2 (status gate only)). Otherwise dual-read the plan progress overview Status column until that folder is migrated (`see` R8 (dual-read history)). **Depends on** / **Close** / **Combinable with** / **Tier** / name / Tracker phase come from the gate body Phases table when present; else the plan overview (and packet `Tracker phase:` line for historical ids).

1. If a phase is `Started` or `Reviewing` → continue that phase. If it is `Started` from a prior session (not one just set in this turn), first inspect the scoped working-tree changes for that phase's deliverables, read-only (for example `git status` / `git diff` on the paths the phase names), and record what you find (matches plan, partial, or unexpected) before continuing — do not assume the tree matches the plan's Close-out, which may be empty. `Blocked` and `Awaiting sign-off` are parked states, not automatic continue-targets, and do not occupy the active slot (R4 (active slot)).
2. Else the first ready phase whose status is `Not started` and whose **Depends on** is satisfied (below). A blocked unit resumes only when the person explicitly names that phase or asks to resume the blocked unit; set it to `Started` before continuing it.
3. **Depends on.** Prefer the gate Phases **Depends on** cell when present; else the plan overview. `—` means no dependency. Parse each token as a bare phase id or `<id> (needs sign-off)` (D4 (marker syntax)); any other shape is a defect — stop and name it. A token is satisfied when its target is `Done` or `Deferred`, or when the target is `Awaiting sign-off` and the token is unmarked (R5 (depends default)). A token is **not** satisfied when the target is `Blocked`, still open (`Not started` / `Started` / `Reviewing`), or `Awaiting sign-off` with the needs-sign-off mark — the dependent MUST NOT start until that clears (R5 (depends default), R7 (blocked dependents)). Name the blocking entry when stopping.
4. Before starting the unit, scan `<slug>.spec.md` **Open questions** for a **Blocks** line naming this phase (by number) or naming a gate this unit would cross. If one exists and is unresolved, stop and name the question instead of starting.
5. If **Combinable with** names the next siblings and the user wants one session, implement them together when the combined work still has one verifiable outcome.
6. A `Blocked` phase is parked outside the active slot and stalls only phases that list it in **Depends on**. Independents whose Depends on is satisfied MAY start (subject to the one-active-unit rule) (R7 (blocked dependents)). Unmarked `Awaiting sign-off` does not block unmarked dependents. If no ready phase remains and any phase is still `Awaiting sign-off`, go to Stop and resume › Batched sign-off — do not invent work. If only blocked work remains, name it and stop; do not resume it without an explicit request.

When starting an allowed phase, first inspect every phase currently `Awaiting sign-off`. In each such phase's **Close-out**, append the starting dispatch unit's phase id(s) to `Ran while awaiting`, comma-separated and without duplicates; if an older plan lacks that line, add it. This plan-body record is required even when the new unit is independent and even when Linear write-back is unavailable. Then set the selected unit to `Started` on the status home (gate `phase_status` when Phases exist; else plan overview — R6 (status gate only)).

Before writing code, tell the user the phase, its tier, the reason, its **Close**, and the exact verify / Done-when command(s) that will run, so they can switch model or effort, see whether a person must continue, and see what will execute before it runs. A combinable group uses the highest tier among its members. Its **Close** is `human` if any member is `human`; otherwise `automated`. A sub-task uses its phase's tier and **Close**. When the lean packet applies (Flow Tech **n/a**, no `.tech.md`) or historical `Depth: lite` with Present? absent, and the phase has no explicit tier reason that raises it, prefer **Low**.

Read **Close** from the gate Phases table when present; else the progress overview. It must match the phase packet line. If **Close** is missing, or the two disagree, stop and ask. Do not treat a missing **Close** as `automated`.

Match the session to the tier:

- **Low.** Make the change and run verify.
- **Medium.** Read the linked tech section, and check the failure-mode scenarios before closing.
- **High.** Before writing code, state the approach and how it handles the deciding factor. Read the callers of any contract that changes. Ask before any fork. Record in **Close-out** how each failure mode was checked.

Match the session to **Close**. Run the **Gates** rows owned `automated` or `agent`. Leave rows owned `human` unchecked. Do not treat a human check as passed because the review subagent was satisfied. For each `agent` row: observe in-session, record Close-out evidence (short note plus path or artifact ref), then mark passed. If required observation tools are unavailable, MUST NOT pass the row — stop and ask, or retag it `human` and record that under Close-out.

If the rating turns out wrong, update the label on the gate Phases row (when present) and the phase block, and record the change under **Close-out** deviations. If the work needs a person and **Close** says `automated`, set **Close** to `human` on the gate Phases row (or historical overview) and on the phase, and record it under **Close-out**. Do not change `human` to `automated` unless the user asks.

## Serial SDD

**In short:** Multi-unit plans dispatch one fresh implementer at a time. One-phase (or one combinable unit) stays in the parent. Parallel implementers are forbidden.

1. Count remaining dispatch units (each open phase, or one combinable group as one unit). Prefer one active spec at a time unless the user is explicitly working on another.
2. **More than one unit left** → serial subagent-driven development (SDD): the parent MUST dispatch a fresh implementer for the next legal unit and MUST NOT keep implementing the next unit in the same bloated parent session. Soft escapes stay rare (already-started unit; short clarification; research-only) and MUST NOT become a second default.
3. **One phase, or already one combinable unit** → the parent implements in the current session (or one cloud paste). Serial multi-agent ceremony MUST NOT be required.
4. Parallel implementers MUST NOT run. Only one unit may be `Started` or `Reviewing` (R4 (active slot)). `Blocked` and `Awaiting sign-off` MUST NOT count against that set. A unit starts only when Phase selection › **Depends on** is satisfied (unmarked `Awaiting sign-off` may satisfy; needs-sign-off and `Blocked` targets do not).
5. Default checkout is the shared working tree. Cloud, implementation branch, and worktree are separate Ask-before items (see below). Branch consent does not imply worktree, and the reverse does not hold.

### Phase brief

**In short:** Before each dispatch, the parent builds a chat-only phase brief: control fields in the body, content fields as plan-path cites (including Approach) with line ranges when known, plus a bounded JIT context block. Cloud adds an env checklist. The worker follows those cites and **Read first** — not the full plan. Tracker Phase bodies in Linear reuse the durable pointer fields only ([linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) › Tracker Phase body).

Before dispatching an implementer (local subagent or cloud paste), the parent MUST assemble a phase brief that covers at least:

| Field | Required | In brief |
| ----- | -------- | -------- |
| Spec slug | yes | control (inline) |
| Phase id(s) | yes | control (inline) |
| Unit name | yes | control (inline) |
| Goals covered (full `G…` forms) | yes | control (inline from **Covers**) |
| Read first | yes | control (links + line ranges when known) |
| Goal | yes | plan-path cite (phase **Goal** heading or anchor; line range when known) |
| Deliverables | yes | plan-path cite (line range when known) |
| Done when | yes | plan-path cite (line range when known) |
| Approach | yes | plan-path cite (phase **Approach** heading; line range when known) |
| JIT context | yes when Read first is non-empty or prior deviations apply | control (inline bullets; chat-only) |
| Tier (Low / Medium / High) | yes | control (inline) |
| Close (`automated` or `human`) | yes | control (inline) |
| Gates | yes | control (inline) |
| Ask-before | yes (may be `—`) | control (inline) |
| Scoped paths | yes | control (inline) |
| Stop after this unit | yes | control (inline) |
| Non-goals for this unit | no | optional cite or omit |

**Control fields** stay in the brief body so the worker can dispatch without opening the plan first. **Goal**, **Deliverables**, **Done when**, and **Approach** MUST be plan-path cites (phase heading or anchors) — MUST NOT paste Design prose or restate those plan sections in the brief. Build cites from the active phase packet; also use **Covers**, **Read first**, **Tier**, **Close**, **Gates**, **Not in this phase**, **Ask-before** (plan plus this stage's Ask before), and scoped paths from deliverables / **Read first**. For a combinable unit, **Close** in the brief is `human` if any member is `human`. Include an explicit **stop after this unit** instruction so the worker does not start the next phase.

**Line-range cites (R3 (line range cites), R10 (contiguous read first)).** Before dispatch, the parent MUST resolve inclusive start/end lines for the active phase packet and each linked **Read first** section when boundaries are known. Put path, heading, and those lines in the brief. When **Read first** names vertical-tech **Shared** and/or whole slices, prefer a few inclusive contiguous ranges (Shared when linked, plus each target slice — **UI** subsections travel with the owning slice) over scattered per-subsection anchors. When **Read first** is a flat-body document-level tech cite (no `SL` wrappers), resolve one contiguous range from the first content heading through end of file (or through **Cross-cutting** when that `##` exists). When ranges cannot be resolved, keep path + heading only. Dispatched workers MUST read only the cited ranges rather than whole plans or unrelated tech docs; when a range has shifted, fall back to heading lookup. Historical `.logic.md` / `.contracts.md`, legacy `<slug>.ui.md`, or folded Design **Technical notes** keep today’s per-section range guidance until converted.

**JIT context (R4 (chat only jit), R10 (contiguous read first)).** Right before dispatch, the parent MUST compile a bounded JIT block into the chat-only brief: short Read-first reminder bullets with full scoped identifiers (flat `R…`, or `SL…/R…` / `Shared/R…` when vertical tech is present — R8 (scoped rule ids)), plus concise UI state / interaction reminders drawn only from cited slice **UI** subsections when present, and relevant prior-phase **Close-out** deviations only. About five to eight bullets total. MUST NOT restate full Design, full technical prose, or paste UI interaction/state/copy tables from tech. MUST NOT write a durable brief file under the spec folder. Ephemeral JIT and prior deviations stay out of Linear Tracker Phase bodies (R5 (linear pointer only)).

The brief is chat-only (or paste text for cloud). The parent MUST NOT write a durable brief file under the spec folder. The implementer MUST NOT be required to read the full plan or unrelated phases — only the brief, its path cites (prefer cited line ranges; heading fallback on drift), and the linked **Read first** sections.

#### Env checklist (cloud companion)

When the user opted into a cloud agent for the unit, or the run already is a Cursor Cloud Agent, the parent MUST also supply this companion with the same phase brief. For a local subagent, omit unless useful.

| Field | Required |
| ----- | -------- |
| Verify runnable (yes / no + notes) | yes |
| Secret names (never values) | yes (may be "none") |
| Repo hooks only (cloud cannot assume `~/.cursor`) | yes |
| Status write-back (worker patches gate `phase_status` when Phases exist; else plan overview on its checkout) | yes |
| Stop after this unit | yes |
| Integrate before next | yes |

**Integrate before next** is required whenever the worker runs on its own checkout or branch (cloud agent, or a local worktree/branch): the worker's branch (code + plan edits) MUST land in the shared checkout before a dependent unit may start. The runner MUST NOT grant branch or merge permission on its own (`SKILL.md` › Bounds forbids that); instead stop and ask the person to integrate the branch, then continue. A unit with no separate checkout (parent implements in the current session) has no integration step and may auto-continue per Stop and resume.

Secret names only: never put a token, password, key, or `.env` value in the brief, the Tracker Phase body, or Close-out.

Do not invent a project-level cloud opt-in in `spec_docs/README.md`. Chat consent (or already-in-cloud) is enough.

Keep this table and the Phase brief field list the source of truth for Tracker Phase body sections in [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) (R15 (cloud ready body)). When either side changes, update the other.

### Tracker Phase fallback create

Prefer create/refresh when the plan is written ([plan.md](plan.md) › Tracker Phases). If the active unit still has `Tracker phase: n/a` at or just before first implement on that unit, run [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) › Create when write-back is allowed (R4 (freeze before plan) fallback).

- **Allowed.** `<slug>.plan.md` exists, frontmatter `work_item` is a real id, conventions + Linear MCP ok → create missing Tracker Phase(s) for this unit only; write returned id(s); body from Phase brief / Env checklist fields. Then run [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) › Blockers for every unit that already has a real id, not only the unit just created.
- **Bare basename.** Only `implementation-plan.md` (no slug prefix) is present → stop and tell the user to rename it to `<slug>.plan.md` first (`SKILL.md` › Spec docs); do not read it as the plan.
- **`work_item: n/a` (or missing).** Skip; no Linear discovery on this routine hook (R22 (reference gate)).
- **No plan file.** Impossible here (preconditions require a plan); elsewhere Tracker Phases stay a no-op (R5 (thin noop)).
- **MCP / conventions missing.** Warn once; skip write-back; continue implement (R1 (conventions gate), R21 (mcp session)).

Do not auto-assign Cursor.

## Session checklist

- Scoped to one phase, one sub-task, or one combinable group.
- Before writing code: name the existing file to extend. A new file, module, or abstraction needs a one-line reason (reused by two or more callers, the existing file would become unwieldy, or a real lifecycle boundary). No new packages without asking.
- Smallest correct change. Do not start later phases.
- Do not add a second implementation of something that already exists nearby.
- Run the **Gates** rows owned `automated` or `agent`: the default commands in **Verify tiers** for this phase's tier (via Convention lookup; when gate Code scope spans packages, each package’s verify row applies to work under that package — no global winner), plus any stronger command named in **Done when**, plus in-session observation for `agent` rows. If **Verify tiers** is still the placeholder after lookup, ask. If the tier row is the explicit value `none` (no command by design), that is not a placeholder: the phase's **Close** must be `human`, or its **Gates** row must name review-observable evidence instead of a command — a `none` row with **Close** `automated` and no named evidence is a defect; stop and ask. Ask before running any command that is not already listed in **Verify tiers** or **Other commands** resolved by Convention lookup, or that pipes to a shell, fetches over the network, or touches paths outside the repo — name the command first and get a go-ahead. For automated and agent **Gates** evidence under **Close-out**, prefer a path or artifact ref plus a one-line result (pass or fail). Keep a redacted excerpt when the command fails, when filling **Blocked**, or when no artifact path exists. For each passed `agent` row, Close-out MUST name the check and point at evidence (path or artifact ref plus a short note); MUST NOT inline screenshot binaries or large blobs in the plan. Leave **Gates** rows owned `human` unchecked. When an automated or agent Gates row for a scenario passes, set that scenario's title checkbox to checked. Leave human scenario title ticks unchecked until the person accepts that check (batched or named). Do not treat a human scenario as passed because the review subagent was satisfied. Record any deviation from advisory text under **Close-out** too.
- **Verify failure budget.** On a failing verify command, fix and re-run up to 2 more times (3 attempts total) in the same session. If it still fails, stop work on that unit: set status `Blocked`, and fill the Close-out **Blocked** line with the reason, the date, and the last failing command, plus a short output summary (the error, not the full log) and which files were touched so far. Record that result as pass or fail plus a redacted excerpt. The parent returns to Phase selection so an independent ready unit may run; if none is ready, stop and name the parked unit. Do not mark `Reviewing` over a failing required command, and do not leave `Started` with no record of the failure.
- **No secret values.** Close-out records path-first evidence (or pass/fail plus a redacted excerpt when required above). Never paste tokens, passwords, keys, or secret-file contents.
- An out-of-scope finding goes under **Follow-ups** (added, phase, task, destination). Do not fix it in this phase.
- After verify, the worker MUST update Done-when checkboxes and **Close-out** on the plan packet, and set status to `Reviewing` on the status home only: gate frontmatter `phase_status` when `## Phases` exists; else the plan overview Status cell (historical dual-read). MUST NOT mirror phase status onto the plan as a second source of truth when the gate owns it (`see` R6 (status gate only)). The worker MUST NOT mark `Done`. Report-only to the parent (no status/Close-out writeback) does not count as finished (R6 (worker writeback), D9 (done timing)).
- **Regression Close-out (bugfix).** When the phase has a scenario marked **Regression: yes** (typical for `Kind: bugfix`), Reviewing / Done **Close-out** MUST record red-before-green for that scenario: the check failed without the fix and passed with it (command, manual repro, or equivalent). Green-only evidence for that scenario is a defect — do not mark `Reviewing` until it is recorded. This applies to the regression scenario only; it does not force TDD for every phase.
- Tell the user how to verify, and name any **Gates** row still owned `human`. When the phase also has evidenced `agent` rows and **Close** is `human`, say those agent evidence refs will appear in the batched sign-off set.

If implementation shows `<slug>.spec.md` scope, non-goals, or glossary are wrong, stop and update the spec, then the siblings that reference the change. Do not build around the mismatch.

## Phase status

**Write home:** Patch gate frontmatter `phase_status` only when body `## Phases` exists (`see` R6 (status gate only), D2 (status gate only), D10 (frontmatter write home)). Do **not** mirror Status onto the plan overview for new work. Historical folders without gate Phases dual-read and update the plan progress overview Status column until touched (`see` R8 (dual-read history)). Sub-task Status cells (when present) stay on the plan packet.

Use these values:

| Status | When |
| ------ | ---- |
| **Not started** | No currently valid run: either no work yet, or cascade reopen invalidated an earlier run and its checkboxes/evidence are marked stale |
| **Started** | In progress, including a session that ends mid-phase or a fix re-dispatch |
| **Reviewing** | Worker finished automated verify and Close-out; agent review pending only (not the human sign-off halt) |
| **Awaiting sign-off** | Agent review passed; **Close** is `human`; person has not yet accepted (see D2 (status name)). Does not occupy the active slot |
| **Done** | Parent marks after the review passes when **Close** is `automated`, or after the person accepts from `Awaiting sign-off` when **Close** is `human`; every automated Done-when item verified and **Close-out** filled |
| **Deferred** | Remaining Done-when items for this phase deliberately dropped, and the drop is noted in **Close-out** or **Follow-ups** |
| **Blocked** | Parked after exhausted fix budget or person Ask-before. Does not occupy the active slot; resume only when the person explicitly names it. Reason, date, and last failing command go on the Close-out **Blocked** line |

Only one phase (or combinable group) may be `Started` or `Reviewing` at a time. `Blocked` and `Awaiting sign-off` MUST NOT count against that set (R4 (active slot)). Under serial SDD, after the parent marks a unit `Done`, parks it as `Blocked`, or moves it to `Awaiting sign-off`, the runner may start the next ready unit (Phase selection) whose **Close** is `automated` without asking (see Stop and resume). After review pass, **Close** `human` MUST move to `Awaiting sign-off` — MUST NOT leave `Reviewing` as the sole active halt (R3 (awaiting after review)). Otherwise leave later units `Not started` until continue or batch sign-off.

Ask before: a new dependency, a fork that changes the approach, a security or data-migration choice, cloud agent, implementation branch, worktree, commit / push / PR, archiving, or setting a phase to `Deferred`. Cloud, branch, and worktree are distinct asks — one does not imply another. Chat consent is enough; there is no project-level SCM opt-in. When the run already is a Cursor Cloud Agent, cloud consent is implied; extra branch / worktree / commit still need an ask unless that runner's normal branch story applies.

**Skip recorded pre-flight.** When an Ask-before item already has an Answer in the plan's top-level Pre-flight section, MUST NOT re-ask it (R2 (no re-ask)). Stop only for an unpredicted person input. When recording any Ask-before or Pre-flight answer that names a secret, record the secret **name** only — never the value — in the plan, Close-out, or Linear (R11 (secret names only)).

**MUST NOT:** Create a branch, worktree, or commit unless the user explicitly asked in this conversation. Default serial SDD uses the shared checkout.

### Tracker Phase status mirror

When a phase (or combinable unit) status changes on the status home (gate `phase_status` or historical plan overview), run [linear-sync/status.md](linear-sync/status.md) › Phase status → Tracker Phase when write-back is allowed (G3 (status mirror), R11 (status mirror), R12 (selective tracker writes)).

- Update **only** that unit’s Tracker Phase by its stored id (gate Phases **Tracker phase** column when present; else packet `Tracker phase:` line). Combined phases that share one id → one update, using the least-advanced member rule in [linear-sync/status.md](linear-sync/status.md) › Phase status → Tracker Phase.
- On a real status delta, append a Tracker Spec progress-log comment; no-op → none (R13 (progress log)).
- MUST NOT prompt to confirm Linear on every phase Done. MUST NOT run full `/spec linear sync` for a routine status change.
- Tracker phase `n/a` or frontmatter `work_item: n/a` (or missing) → skip that write (R22 (reference gate)). MCP / map missing → warn once; skip; continue implement (R1 (conventions gate), R21 (mcp session)).
- Linear MUST NOT drive phase status or Progress (G7 (repo canonical)).

## Review gate

**In short:** After the worker marks `Reviewing`, the parent runs exactly one review subagent. **Close** `automated` may then become `Done`. **Close** `human` moves to `Awaiting sign-off` and frees the active slot. Fail gets one autofix, then the same reviewer re-checks only its findings. Still failing → `Blocked`. Dual reviewers are forbidden.

After the worker marks `Reviewing`, the parent MUST run exactly one review subagent before marking `Done`, moving to `Awaiting sign-off`, or escalating (R7 (required review), D9 (done timing)). The review checks spec compliance and code quality for that unit only. It does not pass a **Gates** row owned `human`. It treats evidenced `agent` rows like automated rows for pass or fail, and MUST NOT pass an `agent` row whose Close-out lacks the check name and evidence ref.

Pass the reviewer a Review packet with at least:

| Field | Required |
| ----- | -------- |
| Spec slug + phase id(s) | yes |
| Goals and rules in scope (full IDs) | yes |
| Deliverables and Done when | yes |
| Diff or changed paths | yes |
| Close (`automated` or `human`, from the plan) | yes |
| Close-out (commands, results, deviations) | yes |

The reviewer returns a verdict of `pass` or `fail`. For each automated or agent **Gates** row, cite the **Close-out** result, re-run the cheapest automated row and record that result, or say why it could not be run. For an `agent` row, confirm Close-out names the check and an evidence ref. A packet with no Close-out is not a pass. When Close-out shows an automated or agent scenario Gates row passed, confirm that scenario's title checkbox is checked (or note the miss as a finding).

**On pass.** If **Close** is `automated`, the parent marks `Done` — MUST NOT enter `Awaiting sign-off`. If **Close** is `human`, reset that phase's Close-out `Ran while awaiting` to `—` (add the line on an older plan), move to `Awaiting sign-off` (R3 (awaiting after review), D2 (status name)), and free the active slot so another ready unit may start; MUST NOT leave `Reviewing` as the sole active halt after that pass. Resetting the line starts a new durable awaiting interval; later starts append to it as Phase selection requires. Do not infer **Close** from Done when. A missing or disagreed **Close** stops the run (see Phase selection).

**On fail.** Re-dispatch the implementer once for a bounded fix (D8 (review fail), D10 (fix budget)). The worker re-runs the automated **Gates** rows after the fix and updates **Close-out**. The same reviewer then re-checks only its findings (a continuation of that review, not a second reviewer). If findings remain after that attempt, mark `Blocked`, fill the Close-out **Blocked** line (reason, date, last failing command) and Follow-ups, then return to Phase selection. Run an independent ready unit when one exists; otherwise stop and name the parked blocked unit.

A dual-reviewer loop (two review agents) MUST NOT be required.

## Stop and resume

**In short:** Auto-continue units whose **Close** is `automated`. After review pass, **Close** `human` → `Awaiting sign-off` (slot frees). `Blocked` parks that unit and independent work may continue. Halt for an unpredicted Ask-before, an explicitly resumed blocked unit that still cannot proceed, or batched sign-off when the ready queue is empty. Resume finishes an open `Started` / `Reviewing` unit first.

The runner MUST continue automatically across units whose **Close** is `automated` without asking "should I continue?" (R8 (stop resume)). It MUST NOT halt solely because the worker set `Reviewing` for the agent review gate when **Close** is `automated`. After that review passes, mark `Done` and start the next ready unit — unless that unit had its own checkout (cloud or branch/worktree), in which case integration gates the start (next bullet). After review pass on **Close** `human`, move to `Awaiting sign-off` (not stay `Reviewing`) and, when Phase selection allows, start the next ready unit (R3 (awaiting after review), R4 (active slot)).

It MUST stop when:

- No ready phase remains and one or more phases are `Awaiting sign-off` — batched sign-off (below)
- The explicitly resumed unit is still `Blocked` after its retry, or only blocked units remain (independents continue first; see Phase selection)
- An Ask-before item only a person can answer **and** that item has no recorded Pre-flight Answer on the plan (R2 (no re-ask)). Skip re-asking recorded pre-flight items; secret answers record the name only (R11 (secret names only))
- The just-finished unit ran on its own checkout or branch (cloud agent, worktree, or branch) and a dependent unit is next: stop and ask the person to integrate that branch (code + plan edits) into the shared checkout before dispatching the dependent unit (see Env checklist › Integrate before next). A unit with no dependents, or a unit that was implemented directly in the shared checkout, is not gated by this.

### Batched sign-off

When Phase selection finds no ready unit and any phase is still `Awaiting sign-off`, the runner MUST list every pending human gate across those awaiting phases in **one** prompt (R8 (batched sign-off)). Include evidenced `agent` rows for those same phases so the person can reject that evidence with the human gates. One reply MAY accept all of them, or name the ones it accepts or rejects. Accepted phases: record acceptance under **Close-out** (naming the human **Gates** rows in the set), set the matching human scenario title checkboxes to checked, and mark `Done`. Reject of a human gate or of agent evidence for a phase follows cascade reopen below. A bare `implement` or `continue`, with no accept/reject wording, is not acceptance — show the batch set and stop. Do not ask the person to name each row, each scenario, or to repeat a set phrase unless they accept only some phases by name. A pure `agent`+`automated` phase has no batch reject path (Close was `automated` and it already became `Done`).

### Cascade reopen

On reject of a phase in `Awaiting sign-off` (including reject of agent evidence for that phase):

1. Read that phase's durable Close-out `Ran while awaiting` list before changing statuses. `—` means no downstream unit ran in this awaiting interval. A missing line on an older plan is a defect: stop rather than guessing from current statuses.
2. Set the rejected phase to `Started` (not `Reviewing` or `Blocked`). Uncheck each scenario title whose human Gate or agent evidence the person rejected. Keep unrelated passed scenario ticks and prior Close-out evidence, but append a dated deviation saying the rejected evidence is stale and must be rerun. `Blocked` is allowed only after a new retry exhausts the normal failure budget.
3. For every dispatch unit recorded in `Ran while awaiting`, set every non-`Deferred` member to `Not started`, including members currently `Done`, `Awaiting sign-off`, `Reviewing`, or `Blocked`. This parks the invalidated units without violating the one-`Started` active slot while the rejected phase is retried. Leave an explicitly `Deferred` member deferred. Uncheck all scenario-title and Done-when checkboxes in each reopened member; preserve prior Close-out text but append a dated deviation naming the rejected upstream phase and saying prior evidence is stale.
4. Run the selective Tracker Phase status mirror for every changed unit; each status transition also reconciles status-aware Linear blockers. Name all reopened phases to the person.
5. Resume with the rejected phase first. After it passes review/sign-off again, re-run each reopened downstream unit's verify, Gates, and review before it may return to `Done` or `Awaiting sign-off`.

Do not infer affected phases from phase numbers, current Linear relations, or current statuses. The `Ran while awaiting` list is the source of truth for the interval, including independent units that would not appear in a dependency walk.

Resume uses the same `/spec implement` / continue entry: finish the open `Started` / `Reviewing` unit first, then pick the next ready `Not started` unit or run batched sign-off. A `Blocked` unit remains parked unless the person explicitly names it or asks to resume the blocked unit; when explicitly resumed, set it to `Started` before work. The controller MUST NOT invent rulings that replace Ask-before for security or irreversible ops. The controller MUST NOT mark a human **Gates** row passed, or check a human scenario title tick, unless the person has accepted that phase's pending human gates (batch or named), or has named that row.

## Archive

When the user confirms the spec is done and every phase is `Done` or `Deferred`:

1. **Status gate.** If any phase is `Not started`, `Started`, `Reviewing`, `Awaiting sign-off`, or `Blocked`, stop and refuse archive. Name every open phase and tell the person to finish it or explicitly set it to `Deferred`; do not move the folder. Deliberately dropping a `Not started` phase is not an archive shortcut: setting it to `Deferred` requires the existing person confirmation and a recorded reason in **Close-out** or **Follow-ups**.
2. Confirm every `Deferred` phase has its reason recorded in `<slug>.plan.md`, and note anything left under **Follow-ups**.
3. **Validate the destination (R4 (per tree slugs)).** Destination MUST be under the same home tree: `…/spec_docs/archive/<slug>/` beside the active folder (same `SPEC_DOCS` dirname). That path must not already exist — slug uniqueness is home tree + that tree’s `archive/` only ([create-spec.md](create-spec.md) › Slug). If it does, stop and refuse; do not nest or overwrite. Do not move into another tree’s `archive/`.
4. **Archive gate (Linear).** Before marking the Tracker Spec Done, run [linear-sync/status.md](linear-sync/status.md) › Archive gate (R18 (archive gate)). Tracker Spec Done only when every referenced Tracker Phase is Done or Deferred; otherwise ask. Do not silently complete the Tracker Spec.
5. Move the whole folder from its home-tree path `…/spec_docs/<slug>/` to that same tree’s `…/spec_docs/archive/<slug>/` (do not rename siblings as a side effect — R4 (no auto migrate)).
6. Set `Progress: archived` on the Progress home at the archived path: `<slug>.gate.md` when present; else Design when it still has Progress (historical). When the home is the gate, refresh `## Flow` in the **same write** so every coarse row is checked (R2 (refresh on progress), R5 (na skipped tech)): Tech checked when `.tech.md` exists; keep Tech **n/a** when skip-tech was recorded; when `.tech.md` is absent but Tech was already checked for a historical Present?/folded/logic+contracts settlement, leave Tech checked. Set Progress last, only once the move succeeded, so an interruption before this point leaves the folder active (router re-offers archive) instead of falsely reporting `archived`. Do not invent Flow on historical Design-only Progress. Do not rewrite Design for Progress, Depth, or Present? when the gate exists (R5 (design readonly gate)); dual-read historical Present? only when already on the gate. Do not strip historical Depth from the gate on archive.
7. **Epic parent Status (R3 (done on archive), R6 (same tree epic)).** When frontmatter `epic` is a real slug (not `n/a` or missing), set or replace `**Status:** done` on the suggested-spec section whose **Slug** equals this child slug. Resolve the epic only inside the child’s home tree (`SPEC_DOCS` = that folder’s `spec_docs` dirname): prefer that tree’s active `…/spec_docs/<epic>/<epic>.epic.md`, else that same tree’s `…/spec_docs/archive/<epic>/<epic>.epic.md`. Do not search every tree. When the epic file or matching section is missing in that tree, warn in chat and continue; do not fail the archive move. Do not edit other S sections or Tasks. Do not invent Status values other than `done` here.
8. When the Linear gate allowed (or the user confirmed past it), update only the Tracker Spec via selective Progress → Tracker Spec — not a full explicit sync.

Do not archive without explicit confirmation. If and only if every phase is `Done` or `Deferred`, offer archive via Fixed-choice asks and wait. Do not re-archive. Do not read other archive folders except when step 7 must update a parent epic already under `archive/`.
