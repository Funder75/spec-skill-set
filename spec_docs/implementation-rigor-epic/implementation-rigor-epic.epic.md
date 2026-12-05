---
work_item: n/a
tracker_spec_url: n/a
linear_project: n/a
linear_project_url: n/a
---

# Implementation rigor

**Kind:** epic

## TL;DR

- **What:** Upgrade technical specs, phase packets, pre-code ambiguity checks, review gates, validation, archive convergence, and skill prose so coding agents do not guess.
- **Why:** Moving the file contract into the technical spec and slimming phase guidance left gaps where agents still invent interfaces, miss callers or edge cases, and self-certify weak checks.
- **Includes:** Six ordered skill-improvement specs across templates, stage instructions, review rubrics, validation, archive convergence, and prose cleanup, plus one repo maintenance task.
- **Excludes:** Reintroducing duplicate file lists or code-scope tables, pasting full modules into phases, dual-reviewer loops, mandatory global test-driven development, archive migrations, and multi-skill rebranding.

## Source

> Critical analysis of the post-update-specs workflow on 2026-12-04 (reviewing `spec_docs/archive/update-specs/`, `spec_docs/archive/always-emit-tech/`, and `skills/spec/`), plus overlapping backlog notes in `spec_docs/todos.md` (builder check and converge before archive). Chat approved this epic shape and slug `implementation-rigor-epic` on 2026-12-04.

## Goals and acceptance criteria

### G1 (zero-guess tech) — Technical specs bind exact interfaces, branching logic, and codebase anchors

Source: Chat critical analysis of `update-specs` (2026-12-04)

- External interfaces such as command-line tools, environment variables, endpoints, exit codes, and exact format markers are pinned rather than paraphrased.
- Multi-condition rules with precedence or bootstrap edge cases include compact decision tables or concrete input-to-output examples.
- Technical slices record existing reference patterns to mirror and affected callers before implementation begins.

### G2 (execution blueprint) — Phases give actionable build order and explicit test coverage

Source: Chat critical analysis of `always-emit-tech` and `update-specs` (2026-12-04)

- Optional phase approach prose states build sequence, vertical checkpoints, and integration seams instead of repeating slice headings.
- Phase packets include an explicit test plan naming the new automated tests and key negative cases required for the increment.
- The single binding file contract stays on technical spec landing lines with no duplicate file manifest on the phase.

### G3 (ambiguity gate) — A cold-reader check catches remaining guesses before coding

Source: Chat critical analysis (2026-12-04); `spec_docs/todos.md` (builder check)

- Before stopping on technical promote and implementation-phase promote, a cold-reader pass evaluates the written artifacts without relying on chat history.
- Every unresolved guess is routed into tightening the technical spec, recording an open question for a person, or marking a safe local choice.

### G4 (review and check bar) — Verification and review prevent rubber-stamping and drift

Source: Chat critical analysis (2026-12-04)

- Executable logic requires committed automated tests, while agent-owned checks stay limited to prose or observable checks with reproducible evidence.
- Medium and High phases confirm that their landing paths and symbols still match the working tree before editing code.
- The implementation review subagent evaluates a concrete five-point rubric covering landing paths, rule compliance, scope boundaries, test quality, and close-out integrity.

### G5 (validate and converge) — Mechanical validation and archive converge protect whole-spec integrity

Source: Chat critical analysis (2026-12-04); `spec_docs/todos.md` (converge before archive)

- The validation script checks semantic traceability across goals, slices, completion checkboxes, and optional repository path existence.
- Before archiving a finished folder, a read-only converge pass verifies all goals, rules, and accumulated deviations against the shipped code and records a compact as-built note.

### G6 (clean skill prose) — Runtime skill documents are concise and free of stale contradictions

Source: Chat critical analysis of `skills/spec/` (2026-12-04)

- Historical spec-authoring citation noise is stripped from runtime skill instructions while preserving every behavioral requirement.
- Contradictory references to retired filenames, code-scope tables, and skipped technical specs are removed from templates, stages, and helper guides.

## Non-goals

- Reintroducing a duplicate `Deliverables` file list on phases or a `## Code scope` table on the root.
- Pasting full code modules or lengthy pasteable recipes into phase packets.
- Adding a second review subagent or dual-reviewer loop during implementation.
- Forcing test-driven development globally when project conventions do not ask for it.
- Migrating or rewriting historical folders under `spec_docs/archive/`.
- Building the `/spec status` dashboard, rebranding to Specmill, splitting `/spec` into separate slash skills, or adding generic tracker adapters.
- Auto-editing code during the pre-archive converge check.

## Suggested specs

### S1 (tech precision) — Tighten technical specs into zero-guess contracts

**Slug:** tech-spec-precision
**Status:** done
**Depends on:** —

- **What:** Upgrade the technical spec template and promote stage so external contracts, branching rules, reference patterns, and affected callers are pinned before planning.
- **Why:** Prose interface summaries and late caller discovery forced implementers to invent environment variables, regular expressions, and precedence behavior during coding.
- **Includes:** Exact wire-contract guidance for commands, flags, environment variables, HTTP endpoints, exit codes, and format strings; compact decision tables and concrete input-to-output examples for multi-condition or bootstrap rules; agent callouts for reference patterns to mirror and callers affected by contract changes; updates to `templates/tech.md`, `stages/tech-specs.md`, `design-quality.md`, `analysis-checklist.md`, and schema catalog hops if template shape breaks active specs.
- **Excludes:** Phase packet approach and test-plan changes in S2 (execution blueprint); cold-reader ambiguity pass in S3 (ambiguity gate); review rubric changes in S4 (verification hardening).

**Outcomes:**

- External interfaces in `<slug>.tech.md` specify exact names, parameters, exit or status codes, and literal format markers instead of loose prose.
- Multi-condition rules with precedence or initial-state edge cases carry a decision table or concrete input-to-output examples.
- Technical slices capture reference patterns to mirror and existing callers to update before implementation starts.

### S2 (execution blueprint) — Repurpose phase approach and add explicit test plans

**Slug:** phase-execution-blueprint
**Status:** done
**Depends on:** S1 (tech precision)

- **What:** Reframe optional phase `Approach` into an actionable execution blueprint and add a concrete test-plan surface on phase packets.
- **Why:** Current approach guidance degrades into a brief restatement of covered slices, and `Done when` names only existing verification commands without specifying which new automated tests must be written.
- **Includes:** Redefining optional `Approach` around build order, vertical compile/test checkpoints, and non-obvious integration seams (allowing symbol-level wiring notes without duplicating full file lists or pasting modules); adding an explicit phase test plan naming required new unit or integration tests, negative cases, and test landing locations; updates to `templates/root.md`, `stages/plan.md`, `design-quality.md`, `analysis-checklist.md`, and handoff/tracker pointers as needed.
- **Excludes:** Restoring `Deliverables` or `## Code scope`; pasting full code blocks into phases; changing the implement review rubric in S4 (verification hardening).

**Outcomes:**

- Phase packets omit empty table-of-contents approach text and use `Approach` only for real build order, checkpoints, and wiring seams.
- Each phase with executable behavior specifies the new automated tests and failure cases that must be committed.
- Technical spec landing lines remain the single binding file contract.

### S3 (ambiguity gate) — Add a cold-reader ambiguity check before locking tech and phases

**Slug:** cold-reader-ambiguity-gate
**Status:** done
**Depends on:** S1 (tech precision), S2 (execution blueprint)

- **What:** Require a cold-reader ambiguity pass before finishing technical promote and implementation-phase promote so omitted contracts and edge cases are caught before coding starts.
- **Why:** An agent reviewing its own spec in the same chat fills gaps from conversation memory and misses ambiguities that trip a fresh implementer.
- **Includes:** Cold-reader review step in `stages/tech-specs.md`, `stages/plan.md`, and `design-quality.md`; three-bucket triage for every finding (tighten technical spec, record an open question for a person, or mark an explicit safe local choice); resolving the subagent versus same-session bound in `SKILL.md` for read-only cold-reader checks (superseding the builder-check note in `spec_docs/todos.md`).
- **Excludes:** Replacing human stage approvals; runtime implementation review in S4 (verification hardening); editing code during promote.

**Outcomes:**

- Technical promote and phase promote run an explicit cold-reader pass against the written files alone before stopping for review.
- Remaining guesses are resolved into technical contracts, tracked open questions, or explicit local implementation choices before phase 1 begins.
- The skill cleanly documents how the cold-reader pass runs both with and without subagent support.

### S4 (verification hardening) — Harden check owners, pre-code drift checks, and the review rubric

**Slug:** verification-review-hardening
**Status:** done
**Depends on:** S2 (execution blueprint)

- **What:** Tighten when agent-owned checks are allowed, verify landing-path alignment before editing code on harder phases, and replace the generic implement review prompt with a five-point audit rubric.
- **Why:** Heavy reliance on prose agent self-checks, throwaway manual verification runs, and a broad review prompt let weak tests, scope drift, and close-out mismatches slip into completed phases.
- **Includes:** Constraining `Check: agent` in `stages/plan.md` and `design-quality.md` so executable logic requires committed `automated` tests while `agent` checks stay for prose or observable artifacts with reproducible evidence; adding a pre-code `Lands in` existence and symbol check on Medium and High phases in `stages/implement.md`; defining the five-point review subagent rubric (diff versus landing lines, rule-by-rule verification, out-of-scope check, test assertion quality, close-out integrity) in `stages/implement.md` and `analysis-checklist.md`.
- **Excludes:** Adding a second review subagent; whole-spec archive convergence in S5 (validate and converge); mandatory global test-driven development.

**Outcomes:**

- Executable rules and scripts use committed automated tests rather than prose agent checks or throwaway manual runs.
- Medium and High phases detect stale landing paths or changed symbols before writing code.
- Every implementation review evaluates the diff against the five-point rubric before marking a phase ready or done.

### S5 (validate and converge) — Add semantic validation checks and pre-archive converge

**Slug:** semantic-validate-converge
**Status:** done
**Depends on:** S1 (tech precision), S2 (execution blueprint), S4 (verification hardening)

- **What:** Extend the folder validation script with semantic traceability and completion checks, and add a read-only whole-spec converge pass before archiving.
- **Why:** Syntax checks alone miss dropped goals or slices, inconsistent completion checkboxes, and cross-phase regressions that accumulate across separate implementation sessions.
- **Includes:** Semantic checks in `skills/spec/scripts/validate` (every design goal covered by at least one phase, every technical slice covered and read, `Done` phases free of unchecked items with populated close-out evidence, and an optional `--check-paths` mode verifying existing `extend` landing paths) plus fixtures; a read-only `Converge` step before move in `stages/implement.md` › Archive that verifies goals, rules, and deviations against the codebase and writes a compact as-built summary (superseding the converge note in `spec_docs/todos.md`).
- **Excludes:** Modifying code automatically during converge; rewriting `spec_docs/archive/`; adding a multi-folder `/spec status` dashboard.

**Outcomes:**

- Running `validate` catches uncovered goals, uncovered slices, incomplete `Done` phases, and optionally nonexistent `extend` landing paths.
- Archiving a spec runs a read-only whole-spec converge check and either proceeds with a compact as-built note or records concrete follow-up gaps.
- Existing valid fixtures and archived specs remain unbroken.

#### Notes
- See if we can delete the similar point in the todos.md


### S6 (skill prose cleanup) — De-bloat runtime skill prose and fix stale references

**Slug:** skill-prose-cleanup
**Status:** created
**Depends on:** —

- **What:** Remove historical spec-authoring citation clutter from runtime skill instructions and fix stale references to retired filenames and dropped sections.
- **Why:** Dense historical citations burn prompt budget without helping the executing agent, and leftover references to `.spec.md`, `.plan.md`, `Code scope`, and `tech: skipped` cause agents to contradict current rules.
- **Includes:** Stripping unnecessary historical authoring citations across `skills/spec/SKILL.md`, `skills/spec/stages/*.md`, `skills/spec/design-quality.md`, `skills/spec/writing-style.md`, and `skills/spec/analysis-checklist.md`; fixing stale `.spec.md`, `.plan.md`, `gate Phases`, `Code scope`, and `tech: skipped` text in `skills/spec/templates/tech.md`, `skills/spec/templates/design.md`, `skills/spec/design-quality.md`, `skills/spec/stages/plan.md`, and `skills/spec/stages/implement.md`.
- **Excludes:** Changing workflow semantics or adding new gates; rewriting `spec_docs/archive/`; rebranding or splitting `/spec` into multiple skills.

**Outcomes:**

- Runtime skill documents state active rules directly without historical spec-ID noise.
- Templates, stages, and helper guides contain zero contradictory references to retired filenames, `Code scope`, or `tech: skipped` emit paths.
- Validation fixtures and the maintainer schema-version check stay green.

## Tasks

### Fix schema check edge cases

Fix the two edge-case bugs found in `scripts/check-schema-version.sh`: handle the initial bootstrap case where the base ref does not yet contain `skills/spec/SCHEMA_VERSION`, and prevent a checked `**No schema bump**` box in the pull request body from bypassing the required hop check when `SCHEMA_VERSION` was actually bumped. Add a small repeatable shell test covering these cases alongside the existing version and hop rules.

**Depends on:** —
