---
work_item: n/a
tracker_spec_url: n/a
epic: n/a
---

# Epic folder suffix

**Kind:** feature
**Depends on:** —

## TL;DR

- **What:** Require epic folder slugs to end with `-epic` so epics stand out next to feature folders
- **Why:** The `.epic.md` file already marks kind, but the folder name does not, so epics and specs mix in the tree
- **v1 includes:** Create-time suffix rule, feature slug ban on `-epic`, silent legacy epics, validate only for the ban
- **v1 excludes:** Renaming existing folders, changing the `.epic.md` basename pattern, multi-tree homes

## Source

> Chat 2026-11-29: epic folder names should end in `-epic`; `.epic.md` is already fine; folder naming only. Chat chose stay silent for existing epic folders (no validate warning).

## Problem and current behaviour

**In short:** Epic and feature folders share the same kebab shape, so a listing of `spec_docs/` does not show which folders are epics.

- **File already clear.** `<slug>.epic.md` marks an epic. The folder name does not.
- **Same slug rules.** Create uses one kebab / word-count rule for every Kind. Epics look like features in the tree (`workflow-template-redesign/` beside `mono-repo-spec-docs/`).
- **No suffix check.** Validate does not require or forbid an `-epic` folder ending.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/stages/create-spec.md` | Slug: kebab, 2–4 words; no Kind-specific suffix |
| `skills/spec/SKILL.md` | Epic detection via `<slug>.epic.md`, not folder name |
| `skills/spec/scripts/validate` | Epic folder checks Kind / Progress / sections; no suffix |

## Goals and acceptance criteria

### G1 (epic suffix) — New epic folders end with `-epic`

Source: chat › folder naming

- `create epic` settles a folder slug that ends with `-epic` (for example `workflow-template-redesign-epic`).
- The epic file stays `<slug>.epic.md` under that folder (same slug-prefix pattern as today).
- Child frontmatter `epic` and body Epic links use that full slug, including `-epic`.

### G2 (feature ban) — Feature and bugfix folders must not end with `-epic`

Source: chat › folder naming

- Create for feature or bugfix rejects or avoids a slug that ends with `-epic`.
- Validate emits when a non-epic folder slug ends with `-epic`.

### G3 (legacy silent) — Existing epic folders without `-epic` stay valid

Source: chat › stay silent

- Validate MUST NOT emit solely because an epic folder slug lacks `-epic`.
- The skill MUST NOT auto-rename existing epic folders.

## Non-goals

- Renaming `workflow-template-redesign` or archived `fewer-human-stops` in this packet
- Changing the `.epic.md` filename pattern or dropping slug-prefix on that file
- Mono-repo multi-tree home rules (separate packet)
- A global rename / migrate command

## Users and context

- **Primary user:** Spec author creating an epic
- **When:** `create epic`, and when scanning `spec_docs/` in the file tree
- **Who may do this:** Anyone who runs the spec skill

## User journeys

### Author creates a new epic

Starting point: An author runs `create epic` for a multi-spec effort.

1. They settle scope and a folder slug.
2. The skill requires the slug to end with `-epic` (append or ask).
3. The folder and `<slug>.epic.md` land under that name.

End state: The tree shows an epic folder by name. Child create uses the full slug in frontmatter and links.

Goes wrong when:

- The author picks a feature-style slug without `-epic` and create accepts it — fails G1 (epic suffix)
- A feature create reuses an `-epic` ending — fails G2 (feature ban)

Covers: G1 (epic suffix), G2 (feature ban)

### Author opens an older epic folder

Starting point: An older epic folder such as `workflow-template-redesign` has no `-epic` suffix.

1. They open the folder or run validate on it.
2. Validate stays silent about the missing suffix.
3. Resume, create-spec-for, and archive still work by the `.epic.md` file.

End state: Legacy epic work is uninterrupted. No forced rename.

Goes wrong when:

- Validate starts failing every legacy epic — fails G3 (legacy silent)

Covers: G3 (legacy silent)

## Constraints

- **Preserve:** Detection of an epic folder still keys off `<slug>.epic.md`. Child pointer and archive Status updates keep using the epic slug string.

## Proposed solution

**In short:** Teach create two Kind-specific slug rules. Keep validate quiet on legacy epics. Only fail non-epics that steal the `-epic` ending.

At create, an epic slug MUST end with `-epic`. Count words on the full slug (including the final `epic` word) under the usual 2–4 word kebab rule, so the base before `-epic` is one to three words. Feature and bugfix create MUST NOT accept a slug ending in `-epic`. Leave existing epic folders alone. Validate enforces the feature ban only; it does not require `-epic` on epic folders.

### Capabilities (v1)

- **Epic slug suffix.** Create-time requirement that epic folders end with `-epic`.
- **Non-epic ban.** Create and validate block `-epic` on feature and bugfix folders.

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/stages/create-spec.md` | process | Epic suffix + feature ban under Slug |
| `skills/spec/SKILL.md` | process | Short note that epic folders end with `-epic` |
| `skills/spec/scripts/validate` | tooling | Emit when non-epic slug ends with `-epic` |
| `skills/spec/templates/epic.md` | docs | Author note that folder slug ends with `-epic` |

## Work split

1. **Slug rules.** Covers G1 (epic suffix), G2 (feature ban), G3 (legacy silent). Outcome: create and skill prose state the suffix and ban; validate enforces the ban only. Main surface: create-spec + validate.

## Glossary

- **Epic folder slug:** The directory name under `spec_docs/` that holds `<slug>.epic.md`. After this change, new ones end with `-epic`.

## Technical notes (folded)

### Rules

- **R1 (epic suffix).** On `create epic`, the folder slug MUST end with `-epic`. The emitted file remains `spec_docs/<slug>/<slug>.epic.md`.
- **R2 (word count).** The full epic slug (including the final `epic` segment) MUST stay kebab-case and two to four words. The base before `-epic` is therefore one to three words.
- **R3 (feature ban).** Feature and bugfix create MUST NOT use a slug that ends with `-epic`. Validate MUST emit when a folder has `<slug>.spec.md` (or is otherwise a non-epic folder) and the slug ends with `-epic`.
- **R4 (legacy silent).** Validate MUST NOT emit solely because an epic folder’s slug lacks `-epic`. Create and other stages MUST NOT auto-rename such folders.
- **R5 (pointers).** Child frontmatter `epic`, body `**Epic:**` links, Source paths, and archive Status updates MUST use the full epic slug string, including `-epic` when present.

## Decisions

### D1 (folder only) — Change folder naming only; keep `.epic.md`

- **Date:** 2026-11-29 · **Area:** process
- **Why:** The file extension already marks kind; the pain is the directory listing.
- **Rejected:** Renaming to drop `.epic.md`; dual basename without shared slug

### D2 (legacy silent) — Do not warn or fail legacy epic folders

- **Date:** 2026-11-29 · **Area:** tooling
- **Why:** Chat chose stay silent; auto-migrate is out of scope.
- **Rejected:** Validate warning on missing `-epic`; forced rename pass
