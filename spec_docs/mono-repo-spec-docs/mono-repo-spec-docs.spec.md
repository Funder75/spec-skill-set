---
work_item: n/a
tracker_spec_url: n/a
epic: n/a
---

# Mono repo spec docs

**Kind:** feature
**Depends on:** —

## TL;DR

- **What:** Allow more than one `spec_docs` tree in a monorepo, with clear home and identity rules
- **Why:** Authors often want specs next to one service, while many features still span packages
- **v1 includes:** Hybrid home, path-qualified identity, per-tree slugs, conventions inherit, same-tree epics
- **v1 excludes:** Global slug registry, service views without trees, cross-tree status, auto-migrate

## Source

> `spec_docs/todos.md` line 13 (Better mono repo support) and section Handle mono repos better. Chat chose Approach A (hybrid home + path-qualified identity) on 2026-11-25. Design-only packet.

## Problem and current behaviour

**In short:** The skill assumes one repo-root `spec_docs/`. Nested trees are undefined, so service-local work and cross-package work both risk the wrong home.

- **Single root.** Bootstrap, create, and conventions always target repo-root `spec_docs/README.md`.
- **Bare paths.** Stages cite `spec_docs/<slug>/` with no tree prefix. That breaks when two trees exist.
- **Nearest-tree fails.** Many features touch more than one package. Picking home from cwd alone mis-places them.
- **Conventions clash.** Other commands and verify rows can be service-specific, but only one README is read.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/SKILL.md` | Assumes one root `spec_docs/`; Touched paths are repo-relative |
| `skills/spec/stages/create-spec.md` | Bootstrap and slug checks under one tree |
| `skills/spec/stages/fill-conventions.md` | Writes Project conventions into one README |
| `skills/spec/scripts/validate` | Validates one folder; slug uniqueness is per that tree only |

## Goals and acceptance criteria

### G1 (multi tree) — More than one `spec_docs` tree is allowed

Source: todos › Better mono repo support

- A monorepo may keep a root tree and one or more package trees at the same time.
- The skill does not require deleting the root tree to use a package tree.

### G2 (home rule) — Create picks a home tree from Touched paths

Source: chat › Approach A

- When every Touched path sits in one package, home is that package’s `spec_docs` tree (create it if needed).
- When Touched paths span two or more packages, or hit shared or root code, home is the repo-root `spec_docs` tree.
- An author may override home. The override is recorded as a Decision on that folder.

### G3 (path identity) — Folders are identified by full repo-relative path

Source: chat › Approach A

- Resume, citations, archive, epic and child links, and tracker link-back use the full path under the home tree, not a bare slug alone.
- Two folders with the same slug in different trees are different folders.

### G4 (per-tree slugs) — Slug uniqueness stays inside one tree

Source: chat › Approach A

- A slug must be unique within its home tree and that tree’s `archive/`.
- The same slug may exist in another tree without blocking create.

### G5 (conventions inherit) — Home conventions win; root fills gaps

Source: todos › Handle mono repos better

- Stages read Project conventions from the home tree’s README first.
- Missing placeholders may inherit from the root README.
- When both are filled and disagree, the agent asks. It does not merge silently.

## Non-goals

- Global slug registry across every tree (Approach B)
- Service “views” that keep all folders only under root (Approach C)
- `/spec status` (or equal) that lists every tree (later)
- Auto-moving existing folders between trees
- Tracker product changes beyond path-qualified links and comments

## Users and context

- **Primary user:** Spec author working in a monorepo (often inside one service)
- **When:** Creating or continuing a spec while a root `spec_docs` may already exist
- **Who may do this:** Anyone who runs the spec skill in that repo

## User journeys

### Service-local create

Starting point: An author works on a change that only touches one package.

1. They start create with Touched paths inside that package.
2. The skill sets home to that package’s `spec_docs` tree.
3. Spec files land there even if the repo root already has `spec_docs`.

End state: The new folder lives under the package tree. Root tree is unchanged.

Goes wrong when:

- Touched paths were incomplete and the change was really cross-package — G2 (home rule) and Q1 (package boundary)
- The author needed root anyway — override Decision under G2 (home rule)

### Cross-package create

Starting point: An author works on a change that spans two or more packages.

1. They start create with Touched paths across packages (or shared / root).
2. The skill sets home to the repo-root `spec_docs` tree.
3. Spec files land at root. Path identity stays unambiguous for later stages.

End state: One root folder owns the cross-cutting work. Package trees are not used as home.

Goes wrong when:

- The author forces a package tree for cross-cutting work without recording why — G2 (home rule) override must be a Decision

### Author override

Starting point: Home rule would pick tree A; the author wants tree B.

1. They name the override during create.
2. The skill records a Decision and writes under tree B.
3. Later stages keep using that full path.

End state: Home is explicit. Resume and archive do not guess from cwd alone.

Goes wrong when:

- Override is spoken once and never recorded — G2 (home rule)

## Constraints

- **Preserve:** Single-tree repos keep today’s behaviour. One root `spec_docs` still works with no new asks.
- **Security:** Never write secret values into any tree’s docs or tracker text. Record the secret name only.

## Notes

- **ADR hybrid.** Similar monorepo ADR practice: local trees for local scope; root for cross-cutting; path is the namespace.
- **Other commands.** Service-specific verify and tool rows are a main reason package trees need their own conventions.

## Concerns

- **Package boundary.** Without a clear “one package” test, G2 (home rule) misfires. See Q1 (package boundary). If left: home flips between root and the wrong package.

## Proposed solution

**In short:** Keep multiple real `spec_docs` trees. Choose home from scope. Identify every folder by full path.

Allow nested trees next to the root tree. At create, apply the home rule from Touched paths, with an explicit override path. Treat the repo-relative `…/spec_docs/<slug>/` path as the durable id everywhere the skill resumes, cites, archives, or syncs.

Keep slug checks inside one tree. Read conventions from home first and inherit only empty root placeholders. Keep epic and child folders in the same tree; put cross-package epics at root.

### Capabilities (v1)

- **Home resolution.** Derive or override the active `spec_docs` root for a folder.
- **Path-qualified references.** Prefer full paths in stage text and emitted links when more than one tree exists.
- **Convention lookup.** Home-first, root-fallback, ask on conflict.

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/SKILL.md` | process | Multi-tree doctrine, identity, home |
| `skills/spec/stages/create-spec.md` | process | Bootstrap and home at create |
| `skills/spec/stages/*.md` | process | Path-qualified resume, archive, sync |
| `skills/spec/stages/fill-conventions.md` | process | Home-first inherit; conflict ask |
| `skills/spec/scripts/validate` | tooling | Per-tree slug rules; path awareness |
| `skills/spec/templates/spec-docs-readme.md` | docs | Multi-tree / inherit notes |
| `spec_docs/README.md` | docs | Align when conventions wording changes |

## Work split

1. **Doctrine.** Covers G1 (multi tree), G3 (path identity). Outcome: skill text states multi-tree rules and full-path identity. Main surface: process docs.
2. **Home and bootstrap.** Covers G2 (home rule). Outcome: create and bootstrap pick or create the right tree. Main surface: create stage.
3. **Conventions and validate.** Covers G4 (per-tree slugs), G5 (conventions inherit). Outcome: inherit/conflict rules and per-tree slug checks. Main surface: conventions + validate.
4. **Cross-links.** Covers G3 (path identity) for epic/child and tracker. Outcome: same-tree epic rule and path-qualified link-back. Main surface: linear-sync and implement archive.

## Glossary

- **Home tree:** The `spec_docs` directory that owns a given slug folder for create and later stages.
- **Package tree:** A `spec_docs` directory under a package or service, not at the repo root.
- **Path-qualified identity:** The repo-relative path to `…/spec_docs/<slug>/`, including which tree.

## Decisions

### D1 (hybrid home) — Use hybrid home plus path-qualified identity

- **Date:** 2026-11-25 · **Area:** process
- **Why:** Cross-package work needs a root home; service-local work needs colocation; bare slugs conflict across trees.
- **Rejected:** Nearest-cwd only; explicit-root only; service-package detection alone; global slug registry (Approach B); root-only views (Approach C)

### D2 (same-tree epic) — Epic and children share one tree in v1

- **Date:** 2026-11-25 · **Area:** process
- **Why:** Cross-tree Status and Depends on updates are a separate conflict class.
- **Rejected:** Epic at root with children in package trees in v1

### D3 (design only) — Ship as design-only; promote later

- **Date:** 2026-11-25 · **Area:** process
- **Why:** Rules span many stages; sibling emit should wait for promote.
- **Rejected:** Lean packet in the create session

## Open questions

### Q1 (package boundary) — How does v1 detect “one package” for the home rule?

- **Priority:** high · **Blocks:** tech / plan for G2 (home rule) · **Owner:** author
- **Options:**
  - **A.** Nearest workspace member manifest (`package.json`, `pyproject.toml`, or equal) that contains the Touched paths
  - **B.** A package list in root Project conventions
  - **C.** Author names the package on create when paths are under `packages/` or `services/` (no auto-detect)
