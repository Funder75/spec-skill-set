# Skill prose cleanup

## Proposal

- **What:** Clean runtime skill instructions of redundant noise and contradictory retired-path guidance.
- **Why:** Duplicate asides and stale emit wording burn prompt space and push agents to contradict current rules.

Authors and agents keep every rule citation in full form with its short name. This work only removes redundant repeats and non-rule asides, and fixes guidance that still tells stages to write retired shapes. Detecting or resuming older folders stays.

## Out of scope

- Changing workflow semantics or adding new gates.
- Removing rule citations that use the full `ID (short name)` form.
- Rewriting historical folders under `spec_docs/archive/`.
- Rebranding or splitting `/spec` into multiple skills.

## Goals and acceptance criteria

**In short:** Runtime prose stays cite-rich but lean. Stale emit paths are gone. Checks stay green.

### G1 (prose de-bloat) — Runtime skill docs drop redundant noise without dropping citations

Source: implementation-rigor-epic › S6 (skill prose cleanup)

- `skills/spec/SKILL.md`, `skills/spec/stages/*.md`, `skills/spec/design-quality.md`, `skills/spec/writing-style.md`, and `skills/spec/analysis-checklist.md` drop duplicate cites in the same stretch of prose and non-rule authoring asides.
- Every remaining rule citation keeps the full `ID (short name)` form.
- A cite that is the only pointer to a rule is not removed.

### G2 (stale refs) — Templates and helpers have no contradictory emit paths for retired shapes

Source: implementation-rigor-epic › S6 (skill prose cleanup)

- Templates, stages, and helper guides no longer instruct stages to emit or write retired filenames, a new `Code scope` table, or `tech: skipped`.
- Detect and resume language for older folders that still carry those shapes stays (see D1 (detect not emit)).
- Touched surfaces include `templates/tech.md`, `templates/design.md`, `design-quality.md`, `stages/plan.md`, and `stages/implement.md`, plus any other runtime skill file that still carries contradictory emit wording.

### G3 (checks green) — Validation fixtures and the maintainer schema-version check stay green

Source: implementation-rigor-epic › S6 (skill prose cleanup)

- Existing validate fixtures remain exit 0 after the prose edits.
- The maintainer schema-version check stays green for this change set.
- No rewrite of `spec_docs/archive/` is required for that bar.

## User journeys

n/a — this work edits skill and template prose for authors and agents, not a product UI.

## Constraints

- **Preserve citations.** Keep every needed `ID (short name)` cite. Do not strip short names for token savings.
- **Preserve detect/resume.** Language that finds stored `tech: skipped` or retired basenames and routes the author correctly stays (D1 (detect not emit)).
- **Scope.** Touch runtime skill instructions and templates listed under the goals. Do not change stage semantics.
- **Verify.** After edits, validate fixtures and the maintainer schema-version check must pass.

## Concerns

- **Over-thinning.** Aggressive deletion could drop the only cite of a rule. If left: G1 (prose de-bloat) fails its keep-cite bar. Prefer cutting repeats, not unique pointers.
- **False stale hits.** Audit checklists that *flag* retired shapes can look like emit guidance. If left: G2 (stale refs) may delete needed detect wording. Treat detect/flag rows as keep under D1 (detect not emit).

## Decisions

### D1 (detect not emit) — Keep detect/resume wording; ban contradictory emit guidance

- **Date:** 2026-12-05 · **Area:** Stale path cleanup
- **Why:** Older folders may still store `tech: skipped` or retired basenames. Agents must recognize those states without being told to write them on new work.
- **Rejected:** Delete every mention of retired filenames or `tech: skipped`, including detect and resume paths.
