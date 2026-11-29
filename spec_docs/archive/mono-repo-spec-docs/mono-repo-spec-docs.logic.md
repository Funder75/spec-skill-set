# Mono repo spec docs — business logic

> Created because: 6+ distinct multi-tree rules plus multi-step convention lookup and home-choice workflows

Rules for **mono-repo-spec-docs**. [mono-repo-spec-docs.spec.md](./mono-repo-spec-docs.spec.md) owns scope, non-goals, glossary, journeys, and decisions; cite them in full form (`see D1 (free home)`). Do not restate those Design-owned facts here.

## TL;DR

- Home is the author-chosen `spec_docs` tree that contains the folder; the folder’s repo-relative path is the durable id.
- Slug uniqueness stays inside one tree (active + that tree’s `archive/`).
- Create and implement read conventions from home, then each touched package tree for that package’s paths, then root for empty placeholders.

## Rules

### R1 (multi tree)

**Lands in:** `skills/spec/SKILL.md` › Spec docs / Bootstrap; `skills/spec/stages/create-spec.md` › Bootstrap; `skills/spec/templates/spec-docs-readme.md`; `spec_docs/README.md`

- The skill MUST allow more than one `spec_docs` tree in a repo at once (root and package trees) — see G1 (multi tree).
- Single-tree repos MUST keep today’s behaviour: one root `spec_docs` with no new home ask when that is the only tree.

> **Agent — Preserve:** Bootstrap still copies the README seed and `archive/.gitkeep` into the tree being created; do not remove root-tree support.

### R2 (free home)

**Lands in:** `skills/spec/stages/create-spec.md` › Bootstrap / Slug / Write; `skills/spec/SKILL.md` › Stage detection

- At create, the agent MUST record a home tree the author names or clearly accepts — see G2 (free home) and D1 (free home).
- Home MUST be the `spec_docs` directory that will contain the new folder. Touched paths MUST NOT decide home.
- When the author omits home and only the root tree is relevant, the agent MUST use root as home with no extra home ask — see R1 (multi tree).
- When more than one tree is relevant, the agent MUST ask for confirmation before writing. A soft default is allowed only when the author can reject it.
- Bootstrap MUST create the chosen tree’s `spec_docs` (README seed + `archive/.gitkeep`) when that tree is missing.
- Later stages MUST treat the folder’s location under that tree as durable home. The agent MUST NOT store a separate home field that can disagree with the path.

### R3 (path identity)

**Lands in:** `skills/spec/SKILL.md`; `skills/spec/stages/create-spec.md`; `skills/spec/stages/audit.md`; `skills/spec/stages/tech-specs.md`; `skills/spec/stages/plan.md`; `skills/spec/stages/implement.md` (open/resume); `skills/spec/stages/fill-conventions.md`; `skills/spec/stages/explore.md`; `skills/spec/stages/linear-sync.md` and link-back hooks (path-qualified comments); archive destination under R4 (per tree slugs)

- Resume, citations, archive destinations, epic and child body links, Source paths, and tracker link-back MUST use the full repo-relative path under the home tree when more than one tree exists — see G3 (path identity).
- Two folders with the same slug in different trees MUST be treated as different folders.
- Link-back’s repo-canonical comment MUST include the full path (today’s `*Repo canonical: spec_docs/<slug>/*` shape extended to the real tree prefix).
- Within one tree, same-tree epic child frontmatter `epic: <epic-slug>` MAY stay a bare slug — see R6 (same tree epic). Body `**Epic:**` and Source lines SHOULD still use the full path when multi-tree is in play.

### R4 (per tree slugs)

**Lands in:** `skills/spec/stages/create-spec.md` › Slug; `skills/spec/scripts/validate`; `skills/spec/stages/implement.md` › Archive

- A slug MUST be unique within its home tree and that tree’s `archive/` — see G4 (per-tree slugs).
- The same slug in another tree MUST NOT block create.
- Validate MUST keep slug and sibling checks scoped to the tree that owns the folder under test (today’s `SPEC_DOCS=$(dirname folder)` behaviour, including `archive/` parent walk).
- Archive MUST move a folder only into that same tree’s `archive/<slug>/`, and MUST refuse when that destination already exists.

### R5 (conventions by touch)

**Lands in:** `skills/spec/SKILL.md` › Read only / Work items; `skills/spec/stages/create-spec.md`; `skills/spec/stages/implement.md`; `skills/spec/stages/plan.md`; `skills/spec/stages/fill-conventions.md`; `skills/spec/stages/tech-specs.md`

- Create, plan, and implement MUST read Project conventions from the home tree’s README first — see G5 (conventions by touch) and D4 (conventions by touch).
- They MUST also read each existing package-tree README that covers a Touched path (path sits under the package directory that owns that tree).
- Facts from a package-tree README MUST apply to work under that package. The agent MUST NOT pick one package’s conventions as a global winner over another’s.
- Empty `{{…}}` placeholders MAY fall back to the root README for the same field.
- Fill-conventions MUST write only the README the author is filling (per-tree interview). It MUST NOT rewrite another tree’s conventions as a side effect.
- Touched paths remain code scope only. They MUST NOT become a home formula.

### R6 (same tree epic)

**Lands in:** `skills/spec/stages/create-spec.md` › Create spec for an epic; `skills/spec/stages/implement.md` › Archive › Epic parent Status

- Epic and child folders MUST share one home tree in v1 — see D2 (same-tree epic).
- Create-spec-for MUST place the child under the epic’s home tree. It MUST NOT create a child in a different tree.
- Archive Status updates on the parent epic MUST resolve the epic file inside the child’s home tree (active, then that tree’s `archive/`), not by searching every tree.

## Actors and entry points

| Entry point | User action | System response | Handled by |
| ----------- | ----------- | --------------- | ---------- |
| Create (any Kind) | Names or accepts home | Bootstrap that tree; write folder there | `skills/spec/stages/create-spec.md` |
| Create for epic | Creates one child | Child under epic’s tree only | `skills/spec/stages/create-spec.md` › Create spec for |
| Fill conventions | Fills one README | Interview writes that tree only | `skills/spec/stages/fill-conventions.md` |
| Implement / plan | Needs verify or stack facts | Convention lookup (R5 (conventions by touch)) | plan / implement stages |
| Archive | Finishes a folder | Move into same-tree `archive/` | `skills/spec/stages/implement.md` |
| Validate | Checks one folder | Per-tree slug and sibling rules | `skills/spec/scripts/validate` |

## Workflows

### Choose home at create

**In short:** Resolve home → bootstrap if needed → slug-check inside that tree → write under that path.

```mermaid
sequenceDiagram
    participant Author
    participant Create as create-spec
    participant Tree as chosen spec_docs
    participant Folder as slug folder

    Author->>Create: create intent
    Create->>Author: confirm when several trees relevant
    Author->>Create: name, accept, or omit (root default)
    Create->>Tree: bootstrap README + archive if missing
    Create->>Tree: slug unique in tree + archive
    Create->>Folder: write under home tree path
```

1. Resolve home per R2 (free home) — root default when omitted and only root is relevant; confirm when several trees are relevant (`skills/spec/stages/create-spec.md`).
2. Bootstrap the chosen tree when missing — same stage › Bootstrap (path-qualified).
3. Enforce R4 (per tree slugs) for the new slug inside that tree only.
4. Write Design (and lean packet pieces when applicable) under the home path.
5. Later stages resume by full path (R3 (path identity)).

### Convention lookup

**In short:** Home README → each touched package README for that package’s paths → root for empty placeholders.

```mermaid
sequenceDiagram
    participant Stage as create or implement
    participant Home as home README
    participant Pkg as touched package READMEs
    participant Root as root README

    Stage->>Home: read Project conventions
    Stage->>Pkg: read each covering package tree
    Stage->>Root: fill empty placeholders only
    Stage->>Stage: apply each package’s facts to that package’s paths
```

1. Read home tree Project conventions — R5 (conventions by touch).
2. For each Touched path, if an ancestor package owns a `spec_docs/README.md`, read that Project conventions block.
3. Apply each package README to work under that package. Do not pick one package as a global winner over another.
4. For fields still empty placeholders, read the same field from the root README when it exists.
5. Use those facts for work-item fetch, verify tiers, stack notes, documenting changes, and other commands.

## Conditions and error cases

| Rule | Condition | Behaviour | Handled by | User message |
| ---- | --------- | --------- | ---------- | ------------ |
| R2 (free home) | Home omitted; only root relevant | Use root; no extra home ask | create-spec | — |
| R2 (free home) | Several trees relevant; home not confirmed | Ask for confirmation; soft default only if rejectable | create-spec | Which `spec_docs` tree is home? |
| R4 (per tree slugs) | Slug exists in home tree or its archive | Refuse create / refuse archive overwrite | create-spec; validate; implement archive | Slug already used in this tree |
| R5 (conventions by touch) | Touched paths under A and B with both READMEs | Read A for A paths and B for B paths | create / plan / implement | — |
| R5 (conventions by touch) | Touched package has no tree yet | Continue with home + root only | create / plan / implement | — |
| R6 (same tree epic) | Author wants child in another tree | Refuse; keep same-tree rule | create-spec-for | Child must share the epic’s tree |
| R3 (path identity) | Bare slug alone with multiple trees | Prefer full path; ask if resume target ambiguous | stage detection / resume | Which folder path? |

## Interactions with existing domain

- **Single root bootstrap** (`skills/spec/stages/create-spec.md` › Bootstrap): Extended to the chosen home tree; root-only repos stay one-ask-free when only one tree exists (R1 (multi tree)).
- **Validate tree scope** (`skills/spec/scripts/validate` › `SPEC_DOCS`): Already dirname-scoped; keep that as the per-tree slug boundary (R4 (per tree slugs)).
- **Epic child pointers** (`skills/spec/stages/create-spec.md` › Child pointer): Same-tree bare `epic` frontmatter stays; path-qualify body links and Source when multi-tree (R3 (path identity), R6 (same tree epic)).
- **Link-back comment** (`skills/spec/stages/create-spec.md` › Link-back): Extend the repo-canonical italic line to the full folder path (R3 (path identity)).
