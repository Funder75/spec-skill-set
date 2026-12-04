# Phase execution blueprint

## Proposal

- **What:** Make phase packets spell out build order and which new tests to write.
- **Why:** Approach often restates covered slices, and Done when only names existing verify commands.

Optional Approach becomes an execution blueprint: build order, vertical compile or test checkpoints, and non-obvious wiring seams. A separate Test plan names the new automated tests and failure cases for that increment. Landing lines on the technical spec stay the only file list.

- **Who and when:** Spec authors promoting to implementation phases, and agents implementing one phase at a time.

## Out of scope

- Restoring Deliverables or a Code scope table on the root or phase.
- Pasting full code modules or long recipes into phase packets.
- Changing the implement review rubric. That belongs to S4 (verification hardening).
- The cold-reader ambiguity pass. That belongs to S3 (ambiguity gate).
- Forcing test-driven development when Project conventions do not ask for it.

## Goals and acceptance criteria

**In short:** Approach guides build order. Test plan names new tests. Lands in stays the sole file contract.

### G1 (actionable approach) — Approach covers real build order, not a table of contents

Source: implementation-rigor-epic › S2 (execution blueprint)

- Phase packets omit Approach when it would only restate covered slices.
- When Approach is present, it states build order, vertical compile or test checkpoints, and non-obvious integration seams.
- Symbol-level wiring notes are allowed. Full file lists and pasted modules are not.
- Template, plan stage, design-quality, and analysis-checklist guidance match that contract.

### G2 (phase test plan) — Executable phases name the new automated tests to commit

Source: implementation-rigor-epic › S2 (execution blueprint)

- Each phase with executable behavior includes a Test plan that names required new unit or integration tests, key negative cases, and where those tests land.
- Done when keeps verify commands and regressions. It does not replace the Test plan.
- Doc-only or prose-only phases may omit Test plan, or mark it not applicable with a one-line reason.

### G3 (single file contract) — Technical landing lines remain the only binding file list

Source: implementation-rigor-epic › S2 (execution blueprint)

- Phase packets do not gain a Deliverables heading or any second file manifest.
- Approach and Test plan may name symbols or test paths without duplicating the Lands in contract.
- Handoff and tracker pointers stay aligned with that single-contract rule.

## User journeys

n/a — this work changes skill templates and stage prose for authors and agents, not a product UI.

## Constraints

- **Preserve.** Lands in lines on the technical spec stay the single binding file contract.
- **Advisory vs binding.** Approach stays advisory. Test plan is binding for which new automated tests must exist for that phase.
- **Scope.** Touch `templates/root.md`, `stages/plan.md`, `design-quality.md`, `analysis-checklist.md`, and handoff or tracker pointers as needed. Schema catalog hops only when the new root packet shape would break active specs.
- **No TDD mandate.** Do not require red-before-green globally unless Project conventions already say so.

## Concerns

- **Approach vs Lands in.** Symbol notes in Approach could drift into a second file list. If left: implementers treat Approach as the file contract and ignore Lands in. G3 (single file contract) and quality checks must keep that boundary sharp.
- **Empty Test plan.** Authors may leave Test plan blank on code phases. If left: Done when still passes while required tests were never written. G2 (phase test plan) and analysis-checklist must flag that gap.

## Decisions

### D1 (separate surfaces) — Approach for order; Test plan for new tests; Done when for verify

- **Date:** 2026-12-04 · **Area:** phase packet shape
- **Why:** Mixing new-test requirements into Done when blurs “which tests to write” with “which commands to run.” A separate Test plan keeps both clear while Approach stays an optional execution blueprint.
- **Rejected:** Folding required new tests into Done when lines only.
