# Update specs

## Proposal

- **What:** Version the skill’s emitted schema from this branch forward, update active specs and project settings when it changes, and stop forgotten schema hops on merge.
- **Why:** Stages stay forward-only. Without a versioned update path and maintainer gates, the next breaking change either reintroduces dual-read or silently drifts.

This branch’s model is schema baseline **1**. A shipped changes catalog describes each later hop. Consumers run an update action on active folders and project settings only. This repo enforces hops and a strict version rule on pull requests to `main`.

- **Who and when:** Skill maintainers on PRs to `main`; agents and authors running update in a repo that uses the skill.

## Out of scope

- Rewriting folders under `spec_docs/archive/`
- Bridging pre–this-branch shapes (retired `.gate.md` / `.spec.md` / `.plan.md` eras and similar)
- Refreshing installed plugin or user-level skill copies (the install script stays separate)
- Auto-classifying “breaking” from a diff alone
- Bulk-migrating every consumer repo in this change set

## Goals and acceptance criteria

**In short:** Stamp and catalog the schema, update active work and settings, and gate merges so hops cannot be skipped or jumped.

### G1 (schema stamp) — Active work carries a schema version from this branch’s baseline

- New feature and bugfix roots stamp the skill’s current schema version at create.
- Schema **1** means this branch’s emitted model (progressive root, quiet Design, unified tech, Phases on the root).
- A missing stamp on an otherwise current-shaped active folder means baseline **1** (or is stamped **1** on first update) — not a pre-branch rewrite.
- A pre-model active folder is out of update scope. The action reports that and does not invent a bridge.

### G2 (changes catalog) — Breaking hops live in a shipped version-to-version doc

- The skill ships `skills/spec/UPDATE_CHANGES.md` plus `skills/spec/SCHEMA_VERSION` (D6 (catalog path)).
- Each breaking change that alters emitted shape or project-settings shape appends the next `N → N+1` block in the same change set that bumps the integer.
- Non-breaking guidance tweaks do not bump the integer and do not get a hop block.
- Each hop states what to detect, what to change on active specs and on project settings, any human stops, and how to know the hop is done.

### G3 (update action) — Update applies pending hops to active specs and project settings only

- An explicit update action (for example `/spec update`) targets active folders and that tree’s project settings.
- It never walks `archive/`.
- It reads each target’s stamp, lists pending catalog hops, confirms, applies them in order, restamps, and validates touched active folders.
- Project settings may be stamped separately (a `schema_version` line under **Project conventions** in the tree README — D5 (settings stamp)) so conventions can move without touching every folder, and the reverse.

### G4 (maintainer gate) — PRs to main cannot forget hops or jump versions

- This repo has a check script and CI on pull requests to `main`.
- When contract paths change, the PR must add a catalog hop **or** an explicit no-bump acknowledgment.
- Branch schema may match `main`. If it differs from `main`, it must be exactly `main + 1`. Jumps and downgrades fail the merge check.
- The PR template and CONTRIBUTING name the same rule.

### G5 (agent reminder) — Maintainers are reminded in this repo without shipping maintainer process to consumers

- A project rule (and this repo’s Verify / other-commands pointers) tells agents editing contract paths to run the check and update the catalog when needed.
- That reminder must not live inside the consumer `/spec` skill body as process for end users.

## User journeys

**In short:** Maintainers bump schema with a hop and pass CI; consumers update active work and settings when behind.

### Maintainer ships a breaking skill change

Starting point: A maintainer changes emitted templates, routing, or project-settings shape in this repo.

1. They decide the change is breaking for active folders or project settings.
2. They bump the schema integer by one and append the matching hop in the changes catalog.
3. They run the check script locally (or see it fail in CI).
4. On the PR to `main`, CI passes only when the hop or no-bump note is present and the version rule holds.

End state: `main` advances by at most one schema integer per bumping PR, with a written hop.

Goes wrong when:

- Contract paths change with no hop and no no-bump note. G4 (maintainer gate) and G5 (agent reminder) prevent that.
- A PR jumps from version `N` on `main` to `N+2`. G4 (maintainer gate) fails the merge.

Covers: G2 (changes catalog), G4 (maintainer gate), G5 (agent reminder)

### Consumer updates after a skill bump

Starting point: A repo uses the skill. Active folders or project settings are behind the skill’s current schema.

1. The author asks to update (one slug, or active folders plus settings in a tree).
2. The agent lists pending hops from the catalog.
3. On confirm, it applies hops to those targets only, restamps, and runs validate on touched active folders.
4. Archive folders are left alone. Pre-model folders are reported, not rewritten.

End state: Active work and settings match the skill’s current schema, or the author stopped at confirm.

Goes wrong when:

- Update rewrites `archive/`. G3 (update action) forbids that.
- Update invents a migration from pre-branch shapes. G1 (schema stamp) and Out of scope forbid that.

Covers: G1 (schema stamp), G2 (changes catalog), G3 (update action)

## Problem and current behaviour

- **Today.** Roots have no schema stamp. There is no update action and no shipped hop catalog. Stages refuse auto-migrate. Archive and older shapes stay dual-read or validator findings only.
- **Gap.** The next breaking skill change has nowhere safe to land migrations for active work, and nothing stops a PR from forgetting the hop or skipping versions.

## Constraints

- **Forward-only stages.** Ordinary create, promote, implement, and archive must not silently migrate folders (existing no-auto-migrate rule).
- **Product vs maintainer.** The catalog and stamps ship with the skill. The check script, CI, and project rule stay this-repo maintainer tooling.
- **Repo files only.** Schema stamps and the catalog live in the repo. No new external store.

## Decisions

### D1 (equal ok) — Version may match main; if changed, must be main + 1

- **Date:** 2026-12-04 · **Area:** CI version rule
- **Why:** Ordinary non-schema PRs must not be forced to bump. Jumps and downgrades still fail.
- **Rejected:** Every PR must bump; contract-path PRs must always bump with no no-bump escape.

### D2 (post-branch only) — Schema 1 is this branch’s model; no pre-branch bridges

- **Date:** 2026-12-04 · **Area:** Migration scope
- **Why:** Pre-branch layouts are too different. Archive and historical bridges stay out.
- **Rejected:** Fingerprint-based migration from `.gate.md` / `.spec.md` / `.plan.md` eras.

### D3 (active and settings) — Update targets active folders and project settings only

- **Date:** 2026-12-04 · **Area:** Update targets
- **Why:** Archive is history. Settings drift with the skill and must move with hops.
- **Rejected:** Include `archive/` in update by default.

### D4 (product vs maintainer) — Catalog ships; check, CI, and rule stay this repo

- **Date:** 2026-12-04 · **Area:** Packaging
- **Why:** Consumers need hops to run update. They do not need this repo’s merge discipline inside `/spec`.
- **Rejected:** Put the maintainer check process into the shipped consumer skill body.

### D5 (settings stamp) — Project-settings schema stamp is a `schema_version` line under Project conventions

- **Date:** 2026-12-04 · **Area:** Settings stamp
- **Why:** Conventions already live in the tree README; a plain line matches that home and stays readable without frontmatter.
- **Rejected:** YAML frontmatter on the tree README.

### D6 (catalog path) — Ship `UPDATE_CHANGES.md` plus `SCHEMA_VERSION` under `skills/spec/`

- **Date:** 2026-12-04 · **Area:** Catalog packaging
- **Why:** One hop log and one integer pointer stay easy to bump, review, and gate in the same change set.
- **Rejected:** `skills/spec/migrations/` with one file per hop.

### D7 (contract paths) — Hop-or-acknowledge watches templates, seed files, and the SKILL role map only

- **Date:** 2026-12-04 · **Area:** Maintainer gate
- **Why:** Those paths define emitted shape. Broader `skills/spec/` edits (fixtures, stage prose, helpers) should not force a hop or no-bump checkbox.
- **Rejected:** All of `skills/spec/` except fixtures; explicit allowlist file next to the check script.

### D8 (no-bump form) — Explicit no-bump acknowledgment is a checked box in the PR template only

- **Date:** 2026-12-04 · **Area:** Maintainer gate
- **Why:** One visible control in the PR body stays reviewable without magic strings or extra files.
- **Rejected:** Magic string in PR body; `SCHEMA_NO_BUMP` file in the PR.

### D9 (pre-model detect) — Pre-model means missing progressive root or quiet-Design markers

- **Date:** 2026-12-04 · **Area:** Update detect
- **Why:** Schema 1 is defined by current shape (progressive root, quiet Design). Absence of that shape is the pre-model signal; retired basenames alone are not required.
- **Rejected:** Retired basenames only (`.gate.md` / `.spec.md` / `.plan.md`); requiring both retired names and missing current-shape markers.
