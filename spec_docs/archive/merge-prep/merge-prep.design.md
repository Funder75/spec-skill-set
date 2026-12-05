# Merge prep for flow-redux

## Proposal

- **What:** Prepare the overhaul branch for review with a durable change story, a whole-project review, and a detailed pull request — without merging yet.
- **Why:** A squash merge will drop the branch. Reviewers and later readers still need a clear record of what shipped and what is still coming.

This branch is a major skill and docs overhaul. The lasting story lives in an archive summary, the project README, and the pull request description — not in a conventional changelog. Upcoming work (rebrand, non-Cursor hosts such as Claude Code, generic tracker) is named as roadmap only.

## Out of scope

- Merging into `main`, deleting the branch, or completing the squash merge.
- Implementing rebrand, non-Cursor host support, or generic tracker — mention only in the README as upcoming (later).
- Adding a conventional changelog file or changelog-style entry set.
- New skill behaviour beyond what this branch already contains.

## Goals and acceptance criteria

### G1 (archive summary) — One durable summary replaces the archive clutter

- A single summed description of this branch’s changes lives under `spec_docs/archive/`.
- Other archived folders (and earlier archived specs) covered by this cleanup are removed after that summary exists.
- The summary stays useful after a squash merge (it does not rely on the branch alone).

### G2 (readme signal) — README states the overhaul and what is next

- The project README describes the major overhaul in plain language.
- It also states that more work is coming: rebrand, non-Cursor hosts (for example Claude Code), and generic tracker.
- Upcoming items read as roadmap, not as done.

### G3 (project review) — Review the whole project for merge readiness

- A review covers the project as a whole, not only the branch diff.
- Findings that matter for merge readiness are reflected in the archive summary and/or the pull request description.

### G4 (open pr) — Open a detailed pull request and stop before merge

- A pull request into `main` is opened with a detailed description of the overhaul.
- This folder’s work stops once that pull request exists; merge is out of scope.

## Users and context

- **Primary user:** Maintainer preparing the branch for review.
- **When:** Before asking others to review and before any squash merge.
- **Who may do this:** People with permission to edit docs on this branch and open a pull request.

## User journeys

### Experience and states

- **Surfaces:** Project README, archive summary under `spec_docs/archive/`, GitHub pull request description.
- **Layout regions:** README section for shipped overhaul and upcoming work; one archive summary document; pull request title and body.
- **Default / empty / error / permission:** Default is clear shipped-vs-upcoming copy. Empty archive (only the new summary) after cleanup. Permission failures on push or pull-request create are handled by the host; this design does not invent a product error UI.
- **Copy notes:** Overhaul is major and not framed as a changelog. Upcoming work is labeled as not done.

### Author prepares merge materials

Starting point: Maintainer on the overhaul branch wants a reviewable story before merge.

1. They write one summed archive description of the branch changes.
2. They remove the other archived folders this cleanup covers.
3. They update the README for the overhaul and the named upcoming work.
4. They review the project as a whole and fold merge-relevant findings into the summary or pull request text.
5. They open a pull request into `main` with a detailed description.

End state: Archive holds the durable summary; README signals shipped vs upcoming; a pull request is open and unmerged.

Goes wrong when:

- The summary is too thin for a squash merge — see G1 (archive summary).
- Upcoming work is written as if already shipped — see G2 (readme signal).
- Only the diff is reviewed and project-level issues are missed — see G3 (project review).
- Work continues into merge — see G4 (open pr) and Out of scope.

Covers: G1 (archive summary), G2 (readme signal), G3 (project review), G4 (open pr)

### Reviewer understands shipped vs upcoming

Starting point: Reviewer opens the pull request (and README or archive summary as needed).

1. They read the pull request description for the overhaul story.
2. They check the README for shipped change and named upcoming work.
3. They can open the archive summary for the durable in-repo record.

End state: They know what this merge contains and what is explicitly not done yet.

Goes wrong when:

- The pull request is thin or points only at commits that will disappear — see G1 (archive summary) and G4 (open pr).

Covers: G1 (archive summary), G2 (readme signal), G4 (open pr)

## Constraints

- **Preserve:** Active (non-archive) spec folders stay; this cleanup targets archive content only.
- **After merge:** Expect squash merge and branch deletion; the archive summary, README, and pull request must carry the story without the branch.

## Decisions

### D1 (no changelog) — Do not use a conventional changelog for this overhaul

- **Date:** 2026-12-05 · **Area:** documenting changes
- **Why:** The change is too large and structural to fit a changelog format.
- **Rejected:** Adding `CHANGELOG.md` or changelog-style release notes as the primary record

### D2 (lasting surfaces) — Archive summary, README, and pull request are the lasting outputs

- **Date:** 2026-12-05 · **Area:** documenting changes
- **Why:** Squash merge removes the branch; these surfaces remain for authors and reviewers.
- **Rejected:** Relying on branch commit history alone

### D3 (stop before merge) — Open the pull request; do not merge in this folder

- **Date:** 2026-12-05 · **Area:** scope
- **Why:** Merge readiness and review come first; merge stays a separate step.
- **Rejected:** Including merge or branch deletion in this folder’s goals

## Notes

- **Source todo.** Taken from `spec_docs/todos.md` › Create plan for merging this branch into main.
- **Branch.** Work targets the current overhaul branch (`flow-redux`) into `main`.
