---
work_item: n/a
tracker_spec_url: n/a
epic: n/a
---

# Mono repo spec docs

**Kind:** feature
**Depends on:** —

## TL;DR

- **What:** Allow more than one `spec_docs` tree; the author chooses where a folder lives; conventions follow the code that is touched
- **Why:** Specs may sit next to a service or at root by preference. Service READMEs hold service-only facts that create and implement still need
- **v1 includes:** Free home, path-qualified identity, per-tree slugs, conventions from home plus touched trees, same-tree epics
- **v1 excludes:** Auto-picking home from Touched paths, global slug registry, service views without trees, cross-tree status, auto-migrate

## Source

> `spec_docs/todos.md` line 13 (Better mono repo support) and section Handle mono repos better. Chat first chose Approach A (hybrid home + path-qualified identity) on 2026-11-25. Chat reframed on 2026-11-29: home is author-chosen; Touched paths are scope; the hard problem is multi-tree conventions. Design-only packet.

## Problem and current behaviour

**In short:** The skill assumes one repo-root `spec_docs/` and one README. Nested trees are undefined. Service-only conventions never apply when the folder lives elsewhere.

- **Single root.** Bootstrap, create, and conventions always target repo-root `spec_docs/README.md`.
- **Bare paths.** Stages cite `spec_docs/<slug>/` with no tree prefix. That breaks when two trees exist.
- **Home is forced.** Scope and home are conflated. An author cannot keep a cross-package spec under one service, or a one-service spec at root, without fighting the skill.
- **One README.** Verify rows, stack notes, and other commands can be service-specific, but only the root README is read.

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

### G2 (free home) — The author chooses the home tree

Source: chat › 2026-11-29 reframing

- Create records a home tree the author names (or clearly accepts). Touched paths do not decide home.
- A folder may live under a package tree even when Touched paths span other packages. It may live at root even when Touched paths sit in one package.
- When the author omits home and only the root tree is relevant, root is the default. No extra home ask.
- When more than one tree is relevant (several trees exist, or a package tree is a plausible home), the agent asks for confirmation before writing. Soft defaults are allowed only when the author can reject them.
- The chosen home is durable for later stages. Bootstrap may create the chosen tree’s `spec_docs` when missing.

### G3 (path identity) — Folders are identified by full repo-relative path

Source: chat › Approach A

- Resume, citations, archive, epic and child links, and tracker link-back use the full path under the home tree, not a bare slug alone.
- Two folders with the same slug in different trees are different folders.

### G4 (per-tree slugs) — Slug uniqueness stays inside one tree

Source: chat › Approach A

- A slug must be unique within its home tree and that tree’s `archive/`.
- The same slug may exist in another tree without blocking create.

### G5 (conventions by touch) — Conventions follow home and Touched paths

Source: todos › Handle mono repos better; chat › 2026-11-29 reframing

- Create and implement read Project conventions from the home tree’s README.
- They also read each existing package-tree README that covers a Touched path (when that path sits under the package that owns that tree).
- Package conventions apply to work under that package. They are not competing winners for one global pick.
- Empty placeholders may fall back to the root README for the same field.
- Touched paths remain the scope of code under change. They are not a home formula.

## Non-goals

- Auto-picking home from Touched paths or package-boundary detection (rejected under D1 (free home))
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

### Author picks a package tree

Starting point: An author wants the folder next to a service.

1. They start create and name (or accept) that package’s `spec_docs` as home.
2. They list Touched paths for the code in scope — one package or several.
3. Spec files land under that package tree. Later stages keep that full path.

End state: Home is where the author put it. Conventions for verify and stack notes still come from home plus any package trees those Touched paths cover.

Goes wrong when:

- Several trees were relevant and create wrote without confirmation — G2 (free home)
- A touched service has its own README facts, but stages only read home — G5 (conventions by touch)

### Author picks root

Starting point: An author wants the folder at repo-root `spec_docs`, for any scope.

1. They start create and name (or accept) the root tree as home.
2. Touched paths may sit in one package or many.
3. Spec files land at root. Path identity stays unambiguous.

End state: Root owns the folder. Service-specific conventions still apply when Touched paths sit under packages that have their own READMEs.

Goes wrong when:

- Implement runs only root verify and misses a service verify row — G5 (conventions by touch)

### Cross-package work under one service tree

Starting point: A change spans two packages; the author still wants the folder under service A.

1. They choose A’s `spec_docs` as home.
2. Touched paths list code under A and B.
3. Create and implement read A’s conventions, B’s when B has a tree README, and root for gaps.

End state: Colocated under A by preference. B’s service facts are not ignored.

Goes wrong when:

- Stages read only home (or only one package) and skip the other package’s conventions for its Touched paths — G5 (conventions by touch)

## Constraints

- **Preserve:** Single-tree repos keep today’s behaviour. One root `spec_docs` still works with no new asks.
- **Security:** Never write secret values into any tree’s docs or tracker text. Record the secret name only.

## Notes

- **Free home, shared identity.** Many trees may exist. Path is the namespace. Scope (Touched paths) and home are separate.
- **Other commands.** Service-specific verify and tool rows are why package trees need their own conventions, and why stages must read more than home alone.

## Concerns

- **Skipped package conventions.** Cross-package Touched paths need each covering package README. If left: work on package B runs with only A or root verify. Mitigate with scoped reads under G5 (conventions by touch).
- **Missing package README.** A Touched path sits under a package with no `spec_docs` yet. If left: only home and root apply. That is acceptable in v1; fill-conventions can add a package tree later.

## Proposed solution

**In short:** Keep multiple real `spec_docs` trees. Let the author choose home. Identify every folder by full path. Read conventions from home and from trees that cover Touched paths.

Allow nested trees next to the root tree. At create, record the chosen home and bootstrap that tree if needed. Treat the repo-relative `…/spec_docs/<slug>/` path as the durable id everywhere the skill resumes, cites, archives, or syncs.

Keep slug checks inside one tree. For Project conventions, read home, then each package tree that covers a Touched path, then root for empty placeholders. Keep each package’s facts scoped to that package’s paths. Keep epic and child folders in the same tree (author still chooses which tree).

### Capabilities (v1)

- **Home choice.** Record the active `spec_docs` root for a folder; root default when omitted and only root is relevant; confirm when several trees are relevant.
- **Path-qualified references.** Prefer full paths in stage text and emitted links when more than one tree exists.
- **Convention lookup.** Home plus touched package trees (scoped to those packages), root fallback for empty placeholders.

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/SKILL.md` | process | Multi-tree doctrine, free home, identity |
| `skills/spec/stages/create-spec.md` | process | Bootstrap chosen home; do not infer home from Touched paths |
| `skills/spec/stages/*.md` | process | Path-qualified resume, archive, sync; conventions by touch |
| `skills/spec/stages/fill-conventions.md` | process | Per-tree fill; multi-tree lookup notes |
| `skills/spec/scripts/validate` | tooling | Per-tree slug rules; path awareness |
| `skills/spec/templates/spec-docs-readme.md` | docs | Multi-tree / conventions-by-touch notes |
| `spec_docs/README.md` | docs | Align when conventions wording changes |

## Work split

1. **Doctrine.** Covers G1 (multi tree), G3 (path identity). Outcome: skill text states multi-tree rules and full-path identity. Main surface: process docs.
2. **Home and bootstrap.** Covers G2 (free home). Outcome: create records chosen home and bootstraps that tree. Main surface: create stage.
3. **Conventions and validate.** Covers G4 (per-tree slugs), G5 (conventions by touch). Outcome: multi-tree convention lookup and per-tree slug checks. Main surface: conventions + validate + implement.
4. **Cross-links.** Covers G3 (path identity) for epic/child and tracker. Outcome: same-tree epic rule and path-qualified link-back. Main surface: linear-sync and implement archive.

## Glossary

- **Home tree:** The `spec_docs` directory that owns a given slug folder for create and later stages. Chosen by the author.
- **Package tree:** A `spec_docs` directory under a package or service, not at the repo root.
- **Path-qualified identity:** The repo-relative path to `…/spec_docs/<slug>/`, including which tree.
- **Conventions by touch:** Reading Project conventions from home and from package trees that cover Touched paths. Each package’s facts apply to that package’s paths. Root fills empty placeholders.

## Decisions

### D1 (free home) — Author chooses home; path is the identity

- **Date:** 2026-11-29 · **Area:** process
- **Why:** Home and scope are different. Authors may colocate or keep work at root for reasons the skill should not second-guess. Bare slugs still conflict across trees, so full path remains the id. Root is the default when home is omitted and only root is relevant; confirm when several trees are relevant.
- **Rejected:** Auto-home from Touched paths (old hybrid home rule); nearest-cwd only with no confirmation when several trees exist; explicit-root only; package-boundary detection for placement; global slug registry (Approach B); root-only views (Approach C)

### D2 (same-tree epic) — Epic and children share one tree in v1

- **Date:** 2026-11-25 · **Area:** process
- **Why:** Cross-tree Status and Depends on updates are a separate conflict class.
- **Rejected:** Epic at root with children in package trees in v1

### D3 (design only) — Ship as design-only; promote later

- **Date:** 2026-11-25 · **Area:** process
- **Why:** Rules span many stages; sibling emit should wait for promote.
- **Rejected:** Lean packet in the create session

### D4 (conventions by touch) — Read conventions from home and touched trees

- **Date:** 2026-11-29 · **Area:** process
- **Why:** Service READMEs hold service-only verify and stack facts. A folder’s home alone is not enough when Touched paths cross packages or when home is root. Package A’s rules apply to package A paths; package B’s to B.
- **Rejected:** Home-only README; home-then-root inherit without reading touched package trees; pick-one-winner across packages when values differ
