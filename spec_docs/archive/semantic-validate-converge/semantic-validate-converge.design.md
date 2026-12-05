# Semantic validate and converge

## Proposal

- **What:** Extend folder validate with semantic traceability checks, and add a read-only whole-spec converge before archive.
- **Why:** Syntax-only checks miss uncovered goals or slices and incomplete Done phases. Archive today never re-checks shipped code against goals, rules, and Close-out drift.

Validate gains coverage and completion checks, plus an optional path-existence mode for `extend` landing lines. Before the folder moves to archive, a read-only converge pass either writes a compact as-built note or records concrete Follow-ups, then asks for confirm with those gaps named.

- **Who and when:** Spec authors and agents finishing a folder, and anyone running validate on a feature or bugfix folder.

## Out of scope

- Modifying application code automatically during converge.
- Rewriting historical folders under `spec_docs/archive/`.
- A multi-folder `/spec status` dashboard.
- Changing the per-phase review rubric. That belongs to S4 (verification hardening).
- Changing the cold-reader promote gates. Those belong to S3 (ambiguity gate).

## Goals and acceptance criteria

**In short:** Validate catches semantic gaps. Archive converge is read-only and soft-gated. Fixtures stay green.

### G1 (semantic validate) — Validate catches uncovered goals, uncovered slices, and incomplete Done phases

Source: implementation-rigor-epic › S5 (validate and converge)

- Every design goal is covered by at least one phase.
- Every technical slice is covered and read by the phase plan.
- Done phases have no unchecked Done-when or Gates items and carry populated Close-out evidence.
- Optional `--check-paths` verifies that existing `extend` Lands in paths resolve on disk.
- New fixtures cover pass and fail cases for these checks.

### G2 (archive converge) — Archive runs a read-only converge and soft-gates on gaps

Source: implementation-rigor-epic › S5 (validate and converge)

- Before moving the folder, Archive runs a read-only pass over goals, rules, and Close-out deviations against the codebase.
- A clean pass writes a compact as-built summary on the progressive root.
- Gaps become Follow-ups (and as-built bullets). Archive still asks for explicit confirmation that names those gaps, then moves on yes (see D1 (soft converge)).
- Converge never edits application code.

### G3 (fixtures unbroken) — Existing valid fixtures and archived-folder behaviour stay green

Source: implementation-rigor-epic › S5 (validate and converge)

- Current pass fixtures remain exit 0 after the new checks.
- Archived folders are not rewritten as part of this work.
- The converge note in `spec_docs/todos.md` is superseded or removed when this ships.

## User journeys

n/a — this work changes the validate script and archive stage for authors and agents, not a product UI.

## Constraints

- **Read-only converge.** Converge may write Follow-ups and an as-built note on the root. It MUST NOT change application code.
- **As-built home.** The as-built summary lives on the progressive root. Design stays locked; do not revive retired `.spec.md`.
- **Scope.** Touch `skills/spec/scripts/validate`, its fixtures, and `stages/implement.md` › Archive (plus checklist or pointer updates as needed).
- **No dashboard.** Do not add a multi-folder status action in this spec.

## Concerns

- **False uncovered goals.** Strict Covers matching may flag goals deferred across phases. If left: validate noise blocks archive prep. G1 (semantic validate) must allow Done-plus-Deferred coverage and explicit Follow-ups.
- **Converge theatre.** Soft confirm may rubber-stamp long gap lists. If left: G2 (archive converge) looks done while drift remains. Confirm text must name each gap; analysis-checklist should treat empty as-built as a defect when Close-out had deviations.

## Decisions

### D1 (soft converge) — Gaps record Follow-ups, confirm names them, then archive may proceed

- **Date:** 2026-12-05 · **Area:** Pre-archive converge
- **Why:** The epic allows either a clean as-built note or recorded follow-up gaps. A hard block would refuse archive on intentional Close-out drift already documented.
- **Rejected:** Hard-block archive until every gap is fixed; soft auto-continue without naming gaps in the confirm.
