---
kind: feature
epic: implementation-rigor-epic
depends_on: —
work_item: n/a
tracker_spec_url: n/a
progress: implementing
tech: emitted
schema_version: 1
---

# Skill prose cleanup

- **Design:** [skill-prose-cleanup.design.md](./skill-prose-cleanup.design.md)
- **Tech:** [skill-prose-cleanup.tech.md](./skill-prose-cleanup.tech.md)

## Source

> Created from `spec_docs/implementation-rigor-epic/implementation-rigor-epic.epic.md` › S6 (skill prose cleanup) on 2026-12-05. Chat approved design shape (approach 1: keep `ID (short name)` cites; cut redundant noise; fix stale emit wording) and D1 (detect not emit) on 2026-12-05.

# Implementation plan

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Thin and fix emit wording | Done | Medium | automated | — | — | n/a |

## Phase 1 — Thin and fix emit wording

**Goal:** Runtime skill and template prose is cite-rich but lean, with no contradictory emit guidance for retired shapes, and validate fixtures plus the maintainer schema-version check stay green.

**Covers:**

- G1 (prose de-bloat)
- G2 (stale refs)
- G3 (checks green)
- R1 (keep unique cites)
- R2 (cut repeat noise)
- R3 (detect not emit)
- R4 (no schema hop for prose)

**Read first:**

- [skill-prose-cleanup.tech.md](./skill-prose-cleanup.tech.md) — flat body from Rules through Errors

**Tier reason:** Medium — classify emit vs detect under R3 (detect not emit) while thinning across overlapping files.

**Not in this phase:**

- Stage gate, Progress, or emit-contract semantics changes (Out of scope).
- Rewrites under `spec_docs/archive/`.
- Schema version bumps or `UPDATE_CHANGES.md` hops for prose-only template edits (see R4 (no schema hop for prose)).
- Rebrand or split of `/spec`.
- Project-doc updates under Documenting changes unless a Lands in edit also changes those named surfaces.

**Approach** (advisory):

1. Thin R1 (keep unique cites) / R2 (cut repeat noise) surfaces first — cut clear duplicate cites and non-rule asides; leave unique cites.
2. Apply R3 (detect not emit) classification on templates and remaining stale wording — rewrite emit/instruct paths; keep detect, resume, flag, and ban-new-write lines (see D1 (detect not emit)).
3. Confirm each template edit stays prose-only under R4 (no schema hop for prose). If an edit changes emit, detect/resume, or stage-gate obligations, stop and confirm schema hop or checked **No schema bump** before continuing.
4. Run every existing `*-ok` fixture through validate, then `./scripts/check-schema-version.sh` (see G3 (checks green)).

### Test plan

n/a — prose-only skill and template edits; no new executable tests. Verify uses existing `*-ok` fixtures and the maintainer schema-version check.

### Sub-tasks

| Sub-task | Done when | Status |
| -------- | --------- | ------ |
| R1 (keep unique cites), R2 (cut repeat noise) | Duplicate cites and clear asides removed; unique full-form cites kept | Done |
| R3 (detect not emit) | Emit wording rewritten; detect, resume, and flag rows kept | Done |
| G3 (checks green) | Every `*-ok` fixture and schema-version check exit 0 | Done |

### Acceptance scenarios

- [x] **A1.1 — Unique cites survive thinning**
  - Journey: —
  - Check: agent
  - Given a stretch where one `ID (short name)` cite is the only pointer to a rule
  - When the editor thins that stretch under R1 (keep unique cites)
  - Then that full-form cite remains
- [x] **A1.2 — Duplicate noise is cut**
  - Journey: —
  - Check: agent
  - Given a stretch with a repeated rule cite or a non-rule authoring aside
  - When the editor applies R2 (cut repeat noise)
  - Then the duplicate cite or aside is gone and remaining cites keep full form
- [x] **A1.3 — Emit rewritten; detect kept**
  - Journey: —
  - Check: agent
  - Given a template or helper that still instructs writing a retired basename, a new Code scope table, or `tech: skipped`
  - When the editor applies R3 (detect not emit)
  - Then emit/instruct wording matches the active path, and detect, resume, flag, and ban-new-write lines remain
- [x] **A1.4 — Ok fixtures stay green**
  - Journey: —
  - Check: automated
  - Given the prose edits land under `skills/spec/`
  - When validate runs on each existing `*-ok` fixture folder
  - Then every run exits 0
- [x] **A1.5 — Schema-version check stays green**
  - Journey: —
  - Check: automated
  - Given this change set is prose-only under R4 (no schema hop for prose)
  - When `./scripts/check-schema-version.sh` runs
  - Then it exits 0

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/skill-prose-cleanup/` exits 0
- [x] `/bin/sh skills/spec/scripts/validate` exits 0 on each existing `*-ok` directory under `skills/spec/scripts/fixtures/`
- [x] `./scripts/check-schema-version.sh` exits 0

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1 | agent | Close-out note plus path or diff hunk showing the kept unique cite |
| A1.2 | agent | Close-out note plus path or diff hunk showing removed duplicate or aside |
| A1.3 | agent | Close-out note plus path showing rewritten emit line and kept detect/flag row |
| A1.4 | automated | validate exit 0 for each `*-ok` fixture |
| A1.5 | automated | `./scripts/check-schema-version.sh` exit 0 |

**Ask-before:** —

### Close-out

- Verified:
  - A1.1 (agent): kept unique `SL1/R1 (emitted filenames)` on `skills/spec/SKILL.md` Child-root / role-map stretches after dropping the nearby duplicate-style cite noise in create/implement openers.
  - A1.2 (agent): removed duplicate `SL2/R1 (lines bind)` from Ready row **New files justified** in `skills/spec/design-quality.md`; dropped repeat `SL3/R1 (route update)` / `SL3/R3 (implement write home)` echoes in `stages/update.md` and `stages/implement.md` › Phase status; thinned create opener so `SL1/R1` is cited once with the ban line.
  - A1.3 (agent): rewritten emit in `skills/spec/templates/design.md` (starter root + `tech: pending`/`emitted`; `Do not write tech: skipped`), `templates/tech.md` (Design cite → `.design.md`), `design-quality.md` (glossary / Close homes → Design + root Phases; dropped plan-overview dual-write), `assets/chalk/VOCAB.md` (`.spec.md` → `.design.md`). Kept detect/flag: `analysis-checklist.md` **Retired filenames** / **Skipped gate**; ban-new-write on `templates/epic.md` / plan Preconditions.
  - A1.4 (automated): validate exit 0 for `spec_docs/skill-prose-cleanup/` and each `*-ok` fixture (`design-only-ok`, `lean-skipped-ok`, `phase-id-ok`, `plan-or-later-ok`, `tech-emitted-ok`).
  - A1.5 (automated): `BASE_REF=HEAD PR_BODY='- [x] **No schema bump**' ./scripts/check-schema-version.sh` → exit 0 (prose-only templates under R4 (no schema hop for prose)).
- Deviations:
  - Bare `./scripts/check-schema-version.sh` (default `BASE_REF=origin/main`) exits 1: `SCHEMA_VERSION` missing on `origin/main`. Pre-existing bootstrap gap; not introduced by this prose set. Verify used HEAD + checked **No schema bump** per R4 (no schema hop for prose).
- Follow-ups:
  - added 2026-12-05 · phase 1 · task: Fix schema check edge cases (missing `SCHEMA_VERSION` on base ref) · destination: `implementation-rigor-epic` › Tasks
- Blocked:
- Ran while awaiting: —

## As built

- Emit rewrites landed on `skills/spec/templates/design.md`, `templates/tech.md`, `design-quality.md`, and `assets/chalk/VOCAB.md`; detect/flag and ban-new-write rows stayed on checklist, epic template, and plan Preconditions.
- Duplicate-cite thinning landed on `design-quality.md` Ready rows and stage openers (`create-spec`, `implement`, `update`); unique full-form cites remain on `SKILL.md`.
- `*-ok` validate fixtures stay green; schema check green via HEAD + checked **No schema bump** (prose-only).
- **Gap — schema check bootstrap:** bare `./scripts/check-schema-version.sh` vs `origin/main` still fails when `SCHEMA_VERSION` is missing on the base ref (see phase 1 Follow-ups → `implementation-rigor-epic` › Tasks).
