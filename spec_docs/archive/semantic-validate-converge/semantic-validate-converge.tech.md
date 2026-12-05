# Semantic validate and converge — technical

Technical surface for **semantic-validate-converge**. [semantic-validate-converge.design.md](./semantic-validate-converge.design.md) owns scope, non-goals, and decisions. Cite them in full form (`see D1 (soft converge)`).

## SL1 (semantic validate)

Extends the folder validate script with goal and slice coverage, Done-phase completion checks, and optional path existence for `extend` landing lines. Fixtures prove pass and fail.

It leaves the pre-archive converge pass to SL2 (archive converge).

> **Agent — Mirror:** `skills/spec/scripts/validate` › `check_root_phases` and nearby `emit` / `awk` helpers. Add named `check_*` functions that write one finding line per defect and keep exit `0` / `1` / `2` semantics.

> **Agent — Update callers:**
>
> - `skills/spec/scripts/validate` › `usage` (argv help text)
> - `README.md` › validate usage (document optional `--check-paths` only; default invoke stays folder-only)

### Rules

**In short:** Plan-or-later folders gain semantic findings. Default validate stays green on today's pass fixtures. Path checks stay opt-in.

#### SL1/R1 (phases gate) — Semantic checks run only when Phases exist

**Lands in:** `skills/spec/scripts/validate` › `check_semantic_trace` (new)

- Goal coverage, slice coverage, and Done-phase completion MUST run only when the progressive root has a `## Phases` section.
- Design-stage and tech-stage folders without Phases MUST NOT emit those findings.
- Epic folders MUST NOT run these feature checks.

> **Agent — Preserve:** Existing basename, id, Close/Gates, and Pre-flight checks stay as today. Exit `2` stays launch-style for missing folder / bad argv.

> **Agent — Local choice:** `check_semantic_trace` is the Phases gate and calls `check_goal_coverage`, `check_slice_coverage`, and `check_done_completion`. Epic skip reuses the existing validate epic/kind branch (same path as today’s epic folder early return).

#### SL1/R2 (goal coverage) — Every Design goal is covered

**Lands in:** `skills/spec/scripts/validate` › `check_goal_coverage` (new)

See G1 (semantic validate) and Design › Concerns › False uncovered goals. When Phases exist, collect Design goal IDs only under `## Goals and acceptance criteria` as full `G<n> (short name)` forms. If that section defines none, emit no goal-coverage findings.

Every collected goal MUST be covered by at least one of:

| Coverage source | Counts when |
| --------------- | ----------- |
| Phase **Covers** | Any phase Status; the bullet names the full goal ID |
| Root or Close-out **Follow-ups** | A Follow-ups line names the full goal ID |

Examples:

- Input: `G1 (semantic validate)` on a `Not started` phase Covers → Output: covered (no finding).
- Input: goal only named in Follow-ups, never in Covers → Output: covered (no finding).
- Input: goal absent from every Covers and Follow-ups → Output: finding for uncovered goal.

> **Agent — Local choice:** Finding path is `$DESIGN` when the uncovered ID is a Design goal; message includes the full goal ID. Emit shape stays `path: message`. Fixture assertions may key off a stable substring that includes that full goal ID.

#### SL1/R3 (slice coverage) — Every tech slice is covered and read

**Lands in:** `skills/spec/scripts/validate` › `check_slice_coverage` (new)

See G1 (semantic validate). When `<slug>.tech.md` has one or more `## SL<n> (short name)` headings and Phases exist:

- Every such slice MUST appear in at least one phase **Covers** bullet (full ID form), any Status.
- For each phase whose **Covers** names a slice, that phase **Read first** MUST include a markdown link to the tech file whose link text or href includes the full `SL<n> (short name)` (Shared may ride along).
- Flat-body tech (no `SL` wrappers) skips this check.

> **Agent — Local choice:** Finding path is `$TECH` for missing slice headings / unread slices; `$ROOT` when the defect is a phase Covers or Read first miss. Emit shape stays `path: message`. Fixture assertions may key off a stable substring that names the slice ID or “slice”.

#### SL1/R4 (done completion) — Done phases finish their checkboxes and Close-out

**Lands in:** `skills/spec/scripts/validate` › `check_done_completion` (new)

See G1 (semantic validate). For each phase whose Phases Status is `Done`:

- Every Acceptance-scenario title checkbox and every Done-when checkbox under that phase packet MUST be checked (`[x]` or `[X]`).
- Those scenario title checkboxes are the Gates stand-in: the root Gates table has no tick column, so Design’s “Gates items” means those scenario ticks plus Done-when.
- Close-out **Verified** MUST have non-empty evidence after the label.

**Verified empty when:** the bullet is missing, whitespace-only after the label, or only `—` / `n/a`.

Unchecked boxes or empty Verified → one finding per defect (phase id in the message; path `$ROOT`).

> **Agent — Local choice:** Fixture assertions may key off a stable substring that includes the phase id and “Done” or “Verified”.

#### SL1/R5 (check paths) — Optional `--check-paths` for extend landing lines

**Lands in:** `skills/spec/scripts/validate` › argv parse and `check_extend_paths` (new)

See G1 (semantic validate). When `--check-paths` is absent, path existence MUST NOT run.

Path probes are independent of Phases: they MAY run on design-stage or tech-stage folders that already have `<slug>.tech.md`. Epic folders still skip this check (same epic early return as SL1/R1 (phases gate)).

When `--check-paths` is present:

- Scan **Lands in** lines in `<slug>.tech.md` only (do not scan historical `.logic.md` / `.contracts.md` / `.ui.md` / `.data.md`).
- Consider only lines that contain `›`. Skip lines with no `›`.
- Treat a line as **extend** when it says `extend` or does not say `new` (default extend). Probe only extend lines. Lines marked `new` MUST be skipped.
- **Path token:** the repo-relative path is the inline-code span immediately before `›` when present; otherwise the first path-like token before `›`. Skip the line when that token contains `<`, `{{`, or whitespace-only placeholder text (for example progressive-root `<slug>.md` templates).
- Repo-relative paths resolve against the parent of `SPEC_DOCS` (repo root for the usual tree), not the process cwd.
- Missing path → finding naming the Lands in path (`$TECH`).

### Interfaces

### validate

- **Kind:** command · **Lands in:** `skills/spec/scripts/validate` › main
- **Command or route:** `/bin/sh skills/spec/scripts/validate`
- **Flags:** `--check-paths` (optional); `-h` / `--help`
- **Environment:** n/a
- **Parameters:** `<folder>` (required positional; trailing `/` optional)
- **Exit or status:** `0` clean; `1` findings on stdout; `2` usage / missing directory
- **Format markers:** finding lines `path: message` (one per line); usage on stderr
- **Payload:** n/a
- **Side effects:** none (read-only on the folder and, with `--check-paths`, path existence probes)

Argv shapes:

| Args | Result |
| ---- | ------ |
| `<folder>` | Semantic checks (when Phases exist) without path probes |
| `--check-paths <folder>` | Same plus extend path probes |
| `<folder> --check-paths` | Same as above (flag before or after folder) |
| no folder / unknown flag | exit `2` + usage |

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Uncovered Design goal | emit finding; exit 1 | `check_goal_coverage` |
| Uncovered or unread tech slice | emit finding; exit 1 | `check_slice_coverage` |
| Done phase unchecked box or empty Verified | emit finding; exit 1 | `check_done_completion` |
| `--check-paths` and missing extend path | emit finding; exit 1 | `check_extend_paths` |
| Bad argv / missing folder | usage; exit 2 | `usage` / directory guard |

### Data shapes

### Semantic fixture folders

**Lands in:** `skills/spec/scripts/fixtures/` — extend existing pass fixtures; add new fail (and pass if needed) folders

| Fixture role | Expectation |
| ------------ | ----------- |
| Existing pass (`design-only-ok`, `lean-skipped-ok`, `tech-emitted-ok`, `plan-or-later-ok`, `phase-id-ok`) | exit `0` without `--check-paths` after the new checks |
| New fail: uncovered goal | exit `1` with a goal-coverage finding |
| New fail: uncovered or unread slice | exit `1` with a slice-coverage finding |
| New fail: Done phase incomplete | exit `1` with a done-completion finding |
| New fail or opt-in pass: `--check-paths` | missing extend path fails only when the flag is set |

> **Agent — Local choice:** Fixture folder names may use the existing `*-ok` / `*-fail` pattern (for example `goal-coverage-fail`). Keep each fixture minimal.

## SL2 (archive converge)

Adds a read-only converge step before Archive moves the folder. Writes as-built and Follow-ups on the progressive root. Soft-gates with a confirm that names each gap.

It leaves mechanical validate semantics to SL1 (semantic validate).

> **Agent — Mirror:** `skills/spec/stages/implement.md` › `## Archive` numbered steps and the Fixed-choice confirm that today sits after the “every phase Done or Deferred” gate. Move that confirm to after Converge so gaps can be named.

> **Agent — Update callers:**
>
> - `skills/spec/stages/implement.md` › `## Archive` (renumbered steps below)
> - `skills/spec/analysis-checklist.md` › Conflicts — internal (new **Empty as-built** row)
> - `spec_docs/todos.md` › converge before archive note (supersede or remove)

### Rules

**In short:** Converge never edits application code. Gaps become Follow-ups; confirm lists them; then archive may proceed. See D1 (soft converge).

#### SL2/R1 (converge step) — Archive runs a read-only converge before move

**Lands in:** `skills/spec/stages/implement.md` › `## Archive`

See G2 (archive converge). Replace today’s Archive order with this sequence:

1. Status gate (refuse open phases) — existing.
2. Deferred reasons recorded — existing.
3. **Converge** (new; this rule).
4. Fixed-choice confirm (names gaps when present) — moved here from the pre-list offer.
5. Destination validate — existing.
6. Archive gate (Linear) — existing.
7. Move folder — existing.
8. Set `progress: archived` — existing.
9. Epic parent Status — existing.
10. Tracker Spec Progress write-back — existing.

Converge body:

1. Read Design goals, Tech rules (Shared and slices when present), phase Close-out deviations, and root Follow-ups.
2. Compare those binding claims to the shipped tree on the **Lands in** paths (read-only).
3. Classify each gap or confirm clean.

**Gap bar** (record each hit as a gap):

| Hit | Gap when |
| --- | -------- |
| Rule vs tree | A Tech rule’s Lands in path or named symbol is missing, or shipped behaviour contradicts the rule, and Close-out / Follow-ups do not already explain it |
| Close-out deviation | A phase Close-out **Deviations** entry has no matching Follow-ups row and no as-built gap bullet yet |
| Goal vs tree | A Design goal still claimed by Done/Deferred Covers has no observable evidence on its linked Lands in paths and no Follow-ups / Close-out explanation |

The step MUST NOT modify application code. It MAY edit only the progressive root (as-built, Follow-ups).

#### SL2/R2 (as-built home) — Write `## As built` on the progressive root

**Lands in:** `skills/spec/stages/implement.md` › `## Archive` › Converge

**Lands in:** progressive root `<slug>.md` › `## As built` (created on first converge)

See G2 (archive converge) and Design › Constraints › As-built home.

- Heading MUST be exactly `## As built` on `<slug>.md`.
- Clean pass: compact bullets for where behaviour landed and any Deferred notes.
- Gaps found: the same section MUST list each gap as a bullet, and each gap MUST also appear under Close-out or root **Follow-ups** (added, phase, task, destination). When gaps exist, as-built MAY omit clean landing bullets and list only gap bullets.
- MUST NOT write as-built onto Design. MUST NOT revive retired `.spec.md`.

> **Agent — Local choice:** Place `## As built` after phase packets (or after Follow-ups if that section already exists at root level) and before `## Design deviations` when that section exists. Default new converge gaps to root **Follow-ups**; use phase Close-out Follow-ups only when the gap is that phase’s existing Deviations entry.

#### SL2/R3 (soft confirm) — Confirm names every gap, then move on yes

**Lands in:** `skills/spec/stages/implement.md` › `## Archive` › Fixed-choice confirm (after Converge)

See D1 (soft converge). When gaps exist, the archive Fixed-choice confirm MUST list each gap by short title (same set as as-built / Follow-ups). A confirm that omits a recorded gap is defective. On explicit yes, continue destination / move / Progress steps. On no, stop without moving; do not revert `## As built` or Follow-ups already written — the folder stays active.

#### SL2/R4 (checklist empty as-built) — Empty as-built is an audit defect when deviations exist

**Lands in:** `skills/spec/analysis-checklist.md` › Conflicts — internal › **Empty as-built** (new row)

See Design › Concerns › Converge theatre. Add a Conflicts — internal row **Empty as-built**: flag when any phase Close-out records a deviation and `## As built` is missing or has no gap bullets for those deviations. Do not overload Spec drift.

#### SL2/R5 (todos supersede) — Remove or mark the converge backlog note done

**Lands in:** `spec_docs/todos.md` › `## converge before archive, plus an "As built" note`

See G3 (fixtures unbroken). When this ships, that note MUST be removed or clearly marked superseded by this folder. Do not rewrite `spec_docs/archive/`.

### Flows or states

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| Status/Deferred ok | Converge clean | all phases Done or Deferred | Confirm archive | write `## As built` |
| Status/Deferred ok | Converge gaps | same | Confirm with named gaps | write as-built gap bullets + Follow-ups |
| Confirm with gaps | Author yes | gaps listed in confirm | Destination / move | existing Archive steps 5–10 |
| Confirm | Author no | — | Stay active | keep as-built / Follow-ups; no move |

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Open phase Status | refuse archive (existing) | Archive › Status gate |
| Gap list omitted from confirm | defective; do not treat as approved | SL2/R3 (soft confirm) |
| Application code edit during converge | forbidden | SL2/R1 (converge step) |

## Cross-cutting boundaries and rollout

- **Fixtures green.** Existing pass fixtures stay exit `0` without `--check-paths`. **Maps to:** Gates / Done when on the validate phase.
- **No schema hop.** Stage and checklist prose plus validate behaviour do not bump `skills/spec/SCHEMA_VERSION`. **Maps to:** Pre-flight note only if a later hop is discovered.
- **No archive rewrite.** Do not migrate folders under `spec_docs/archive/`. **Maps to:** Out of scope / G3 (fixtures unbroken).
- **Docs.** Mention optional `--check-paths` in `README.md` validate guidance when the flag ships. **Maps to:** Documenting changes.
