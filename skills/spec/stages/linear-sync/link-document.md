# Linear sync › Link-back, Description, Conflict

Part of the shared Linear write-back doctrine — see [../linear-sync.md](../linear-sync.md) for Preconditions, Store, and the hook index. create-spec and explicit sync call this file.

**Epic folder.** When `<slug>.epic.md` is present, every frontmatter read and write in this file uses that file. Do not create Tracker Phases. Do not map Progress. Do not pull Linear prose into the epic.

**Feature / bugfix Store.** Prefer `<slug>.gate.md` frontmatter for `work_item` / `tracker_spec_url` (R4 (frontmatter write home)). Dual-read historical `<slug>.spec.md` frontmatter only when the gate is absent or still lacks those keys.

## Link-back

First successful link after create-spec sets Store frontmatter `work_item` and write-back is allowed (G1 (create from linear), R3 (first link back)).

**In short:** Comment with the repo path; optional real URL `links` and design label; store the returned URL in Store frontmatter `tracker_spec_url` (gate for feature/bugfix). Never rewrite the issue description. Explicit sync may already have set that description when the Issue body answer was Full, Abstract, or Custom (R25 (issue body ask)); this section still does not.

### When

- Store frontmatter `work_item` is set to a real id (not `n/a`).
- Preconditions pass for write-back.
- This explicit sync's Issue body answer was not Skip. Skip writes no description and no link-back (R2 (no body rewrite)). Create-spec does not ask Issue body and still runs this section.

### Steps

1. `save_comment` on the Tracker Spec: body is the italic line `*Repo canonical: …/spec_docs/<slug>/*` — the full repo-relative folder path under the home tree (R3 (path identity)). When only one tree exists, `spec_docs/<slug>/` is that path. Path text only, wrapped in single asterisks.
2. If conventions define a design-stage label: `save_issue` with `addLabels` for that label only (not a full label replace).
3. Append Linear `links` only when a real URI exists (hosted remote or equivalent). NEVER invent a bare-path link such as `spec_docs/foo/`.
4. After Linear returns the Tracker Spec URL, write it into Store frontmatter as `tracker_spec_url` (`<slug>.gate.md` for feature/bugfix; `<slug>.epic.md` when the folder is an epic; historical `<slug>.spec.md` only when dual-reading). Do not invent the URL beforehand. Do not write tracker FKs onto quiet Design.

### MUST NOT

- Set Tracker Spec `description` to the full spec or binding AC from the repo (R2 (no body rewrite)).
- Paste the raw Linear payload into `<slug>.spec.md`, `<slug>.gate.md`, or `<slug>.epic.md`. Feature and bugfix create maps acceptance criteria onto goals’ `Source:` lines once; that stays in create-spec. Epic create does not.
- Invent team, project, or half-links when conventions or MCP are missing.

## Description

The Linear description is the one Linear mirror of the repo overview: the issue description, or the project description when the epic is a Linear project. One way, repo → Linear. Never pull Linear prose into `<slug>.spec.md` or `<slug>.epic.md`.

**In short:** Written only by explicit sync when its Issue body answer was Full, Abstract, or Custom (R25 (issue body ask)). Create-spec, link-back, and routine hooks never write it. Status-only ticks do not touch it.

### Content

Always start with the canon line `*Repo canonical. Do not edit binding content in Linear. Synced from slug <slug> on branch <branch>.*` (D16 (no linear edits)). `<slug>` is the spec folder name. `<branch>` is the current git branch at write time; if git cannot name one, write `unknown`. Then, by Issue body choice:

| Choice | Body after the canon line |
| ------ | ------------------------- |
| **Full** | The overview file after its YAML frontmatter: `<slug>.spec.md`, or `<slug>.epic.md` when the folder is an epic. An epic file already carries its suggested specs and tasks. Not the tech siblings and not the plan. |
| **Abstract** | For `<slug>.spec.md`: the `#` title and `## Proposal` (**What**, **Why**, and short prose). For `<slug>.epic.md`: the `#` title and `## TL;DR` (the four bullets) until a later epic redesign. Not goals, Out of scope, suggested specs, tech siblings, or the plan. |
| **Custom** | Exactly the text the user gave this sync. Do not invent prose. |
| **Skip** | No description write, and no link-back (R2 (no body rewrite)). |

Omit secret values in every write choice (R19 (no secrets)).

### Write

When an explicit sync's Issue body answer was Full, Abstract, or Custom:

1. Issue: create with the description, or replace the existing issue description. Project epic: pass the same content as the project `description` on `save_project` (create or update).
2. When a Linear prose conflict is known, run **Conflict** (below) before the replace.

### Refresh

When `## Proposal`, `## Out of scope`, or `## Goals and acceptance criteria` change on a linked `<slug>.spec.md` (on an epic, when TL;DR, goals, suggested specs, or tasks change), a Full or Abstract Linear description is now stale. A Custom body may also be stale. A new branch name makes the source line stale too. Routine stages do not write it, because the Issue body answer is not stored. Tell the user to run `/spec linear sync` to refresh it; that sync asks Issue body again. Progress-only and phase-status-only ticks do not trigger this.

### MUST NOT (Description)

- Treat the Linear description as editable AC truth.
- Write the description from create-spec, link-back, or a routine hook.
- Require a body-hash fingerprint field in `<slug>.spec.md` (D16 (no linear edits), Q1 (auto detect) open).
- Push secrets (R19 (no secrets)).

## Conflict

When a Linear prose conflict with a mirrored surface is **known** (human report or a later trivial detector — not a required hash tripwire), warn and offer D20 (conflict choices) before overwriting (R14 (conflict stop), D6 (conflict stop), D9 (keep conflict stop)).

**In short:** Do not treat Linear as ahead of the repo. Status-only updates and new progress comments that leave bodies alone are not blocked.

### Choices (v1)

Offer exactly these options via Fixed-choice asks (D20 (conflict choices); see [SKILL.md](../../SKILL.md) › Fixed-choice asks):

1. **Regenerate.** Rebuild Full or Abstract from `<slug>.spec.md`, or from `<slug>.epic.md` when the folder is an epic. On Custom, ask again for the description text and replace with that answer. This applies only in an explicit sync whose Issue body answer was Full, Abstract, or Custom (R25 (issue body ask)). Leave Linear status and comments alone.
2. **Skip this regenerate.** Leave Linear prose as-is this run; status-only and progress comments may continue.
3. **Stop Linear writes.** Ask before further description touches until the person unblocks.

### MUST NOT (Conflict)

- Silent overwrite when a conflict is known.
- Require a body-hash or issue-`updatedAt` tripwire in v1 (D16 (no linear edits)).
- Invent Linear as source of truth for binding content.
