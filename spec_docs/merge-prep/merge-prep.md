---
kind: feature
epic: n/a
depends_on: n/a
work_item: n/a
tracker_spec_url: n/a
progress: implementing
tech: emitted
schema_version: 1
---

# Merge prep for flow-redux

- **Design:** [merge-prep.design.md](./merge-prep.design.md)
- **Tech:** [merge-prep.tech.md](./merge-prep.tech.md)

## Source

> From `spec_docs/todos.md` › Create plan for merging this branch into main: major overhaul on this branch; write a durable change story (not a conventional changelog), inform the README that more is coming (rebrand, non-Cursor / Claude Code, generic tracker), replace archive clutter with one summed description, review the whole project, and open a detailed PR — stop before merge. Squash merge will delete the branch later.

## Stages

| Stage | State |
| ----- | ----- |
| Design | Done |
| Tech | Done |
| Implementation plan | Done |
| Implementation | Current |

---

# Implementation plan

## Pre-flight

| Item | Kind | Answer | Asked from |
| ---- | ---- | ------ | ---------- |
| Confirm `gh` is authenticated for create or edit of a PR into `main` | auth | Yes | 2 |
| Consent to commit merge-prep docs on `flow-redux` and push to the remote | branch | Yes | 2 |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Durable docs | Done | Low | automated | — | — | n/a |
| 2 | Review and PR | Done | High | automated | 1 | — | n/a |

## Phase 1 — Durable docs

**Goal:** Archive holds one durable overhaul summary; other archive folders and root junk are gone; README states shipped overhaul vs named upcoming work.

**Covers:**

- G1 (archive summary)
- G2 (readme signal)
- R1 (archive summary file)
- R2 (archive cleanup)
- R3 (readme overhaul signal)

**Read first:**

- [merge-prep.tech.md](./merge-prep.tech.md) (flat body: Rules through UI)

**Tier reason:** Low — prose and cleanup already decided; mistakes show in the tree and validate.

**Not in this phase:** Whole-project review notes, commit/push, and opening or editing the pull request.

### Test plan

- n/a — doc-only and archive-tree cleanup; no executable behaviour under Lands in.

### Acceptance scenarios

- [x] **A1.1 — Archive summary written**
  - Journey: Author prepares merge materials, step 1
  - Check: agent
  - Given the overhaul branch has no durable archive summary yet
  - When the implementer writes `spec_docs/archive/flow-redux-overhaul.md`
  - Then the file exists and tells the overhaul story without depending on live branch SHAs alone

- [x] **A1.2 — Archive clutter removed**
  - Journey: Author prepares merge materials, step 2
  - Check: agent
  - Given the summary file from A1.1 exists
  - When the implementer cleans `spec_docs/archive/`
  - Then only that summary and `.gitkeep` remain (no other dirs or root junk)

- [x] **A1.3 — README shipped vs upcoming**
  - Journey: Author prepares merge materials, step 3
  - Check: agent
  - Given the project README lacks a clear shipped-overhaul and roadmap block
  - When the implementer updates `README.md` per R3 (readme overhaul signal)
  - Then a reader sees the current overhaul shape and upcoming rebrand, non-Cursor hosts, and generic tracker labeled not done

- [x] **A1.4 — Reviewer can check README signal**
  - Journey: Reviewer understands shipped vs upcoming, step 2
  - Check: agent
  - Given the README edit from A1.3 is present
  - When a reviewer opens the project README
  - Then shipped change and named upcoming work are both visible without reading as already shipped

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/merge-prep/`
- [x] Project docs updated per Documenting changes (`README.md`)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1 — Archive summary written | agent | Close-out note + path to `spec_docs/archive/flow-redux-overhaul.md` |
| A1.2 — Archive clutter removed | agent | Close-out note + listing of `spec_docs/archive/` (summary + `.gitkeep` only) |
| A1.3 — README shipped vs upcoming | agent | Close-out note + cited README excerpt or path |
| A1.4 — Reviewer can check README signal | agent | Close-out note + cited README excerpt or path |
| Validate passes | automated | Command output from Done when |

**Ask-before:** —

### Close-out

- Verified: A1.1 `spec_docs/archive/flow-redux-overhaul.md`; A1.2 archive = summary + `.gitkeep` only; A1.3/A1.4 README Current shape + Upcoming (not done); validate exit `0`.
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Review and PR

**Goal:** Merge-relevant whole-project findings sit in the summary and/or PR body; docs are committed and pushed on `flow-redux`; one detailed unmerged PR targets `main`.

**Covers:**

- G3 (project review)
- G4 (open pr)
- R4 (whole-project review)
- R5 (open pr stop)

**Read first:**

- [merge-prep.tech.md](./merge-prep.tech.md) (flat body: Rules through UI)

**Tier reason:** High — whole-project review judgment across many surfaces; mistakes pass local checks and show up only in review quality or the remote PR.

**Not in this phase:** Writing the first archive summary, archive cleanup, README overhaul signal, merge, or branch deletion.

### Test plan

- n/a — review prose and `gh` PR create/edit; no new committed automated tests for this surface.

### Acceptance scenarios

- [x] **A2.1 — Whole-project review folded in**
  - Journey: Author prepares merge materials, step 4
  - Check: agent
  - Given durable docs from phase 1 exist
  - When the implementer reviews beyond `git diff main...HEAD` per R4 (whole-project review)
  - Then merge-relevant findings appear in the archive summary and/or the pull request body

- [x] **A2.2 — Detailed PR open, unmerged**
  - Journey: Author prepares merge materials, step 5
  - Check: agent
  - Given docs are committed and pushed on `flow-redux`
  - When the implementer runs `gh pr create` or `gh pr edit`
  - Then one open PR targets `main` with a detailed overhaul Summary and is not merged

- [x] **A2.3 — Reviewer reads overhaul story**
  - Journey: Reviewer understands shipped vs upcoming, step 1
  - Check: agent
  - Given the open PR from A2.2
  - When a reviewer reads the PR description
  - Then the overhaul story is in Summary (not commit lists alone) under the template headings

- [x] **A2.4 — Reviewer can open archive summary**
  - Journey: Reviewer understands shipped vs upcoming, step 3
  - Check: agent
  - Given the archive summary remains after cleanup
  - When a reviewer opens `spec_docs/archive/flow-redux-overhaul.md`
  - Then the durable in-repo record of the overhaul is available without the live branch alone

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/merge-prep/`
- [x] Docs committed and pushed on `flow-redux` before PR create or edit (only archive summary/deletions, `README.md`, and R4 (whole-project review) fold-ins — no unrelated dirty paths)
- [x] Open PR into `main` from `flow-redux` exists and remains unmerged (`gh pr view`; Related `n/a`)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A2.1 — Whole-project review folded in | agent | Close-out note + cited summary and/or PR body paths |
| A2.2 — Detailed PR open, unmerged | agent | Close-out note + `gh pr view` URL or number; unmerged state |
| A2.3 — Reviewer reads overhaul story | agent | Close-out note + PR body excerpt or path |
| A2.4 — Reviewer can open archive summary | agent | Close-out note + path to `spec_docs/archive/flow-redux-overhaul.md` |
| Validate passes | automated | Command output from Done when |
| No merge or branch delete in this folder | agent | Close-out note confirming PR left open |

**Ask-before:** —

### Close-out

- Verified: A2.1 merge notes in `spec_docs/archive/flow-redux-overhaul.md` › Merge readiness notes + PR #10 Summary; A2.2/A2.3 https://github.com/Funder75/spec-skill-set/pull/10 OPEN unmerged base `main` head `flow-redux`; A2.4 summary path present; validate exit `0`; PR left open (no merge/delete). Failure modes: summary existed before cleanup; commit `929b0b9` then push then `gh pr create`; Related `n/a`.
- Deviations: Staged `spec_docs/merge-prep/merge-prep.md` with the durable-docs commit so implement Status/Close-out travels with the branch (R5 (open pr stop) Lands in list names archive + README + R4 (whole-project review) fold-ins; progressive root is implement write-home).
- Follow-ups: Cosmetic Depth wording leftovers in `CONTRIBUTING.md` / PR template Test plan (named in merge-readiness notes).
- Blocked: —
- Ran while awaiting: —

## As built

- **Archive.** `spec_docs/archive/flow-redux-overhaul.md` holds the durable overhaul story and merge-readiness notes; archive root is summary + `.gitkeep` only.
- **README.** Lead **Current shape** / **Upcoming (not done)** names rebrand, non-Cursor hosts, and generic tracker as roadmap.
- **PR.** https://github.com/Funder75/spec-skill-set/pull/10 stays open into `main` from `flow-redux` (unmerged); Related `n/a`.
- **Follow-ups left.** Cosmetic Depth wording in `CONTRIBUTING.md` / PR template Test plan (Phase 2 Close-out).
