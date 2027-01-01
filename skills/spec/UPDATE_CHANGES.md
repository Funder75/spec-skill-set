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

## 3 → 4

Plain names for the plan, one list of checks, and the setting that says how often to ask. [old-folders.md](./old-folders.md) lists old and new names side by side.

### Detect

The folder's `schema_version` is `3`. The main file may have a **Phases** table with **Tier** and **Close** columns, or phases with **Gates** and **Close-out**. The technical spec may have **Lands in** lines or rules numbered `SL1/R1` and `Shared/R1`. In the README, **Project conventions** has `schema_version: 3`.

### Change — specs

Change only names and layout. Keep every fact, tick, result, id and link. Skip whatever the folder does not have.

1. **Phases table.** Rename **Tier** to **Difficulty**, and **Combinable with** to **Can be done together with**. Replace **Close** with **Needs you**:
   - `automated` becomes `no`, and `human` becomes `yes, after: …` with the reason from the phase's human checks.
   - Each **Ask-before** item becomes `ask me before: …` in the same cell.
   - Each **Pre-flight** item becomes `before: …` in the phase it was asked for, with `(answered: …)` when it has an answer. An item asked for the whole spec goes to phase 1.
   - Join several with `; `, and start the cell with `yes, ` when there is one.
   - In **Status**, `Awaiting sign-off` becomes `Waiting for you`. In **Depends on**, `(needs sign-off)` becomes `(after your OK)`.
   - With one phase, remove **Depends on** and **Can be done together with**. With `work_item: n/a` and no ids in it, remove **Tracker phase**.
2. **Each phase.** Turn **Goal** and **Not in this phase** into bold lines. Rename **Covers** to **Delivers**, **Tier reason** to **Why this difficulty**, and **Approach** to **Suggested order**. Remove **Ask-before**.
3. **Checks.** Merge **Acceptance scenarios**, **Done when**, **Test plan** and **Gates** into one list under `### Checks`:
   - Keep each scenario's number, title and tick. Number the other checks after the last scenario. Write each check once.
   - **How** holds the command or test, and **Result** the proof from **Close-out**.
   - Mark the **Regression: yes** scenario with "(proves the fix)".
4. **Result.** **Close-out** becomes `### Result`, with **Changed from the plan** (was Deviations), **Left for later** (was Follow-ups), **Stopped because** (was Blocked), and **Work done while waiting for you** (was Ran while awaiting).
5. **Technical spec.** Rename **Lands in** to **File**, `Shared` to `Used by several parts`, and `SL1 (name)` to `Part 1 (name)`. Number all rules in one sequence from `R1`, top to bottom. Then change every reference in the folder, in full form. Rename `Agent — Mirror` to `Copy this pattern`, and `Agent — Update callers` to `Also update these callers`. Open questions: **Blocks** becomes **Stops**.
6. **Main file.** `## Design deviations` becomes `## Changes to the design`. When `progress` is past `design`, add `- **Approved:** before version 4` under the links.
7. **Design.** `Covers:` becomes `Delivers:`. Change nothing else. Warnings about wording are not part of this step.
8. Remove the old sections that are now empty, and a `## Code scope` section when a technical spec exists. Set `schema_version` to `4`.

### Change — settings

In each README with **Project conventions**:

1. Set `schema_version: 4`, and add the line `Check with me: design only` below it.
2. Rename **Verify tiers** to **Checks**, and its columns to **Difficulty** and **Command**. When all rows are the same, replace them with one **All** row.
3. In the phase status map, rename `Awaiting sign-off` to `Waiting for you`. Rename **Close → label map** to **Needs you → label map**, `human` to `yes`, and `automated` to `no`.

### Human stops

Tell the user about the new **Check with me** line: from now on, one approval covers the whole run. Ask whether `design only` is right for this project.

### Done when

The checker reports no errors that were not there before. No old name from the list above is left in the folder outside quoted text. The folder and the README have version `4`.
