# Update changes

Ordered hop log for the skill schema integer in [`SCHEMA_VERSION`](./SCHEMA_VERSION).

Each breaking change that alters emitted shape or project-settings shape MUST bump that integer by exactly one and append the matching `N → N+1` hop block in the same change set. Non-breaking guidance tweaks MUST NOT bump the integer and MUST NOT add a hop block.

Consumers treat a missing folder stamp on an otherwise current-shaped root as baseline **1**.

## Hop block shape

Every hop block MUST use this heading and these five sections (prose specific enough to apply without inventing steps):

```md
## N → N+1

### Detect
What on an active folder or settings marks this hop as still needed.

### Change — specs
What to change on active feature/bugfix folders.

### Change — settings
What to change on project settings (or — when none).

### Human stops
Confirm or manual steps before continue (or —).

### Done when
How to know the hop finished for a target.
```

<!-- Hop blocks append below this comment, oldest first. -->

## 1 → 2

### Detect

Active feature/bugfix root still has a `## Stages` table or an empty `# Implementation plan` placeholder (starter waiting copy with no `## Phases`). Tree README under **Project conventions** still has `schema_version: {{n}}` or is missing `schema_version` on an otherwise current-shaped conventions file. Folder `schema_version` frontmatter is `1` or missing while the skill integer is `2`.

### Change — specs

On each active feature/bugfix root that still has them: drop the unused `## Stages` table and any empty `# Implementation plan` placeholder that has no `## Phases` yet. When the root already has `# Implementation plan` with `## Phases` and packets, keep that structure; only remove the Stages glance table. Do not force-rewrite tech heading levels that are already correct (`####` under `### Data shapes` / `### Interfaces`). Set root frontmatter `schema_version` to `2` when present or missing on a current-shaped root.

### Change — settings

On each tree README that uses the current conventions shape: if `schema_version` is still `{{n}}` or missing, stamp the integer `2`. Do not invent other settings edits in this hop.

### Human stops

—

### Done when

No active root still carries a starter Stages table or empty Implementation-plan placeholder without Phases. Affected tree READMEs show `schema_version: 2` (not `{{n}}`). Root stamps that carry `schema_version` read `2`. `./scripts/check-schema-version.sh` passes on the introducing branch.

## 2 → 3

### Detect

Active feature/bugfix folder still defines Design or Tech open questions as unprefixed `Qn (short name)` (for example `### Q1 (` under `<slug>.design.md` or `<slug>.tech.md` Open questions), or still cites Design/Tech questions as bare `Q…` without the home prefix. Folder `schema_version` frontmatter is `2` or missing while the skill integer is `3`. Tree README under **Project conventions** still has `schema_version: 2` (or `{{n}}` / missing on an otherwise current-shaped conventions file).

### Change — specs

On each active feature/bugfix folder: under `<slug>.design.md` › **Open questions**, rename each `Qn` → `QDn` (keep the number and short name); under `<slug>.tech.md` › **Open questions**, rename each `Qn` → `QTn`; leave root `## Open questions` items as `Qn`. Update every citation and `> **Open:**` pointer in the folder to the new full form. Each home keeps its own numbering sequence going forward — do not re-share one sequence across Design, Tech, and root. Set root frontmatter `schema_version` to `3` when present or missing on a current-shaped root.

### Change — settings

On each tree README that uses the current conventions shape: if `schema_version` is still `2`, `{{n}}`, or missing, stamp the integer `3`. Do not invent other settings edits in this hop.

### Human stops

—

### Done when

No active Design or Tech Open questions section still defines unprefixed `Qn` items. Citations use `QDn` / `QTn` / `Qn` by home. Affected tree READMEs show `schema_version: 3`. Root stamps that carry `schema_version` read `3`. `./scripts/check-schema-version.sh` passes on the introducing branch.
